import re
import time
import datetime
import subprocess
import threading
import firebase_admin
from firebase_admin import credentials, db, messaging
from watchdog.observers import Observer
from watchdog.events import FileSystemEventHandler


# =========================================================
# 1. Firebase Admin SDK Initialization
# =========================================================

cred = credentials.Certificate("/home/host/serviceAccountKey.json")
firebase_admin.initialize_app(cred, {
    'databaseURL': 'https://fyp-testing-4cd57-default-rtdb.asia-southeast1.firebasedatabase.app/'
})

ref_alerts = db.reference('alerts')
ref_commands = db.reference('commands')

LOG_DIR = "/var/log/snort"

# Matching standard Snort fast alert format
LOG_PATTERN = re.compile(
    r'(\d{2}/\d{2}-\d{2}:\d{2}:\d{2}\.\d+)\s+\[\*\*\]\s+\[\d+:(\d+):\d+\]\s+(.*?)\s+\[\*\*\]\s+(?:\[Classification:\s+.*?\]\s+)?\[Priority:\s+(\d+)\]\s+\{(\w+)\}\s+(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})(?::(\d+))?\s+->\s+(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})(?::(\d+))?'
)

blocked_ips = set()

# ---------------------------------------------------------
# Aggregation & Throttling Dictionaries
# ---------------------------------------------------------
# Tracks active attack sessions: 
# { "192.168.56.1_1000001": { "firebase_key": "-O123...", "count": 1, "last_fcm_time": 0.0 } }
active_threat_sessions = {}
FCM_COOLDOWN_SECONDS = 30  # Same threat from same IP won't spam push notifications within 30s


def utc_timestamp():
    return datetime.datetime.now(datetime.timezone.utc).isoformat(
        timespec="milliseconds"
    ).replace("+00:00", "Z")


# =========================================================
# 2. Threat Classification & Youth-Friendly Names
# =========================================================

def get_threat_info(sid, snort_priority, msg_raw):
    sid = int(sid)

    # Keep one threat name and a simple type shared by all alerts in its tier.
    if sid == 1000001:
        return 1, "Device Scanning", "Scanning"
    elif sid == 1000005 or sid == 1917 or "UPnP" in msg_raw:
        return 1, "Port Scanning", "Scanning"
    elif sid == 1000003:
        return 2, "Phishing Scam Link", "Scam"
    elif sid == 1000004:
        return 2, "Text-Based Scam", "Scam"
    elif sid == 1000002:
        return 3, "DoS Attack", "Attack"
    elif sid == 1000006:
        return 3, "Password Guessing Attack", "Attack"

    # Snort priority is used only when there is no specific SID mapping.
    else:
        snort_priority = int(snort_priority)
        if snort_priority == 1:
            return 3, "Critical Network Threat", "Attack"
        elif snort_priority == 2:
            return 2, "Suspicious Network Event", "Scam"
        else:
            return 1, "Network Recon Activity", "Scanning"


# =========================================================
# 3. IPS Firewall Enforcement (iptables)
# =========================================================

def block_ip(ip_address, tier):
    if tier == 1:
        print(f"  [Tier 1 Info] Low severity event from IP: {ip_address}. Logging only.")
        return False, "LOGGED"

    if ip_address in blocked_ips:
        return True, "BLOCKED"

    if ip_address in ["127.0.0.1", "192.168.56.106"]:
        print(f"  [Whitelist] Protection triggered. Skipping block for IP: {ip_address}")
        return False, "WHITELISTED"

    try:
        check_cmd = ["sudo", "iptables", "-C", "INPUT", "-s", ip_address, "-j", "DROP"]
        result = subprocess.run(check_cmd, capture_output=True, text=True)

        if result.returncode != 0:
            cmd = ["sudo", "iptables", "-A", "INPUT", "-s", ip_address, "-j", "DROP"]
            subprocess.run(cmd, capture_output=True, text=True, check=True)
            print(f"  [IPS Action] (Tier {tier}) IP blocked via iptables: {ip_address}")
        else:
            print(f"  [IPS Info] IP {ip_address} is already blocked in iptables.")

        blocked_ips.add(ip_address)
        return True, "BLOCKED"
    except subprocess.CalledProcessError as e:
        print(f"  [IPS Failure] Failed to block IP: {e.stderr}")
        return False, "BLOCK_FAILED"


