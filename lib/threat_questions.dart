import 'dart:math';

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class ThreatEducationData {
  final String categoryTitle;
  final String overview;
  final List<QuizQuestion> questions;

  ThreatEducationData({
    required this.categoryTitle,
    required this.overview,
    required this.questions,
  });

  QuizQuestion getRandomQuestion() {
    final random = Random();
    return questions[random.nextInt(questions.length)];
  }
}

class QuizBank {
  static final Map<String, ThreatEducationData> bank = {
    // ------------------------------------------------------------------
    // 1. Text Scam & Social Engineering (Tier 2) - 10 Questions
    // ------------------------------------------------------------------
    "Text-Based Scam Detected": ThreatEducationData(
      categoryTitle: "⚠️ Social Engineering & Phishing Threat",
      overview:
          "High-risk keywords or unauthorized links detected in incoming payload. These attacks manipulate urgency to trick users into revealing credentials.",
      questions: [
        QuizQuestion(
          question:
              "You receive an SMS stating 'Account suspended. Click here to verify'. What is the safest response?",
          options: [
            "Click immediately to verify",
            "Do not click; verify via official app or customer support",
            "Forward it to a friend to test the link",
          ],
          correctIndex: 1,
          explanation:
              "Legitimate institutions never request sensitive credentials via unverified SMS or HTTP links.",
        ),
        QuizQuestion(
          question:
              "What is a primary tactic used in phishing URLs to deceive victims?",
          options: [
            "Using look-alike domain misspellings (e.g., barclay-login.com)",
            "Using excessively long text strings",
            "Requiring access strictly from desktop computers",
          ],
          correctIndex: 0,
          explanation:
              "Attackers register typo-squatted domains to mimic legitimate service portals.",
        ),
        QuizQuestion(
          question:
              "Why do phishing scams frequently emphasize extreme urgency?",
          options: [
            "To demonstrate efficient customer support",
            "To induce panic and prevent logical evaluation",
            "To speed up SMS delivery times",
          ],
          correctIndex: 1,
          explanation:
              "Artificial urgency is a psychological trigger used in social engineering to bypass critical thinking.",
        ),
        QuizQuestion(
          question:
              "If you accidentally submitted banking details on a suspicious link, what should you do immediately?",
          options: [
            "Close the page and ignore it",
            "Contact your bank to freeze accounts and reset credentials",
            "Wait a few hours to check for unauthorized transactions",
          ],
          correctIndex: 1,
          explanation:
              "Stolen OTPs and card details are exploited instantly; immediate mitigation with your financial vendor is required.",
        ),
        QuizQuestion(
          question:
              "What is the key difference between HTTP and HTTPS regarding phishing threats?",
          options: [
            "HTTPS encrypts transit, but does not guarantee the destination site itself is trustworthy",
            "HTTP provides stronger security than HTTPS",
            "Only HTTPS can load image assets properly",
          ],
          correctIndex: 0,
          explanation:
              "HTTPS encrypts the connection, but attackers can easily issue SSL certificates for malicious phishing domains.",
        ),
        QuizQuestion(
          question:
              "An SMS requests a small RM1 fee via a link to reschedule package delivery. What threat does this indicate?",
          options: [
            "Standard logistics fee collection",
            "Credit card credential harvesting scam (Carding Scam)",
            "A temporary system glitch",
          ],
          correctIndex: 1,
          explanation:
              "Nominal fee requests are disguised traps designed to capture full card details and CVV security codes.",
        ),
        QuizQuestion(
          question: "What does the term 'Smishing' refer to?",
          options: [
            "Phishing attacks conducted specifically via SMS text messages",
            "A physical hardware malware strain",
            "A network port scanning method",
          ],
          correctIndex: 0,
          explanation:
              "Smishing stands for SMS Phishing, one of the most prevalent mobile threat vectors.",
        ),
        QuizQuestion(
          question:
              "What risk is associated with downloading an unverified `.apk` file from a scam text link?",
          options: [
            "It may execute a trojan to spy on SMS and steal banking tokens",
            "It is simply a harmless plain-text document",
            "It automatically cleans phone storage",
          ],
          correctIndex: 0,
          explanation:
              "Side-loaded APKs bypass app store verification and frequently drop banking trojans.",
        ),
        QuizQuestion(
          question:
              "What primary benefit does Multi-Factor Authentication (MFA) provide against phishing?",
          options: [
            "Requires a secondary token even if primary credentials are compromised",
            "Accelerates overall login speeds",
            "Completely eliminates the need for passwords",
          ],
          correctIndex: 0,
          explanation:
              "MFA blocks unauthorized entry even if an attacker harvests the user's primary password.",
        ),
        QuizQuestion(
          question:
              "Which security posture is recommended when receiving unexpected financial or identity requests?",
          options: [
            "Zero Trust: Verify independently before trusting any request",
            "Implicit Trust: Believe presented badges or identity cards",
            "Exploration: Click links to investigate origin",
          ],
          correctIndex: 0,
          explanation:
              "The Zero Trust paradigm mandates strict independent verification prior to granting access or sharing data.",
        ),
      ],
    ),

    // ------------------------------------------------------------------
    // 2. Reconnaissance & Scanning (Tier 1) - 10 Questions
    // ------------------------------------------------------------------
    "Reconnaissance Scan": ThreatEducationData(
      categoryTitle: "🔍 Reconnaissance & Port Scan Threat",
      overview:
          "External host attempting to probe open network ports. This reconnaissance phase precedes targeted system exploitation.",
      questions: [
        QuizQuestion(
          question:
              "What primary objective does an attacker pursue when conducting a Port Scan?",
          options: [
            "To map active services and identify unpatched system vulnerabilities",
            "To immediately exfiltrate internal system files",
            "To optimize target network latency",
          ],
          correctIndex: 0,
          explanation:
              "Port scans map exposed entry points to discover vulnerable services for subsequent attacks.",
        ),
        QuizQuestion(
          question:
              "What security vulnerability is introduced when Universal Plug and Play (UPnP) is active?",
          options: [
            "It may autonomously map internal device ports to the public internet",
            "It completely disables local Wi-Fi connectivity",
            "It disconnects physical network cables",
          ],
          correctIndex: 0,
          explanation:
              "UPnP permits unauthenticated port forwarding, potentially exposing private local services globally.",
        ),
        QuizQuestion(
          question:
              "How does a firewall 'Stealth Mode' mitigate network reconnaissance?",
          options: [
            "It drops unauthorized probe packets without sending ICMP or TCP response packets",
            "It automatically turns off device monitors",
            "It clears local system log records",
          ],
          correctIndex: 0,
          explanation:
              "Stealth mode silences responses, making the target host invisible to basic sweeping tools.",
        ),
        QuizQuestion(
          question:
              "Which open-source tool is widely utilized for network discovery and security auditing?",
          options: ["Nmap", "Notepad++", "VLC Media Player"],
          correctIndex: 0,
          explanation:
              "Nmap is the industry standard for network mapping, port scanning, and OS fingerprinting.",
        ),
        QuizQuestion(
          question:
              "What does a high volume of ICMP Echo Requests (Pings) targeting a subnet signify?",
          options: [
            "An automated sweep identifying active live hosts",
            "An inbound email transmission",
            "Network bandwidth optimization",
          ],
          correctIndex: 0,
          explanation:
              "ICMP sweeping is the preliminary phase used by adversaries to enumerate responsive target hosts.",
        ),
        QuizQuestion(
          question:
              "Which port status indicates an active service listening for incoming connections?",
          options: ["Open", "Closed", "Filtered"],
          correctIndex: 0,
          explanation:
              "An 'Open' port accepts connections, requiring rigorous patch management to prevent exploit execution.",
        ),
        QuizQuestion(
          question:
              "What is the recommended defense for administrative ports like SSH (22) or RDP (3389)?",
          options: [
            "Change default ports and enforce key-based or MFA authentication",
            "Turn off physical display monitors",
            "Leave default settings exposed to the public internet",
          ],
          correctIndex: 0,
          explanation:
              "Altering default ports filters automated script sweeps, while key authentication stops brute-force attempts.",
        ),
        QuizQuestion(
          question:
              "What information is collected during a 'Banner Grabbing' attack?",
          options: [
            "Service application names and exact software version strings",
            "Unencrypted network image files",
            "Local router hardware routing tables",
          ],
          correctIndex: 0,
          explanation:
              "Banner information exposes specific version numbers, allowing attackers to lookup matching CVE exploits.",
        ),
        QuizQuestion(
          question:
              "What action does a Tier 1 security policy typically trigger upon detecting port probes?",
          options: [
            "Audit log creation and event tracking without proactive blocking",
            "Immediate physical system shutdown",
            "Automatic hard drive reformatting",
          ],
          correctIndex: 0,
          explanation:
              "Tier 1 addresses low-severity events through logging to track anomaly trends before active intervention.",
        ),
        QuizQuestion(
          question:
              "How can users minimize device exposure when connected to public Wi-Fi networks?",
          options: [
            "Enable host firewalls and disable local network discovery/sharing",
            "Set the device hostname to their full legal name",
            "Remove local device authentication passwords",
          ],
          correctIndex: 0,
          explanation:
              "Configuring public profile rules blocks inbound SMB and discovery probes from local network peers.",
        ),
      ],
    ),

    // ------------------------------------------------------------------
    // 3. DoS & Flooding Attack (Tier 3) - 10 Questions
    // ------------------------------------------------------------------
    "Critical Attack (SYN Flood)": ThreatEducationData(
      categoryTitle: "🚨 Denial of Service (DoS / SYN Flood)",
      overview:
          "Burst of high-frequency TCP SYN packets detected. The attack exhausts system connection queues, preventing legitimate traffic.",
      questions: [
        QuizQuestion(
          question:
              "How does a TCP SYN Flood exploit the Three-Way Handshake mechanism?",
          options: [
            "It sends SYN requests while suppressing final ACK responses, saturating backlogs",
            "It transmits corrupted payload files",
            "It exploits weak account passwords",
          ],
          correctIndex: 0,
          explanation:
              "Uncompleted handshakes leave connections in SYN_RECV state, consuming memory until new connections are denied.",
        ),
        QuizQuestion(
          question:
              "When a SYN Flood triggers a Tier 3 alert, what action does the IPS module take?",
          options: [
            "Instantly blocks the source IP at the kernel firewall level (iptables)",
            "Dispatches an email notice to the originating host",
            "Closes active browser windows",
          ],
          correctIndex: 0,
          explanation:
              "Tier 3 imposes immediate IPS countermeasures to block malicious traffic at the OS packet filter layer.",
        ),
        QuizQuestion(
          question:
              "What distinguishes a Distributed Denial of Service (DDoS) from a single DoS attack?",
          options: [
            "DDoS originates simultaneously from a botnet of compromised hosts",
            "DDoS targets mobile devices exclusively",
            "DDoS operates without requiring network connectivity",
          ],
          correctIndex: 0,
          explanation:
              "DDoS leverages distributed botnets to multiply traffic volume, making simple single-IP blocks insufficient.",
        ),
        QuizQuestion(
          question:
              "Which kernel-level technique helps mitigate SYN Flood state table exhaustion?",
          options: [
            "SYN Cookies",
            "Automatic system rebooting",
            "Clearing local DNS caches",
          ],
          correctIndex: 0,
          explanation:
              "SYN Cookies encode sequence details into initial responses, removing the need to allocate queue memory during handshakes.",
        ),
        QuizQuestion(
          question:
              "Which core principle of the CIA Triad does a Denial of Service attack target?",
          options: ["Availability", "Confidentiality", "Integrity"],
          correctIndex: 0,
          explanation:
              "DoS attacks focus specifically on disrupting operational Availability by overwhelming host resources.",
        ),
        QuizQuestion(
          question:
              "What does 'Rate Limiting' accomplish when configured on a network firewall?",
          options: [
            "Restricts the maximum allowable connection requests per IP per second",
            "Throttles global file download speeds",
            "Caps monitor refresh rates",
          ],
          correctIndex: 0,
          explanation:
              "Rate limiting throttles traffic bursts exceeding threshold boundaries to prevent buffer saturation.",
        ),
        QuizQuestion(
          question:
              "What mechanism causes resource exhaustion during a UDP Flood attack?",
          options: [
            "Flooding random ports forces continuous host inspection and ICMP unreachable processing",
            "Sending high-definition video streams",
            "Distributing bulk spam emails",
          ],
          correctIndex: 0,
          explanation:
              "UDP floods overwhelm target network interfaces and CPU processing with connectionless datagram processing.",
        ),
        QuizQuestion(
          question:
              "What advantage does 'Dynamic Temporary Blacklisting' offer in IPS design?",
          options: [
            "Mitigates immediate threats while mitigating risks from IP spoofing collateral damage",
            "Eliminates memory overhead completely",
            "Retains records permanently without cleanup",
          ],
          correctIndex: 0,
          explanation:
              "Temporary bans neutralize active floods while preventing legitimate hosts from being permanently locked out if IP spoofing occurred.",
        ),
        QuizQuestion(
          question:
              "Which infrastructure solution is deployed upstream to absorb large-scale volumetric DDoS traffic?",
          options: [
            "Cloud Scrubbing Centers / CDNs (e.g., Cloudflare)",
            "Local unmanaged network switches",
            "External USB storage media",
          ],
          correctIndex: 0,
          explanation:
              "Cloud scrubbing services provide massive edge network capacity to absorb and filter volumetric attack traffic.",
        ),
        QuizQuestion(
          question:
              "What does the 'CIA Triad' stand for in cybersecurity engineering?",
          options: [
            "Confidentiality, Integrity, Availability",
            "Control, Inspection, Auditing",
            "Crypto, Interpretation, Authentication",
          ],
          correctIndex: 0,
          explanation:
              "The CIA Triad forms the foundational framework for evaluating security controls and system protections.",
        ),
      ],
    ),
  };

  static ThreatEducationData getFallbackData() {
    return ThreatEducationData(
      categoryTitle: "🛡️ General Cyber Threat Advisory",
      overview:
          "An unexpected network event was recorded. Maintain active security configurations and verify incoming network traffic.",
      questions: [
        QuizQuestion(
          question:
              "What is the recommended baseline practice when security alerts are generated?",
          options: [
            "Verify event source details and ensure host systems apply current security patches",
            "Ignore warnings and continue operations",
            "Power off hardware immediately",
          ],
          correctIndex: 0,
          explanation:
              "Auditing system logs and applying security updates form essential defenses against persistent vulnerabilities.",
        ),
      ],
    );
  }
}