def unblock_ip(ip_address):
    try:
        while True:
            cmd = ["sudo", "iptables", "-D", "INPUT", "-s", ip_address, "-j", "DROP"]
            res = subprocess.run(cmd, capture_output=True, text=True)
            if res.returncode != 0:
                break

        if ip_address in blocked_ips:
            blocked_ips.remove(ip_address)

        try:
            alerts_snapshot = ref_alerts.get()
            if alerts_snapshot and isinstance(alerts_snapshot, dict):
                for key, val in alerts_snapshot.items():
                    if isinstance(val, dict) and val.get("source_ip") == ip_address:
                        ref_alerts.child(key).update({
                            "blocked": False,
                            "status_action": "UNBLOCKED"
                        })
        except Exception as db_err:
            print(f"  [DB Sync Warning]: {db_err}")

        global active_threat_sessions
        active_threat_sessions = {k: v for k, v in active_threat_sessions.items() if not k.startswith(ip_address)}

        print(f"  [IPS Action] IP completely unblocked via iptables: {ip_address}")
        return True
    except Exception as e:
        print(f"  [IPS Failure] Failed to unblock IP: {e}")
        return False


# =========================================================
# 4. Reverse Control: App-to-Kernel Commands Listener
# =========================================================

def listen_for_app_commands():
    def handle_command_data(data, ip_key):
        if isinstance(data, dict):
            action = data.get("action")
            target_ip = data.get("ip") or ip_key.replace("_", ".")

            if action == "unblock":
                print(f"\n[App Command Received] Manual UNBLOCK request for IP: {target_ip}")
                unblock_ip(target_ip)
            elif action == "block":
                print(f"\n[App Command Received] Manual BLOCK request for IP: {target_ip}")
                block_ip(target_ip, tier=3)

    def command_listener(event):
        path = event.path
        data = event.data

        if path == "/" or path == "":
            if isinstance(data, dict):
                for ip_key, cmd_dict in data.items():
                    handle_command_data(cmd_dict, ip_key)
        else:
            path_parts = [p for p in path.split('/') if p]
            if len(path_parts) >= 1:
                ip_key = path_parts[0]
                if isinstance(data, dict):
                    handle_command_data(data, ip_key)
                elif len(path_parts) == 2 and path_parts[1] == "action":
                    parent_data = ref_commands.child(ip_key).get()
                    if isinstance(parent_data, dict):
                        handle_command_data(parent_data, ip_key)

    try:
        print("[Reverse Control] Listening for multi-IP isolated App commands...")
        ref_commands.listen(command_listener)
    except Exception as e:
        print(f"[Command Listener Error]: {e}")


# =========================================================
# 5. FCM Push Notifications
# =========================================================

def send_fcm_notification(ip_address, threat_name, tier):
    if tier not in (2, 3):
        print(f"  [FCM] Suppressed Tier {tier} notification")
        return

    try:
        title = f"[ Tier {tier} ] {threat_name}"
        body = f"Source IP: {ip_address}"
        # if tier > 1:
        #    body += "\n[Action Taken: Active IPS Firewall Enforcement]"

        message = messaging.Message(
            notification=messaging.Notification(
                title=title,
                body=body,
            ),
            topic='alerts',
        )
        response = messaging.send(message)
        print(f"  [FCM] Notification sent successfully! Message ID: {response}")
    except Exception as e:
        print(f"  [FCM Error] Failed to send notification: {e}")


# =========================================================
# 6. File System Watchdog Log Handler
# =========================================================

class SnortLogHandler(FileSystemEventHandler):
    def __init__(self):
        self.file_handles = {}

    def get_file_handle(self, filepath):
        if filepath not in self.file_handles:
            try:
                f = open(filepath, 'r', encoding='utf-8', errors='ignore')
                f.seek(0, 2)
                self.file_handles[filepath] = f
                print(f"Active monitoring on log file: {filepath}")
            except Exception as e:
                return None
        return self.file_handles.get(filepath)

    def on_modified(self, event):
        if event.is_directory:
            return

        # Monitor both 'alert' and 'alert.ids'
        if event.src_path.endswith("alert") or event.src_path.endswith("alert.ids"):
            f = self.get_file_handle(event.src_path)
            if not f:
                return

            while True:
                line = f.readline()
                if not line:
                    break
                self.process_line(line.strip())

    def process_line(self, line):
        if "[**]" not in line:
            return
        print(f"[Raw Log Captured]: {line.strip()}")
        match = LOG_PATTERN.search(line)
        if match:
            groups = match.groups()
            sid = groups[1]
            msg = groups[2]
            snort_priority = groups[3]
            proto = groups[4]
            src_ip = groups[5]
            src_port = groups[6] if groups[6] else "Not present in Snort alert"
            dst_ip = groups[7]
            dst_port = groups[8] if groups[8] else "Not present in Snort alert"

            current_time = time.time()
            session_key = f"{src_ip}_{sid}"

            if src_ip in blocked_ips:
                return

            # ---------------------------------------------------------
            # 1. SESSION TIMEOUT CHECK
            # ---------------------------------------------------------
            SESSION_TIMEOUT = 60
            if session_key in active_threat_sessions:
                last_active = active_threat_sessions[session_key]["last_active_time"]
                if (current_time - last_active) > SESSION_TIMEOUT:
                    print(f"  [Session Expired] Attack session for {session_key} timed out. Starting a new one.")
                    del active_threat_sessions[session_key]

            # Format Threat Info
            tier, threat_name, alert_type = get_threat_info(
                sid, snort_priority, msg
            )
            is_blocked, action_status = block_ip(src_ip, tier)
            formatted_time = utc_timestamp()

            # ---------------------------------------------------------
            # 2. AGGREGATION LOGIC
            # ---------------------------------------------------------
            if session_key in active_threat_sessions:
                session = active_threat_sessions[session_key]
                fb_key = session["firebase_key"]
                session["count"] += 1
                session["last_active_time"] = current_time

                print(f"  [Aggregating] Existing attack from {src_ip}. Hit count: {session['count']}")

                try:
                    ref_alerts.child(fb_key).update({
                        "hit_count": session["count"],
                        "timestamp": formatted_time,
                        "last_seen": formatted_time,
                        "status_action": action_status,
                        "blocked": is_blocked
                    })
                except Exception as e:
                    print(f"  [DB Error] Failed to update aggregated record: {e}")

                # FCM Throttled check
                if (current_time - session["last_fcm_time"]) > FCM_COOLDOWN_SECONDS:
                    send_fcm_notification(src_ip, f"{threat_name} (x{session['count']})", tier)
                    session["last_fcm_time"] = current_time
                else:
                    print(f"  [FCM Throttled] Suppressed duplicate push for {src_ip}")

            else:
                alert_data = {
                    "threat_name": threat_name,
                    "tier": tier,
                    "protocol": proto,
                    "source_ip": src_ip,
                    "dest_ip": dst_ip,
                    "source_port": src_port,
                    "dest_port": dst_port,
                    "timestamp": formatted_time,
                    "first_seen": formatted_time,
                    "last_seen": formatted_time,
                    "alert_type": alert_type,
                    "status_action": action_status,
                    "sid": int(sid),
                    "blocked": is_blocked,
                    "hit_count": 1,
                    "created_at": int(current_time)
                }

                print(f"\n[+] New Alert Processed [Tier {tier}]: {threat_name}")

                try:
                    new_ref = ref_alerts.push(alert_data)
                    fb_key = new_ref.key

                    active_threat_sessions[session_key] = {
                        "firebase_key": fb_key,
                        "count": 1,
                        "last_fcm_time": current_time,
                        "last_active_time": current_time
                    }

                    send_fcm_notification(src_ip, threat_name, tier)
                except Exception as e:
                    print(f"[Database Error] Firebase push failed: {e}")
        else:
            print("[Parse Error] Log entry did not match expected regex pattern.")


# =========================================================
# 7. Main Program Entrypoint
# =========================================================

if __name__ == "__main__":
    print("=========================================")
    print("NIDS/IPS Middleware Agent Starting...")
    print(f"Target Log Directory: {LOG_DIR}")
    print("Automatic IPS Firewall & Tier Classification Ready.")
    print("=========================================\n")

    # Start App Command Listener in a background thread
    cmd_thread = threading.Thread(target=listen_for_app_commands, daemon=True)
    cmd_thread.start()

    event_handler = SnortLogHandler()
    observer = Observer()
    observer.schedule(event_handler, path=LOG_DIR, recursive=False)
    observer.start()

    try:
        while True:
            time.sleep(1)
    except KeyboardInterrupt:
        print("\n=========================================")
        print("Middleware Agent Shutting Down...")
        print("=========================================")
        observer.stop()
    observer.join()