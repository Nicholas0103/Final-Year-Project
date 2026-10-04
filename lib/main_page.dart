import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'threat_details.dart';

class SecurityDashboardApp extends StatelessWidget {
  const SecurityDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FYP Threat Alert Platform',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepOrange,
        scaffoldBackgroundColor: const Color(0xFF121212),
        cardColor: const Color(0xFF1E1E1E),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DatabaseReference _alertsRef = FirebaseDatabase.instance.ref('alerts');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🛡️ FYP NIDS/IPS Dashboard'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1F1F1F),
        elevation: 2,
      ),
      body: StreamBuilder<DatabaseEvent>(
        stream: _alertsRef.onValue,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Load failed: ${snapshot.error}'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data?.snapshot.value;
          List<Map<String, dynamic>> alertList = [];
          int blockedCount = 0;

          if (data != null && data is Map) {
            data.forEach((key, value) {
              if (value is Map) {
                final item = Map<String, dynamic>.from(value);
                alertList.add(item);
                if (item['blocked'] == true) {
                  blockedCount++;
                }
              }
            });
            alertList.sort(
              (a, b) => (b['created_at'] ?? 0).compareTo(a['created_at'] ?? 0),
            );
          }

          final bool hasRecentThreat = alertList.isNotEmpty;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildThreatStatusCard(hasRecentThreat, alertList.length),
                const SizedBox(height: 16),
                _buildMetricsRow(alertList.length, blockedCount),
                const SizedBox(height: 20),
                const Text(
                  "Live attack and alert log (tap a card for anti-scam education)",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: alertList.isEmpty
                      ? const Center(
                          child: Text(
                            "No alerts yet; the system is running safely",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: alertList.length,
                          itemBuilder: (context, index) {
                            final alert = alertList[index];
                            return _buildAlertTile(context, alert);
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildThreatStatusCard(bool hasThreat, int totalAlerts) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: hasThreat
            ? Colors.red.shade900.withOpacity(0.4)
            : Colors.green.shade900.withOpacity(0.4),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasThreat ? Colors.redAccent : Colors.greenAccent,
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Icon(
            hasThreat ? Icons.warning_amber_rounded : Icons.shield_rounded,
            size: 48,
            color: hasThreat ? Colors.redAccent : Colors.greenAccent,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hasThreat ? "THREAT DETECTED" : "SYSTEM SECURE",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: hasThreat ? Colors.redAccent : Colors.greenAccent,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  hasThreat
                      ? "Snort NIDS is actively detecting and blocking network intrusions"
                      : "The system is currently not receiving high-risk attack traffic",
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsRow(int total, int blocked) {
    return Row(
      children: [
        Expanded(
          child: _buildMetricTile(
            "Total alerts captured",
            "$total",
            Colors.orangeAccent,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildMetricTile(
            "IPS blocked successfully",
            "$blocked",
            Colors.redAccent,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricTile(String title, String count, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          Text(
            count,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertTile(BuildContext context, Map<String, dynamic> alert) {
    final bool isBlocked = alert['blocked'] == true;
    final String srcIp = alert['src_ip'] ?? alert['srcIp'] ?? 'Unknown';
    final String msg = alert['message'] ?? alert['title'] ?? 'No Description';
    final String timestamp = alert['timestamp'] ?? '';
    final String proto = alert['protocol'] ?? 'IP';

    int rawTier = 1;
    if (alert['tier'] != null) {
      rawTier = int.tryParse(alert['tier'].toString()) ?? 1;
    }

    String attackType =
        alert['attack_type'] ?? alert['category'] ?? 'Text-Based Scam Detected';

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: () {
          ThreatDetailsSheet.show(
            context,
            attackType: attackType,
            title: msg,
            srcIp: srcIp,
            protocol: proto,
            tier: rawTier,
            timestamp: timestamp,
          );
          // Open the anti-scam/security education card in a modal
          //_showTrainingCard(context, alert);
        },
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: isBlocked
              ? Colors.red.shade900
              : Colors.orange.shade900,
          child: Icon(
            isBlocked ? Icons.block : Icons.notifications_active,
            color: Colors.white,
          ),
        ),
        title: Text(
          msg,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Source IP: $srcIp | Protocol: $proto",
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 2),
              Text(
                "Time: $timestamp | 💡 Tap to view security analysis",
                style: const TextStyle(color: Colors.grey, fontSize: 11),
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      ),
    );
  }

  // Display the Interactive Scam Training Card in a modal
  void _showTrainingCard(BuildContext context, Map<String, dynamic> alert) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return ScamTrainingModal(alert: alert);
      },
    );
  }
}

// Interactive micro-quiz module component
class ScamTrainingModal extends StatefulWidget {
  final Map<String, dynamic> alert;
  const ScamTrainingModal({super.key, required this.alert});

  @override
  State<ScamTrainingModal> createState() => _ScamTrainingModalState();
}

class _ScamTrainingModalState extends State<ScamTrainingModal> {
  int? selectedOption;
  bool isSubmitted = false;

  @override
  Widget build(BuildContext context) {
    final String msg = widget.alert['message'] ?? 'Threat Detected';
    final String srcIp = widget.alert['src_ip'] ?? 'Unknown';
    final String proto = widget.alert['protocol'] ?? 'ICMP';
    final bool isBlocked = widget.alert['blocked'] == true;

    return Padding(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.school, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                    "Cybersecurity & Anti-Scam Knowledge Card",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(color: Colors.grey),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepOrange.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepOrange),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.warning, color: Colors.deepOrange),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        msg,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(color: Colors.white24, height: 20),
                Text(
                  "Malicious source IP: $srcIp",
                  style: const TextStyle(color: Colors.white70),
                ),
                Text(
                  "Protocol type: $proto",
                  style: const TextStyle(color: Colors.white70),
                ),
                Text(
                  "Blocking status: ${isBlocked ? 'Successfully blocked by the iptables firewall' : 'Alerted'}",
                  style: TextStyle(
                    color: isBlocked ? Colors.greenAccent : Colors.orangeAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 2. Threat analysis
          const Text(
            "📖 Attack mechanism analysis (Security Insights)",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 46, 46, 46),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              "ICMP ping scan (ping probing) is often the first step attackers take in a network attack.\n\n"
              "Attackers send a large number of ICMP Echo Request packets to your public or local IP address. If your device responds, the attacker confirms that the IP is active and can then proceed with port scanning or exploitation.",
              style: TextStyle(
                color: Colors.white70,
                height: 1.5,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 20),
          // 2. Micro-quiz question
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.withOpacity(0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "🧠 In-class micro-quiz (Micro-Quiz):",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "If your personal computer or server keeps responding to ping probes on the public internet, what is the main potential security risk?",
                  style: TextStyle(fontSize: 13, height: 1.3),
                ),
                const SizedBox(height: 12),

                // Option 1
                _buildQuizOption(
                  index: 0,
                  text:
                      "A. This will directly damage the computer GPU hardware",
                  isCorrect: false,
                ),
                const SizedBox(height: 8),

                // Option 2
                _buildQuizOption(
                  index: 1,
                  text:
                      "B. It exposes the host as online and makes it vulnerable to DDoS or further scanning",
                  isCorrect: true,
                ),
                const SizedBox(height: 8),

                // Option 3
                _buildQuizOption(
                  index: 2,
                  text:
                      "C. It will automatically leak mobile banking passwords",
                  isCorrect: false,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Submit button / result message
          if (isSubmitted) ...[
            Container(
              padding: const EdgeInsets.all(12),
              width: double.infinity,
              decoration: BoxDecoration(
                color: selectedOption == 1
                    ? Colors.green.shade900.withOpacity(0.5)
                    : Colors.red.shade900.withOpacity(0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                selectedOption == 1
                    ? "🎉 Correct! Your IPS firewall automatically blocked this IP, effectively cutting off the attacker's further probing."
                    : "❌ Incorrect. ICMP ping is mainly reconnaissance; exposing your online status makes devices highly vulnerable to attack.",
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
          ],

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
              ),
              onPressed: selectedOption == null
                  ? null
                  : () {
                      setState(() {
                        isSubmitted = true;
                      });
                    },
              child: Text(isSubmitted ? "Finish learning" : "Submit answer"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizOption({
    required int index,
    required String text,
    required bool isCorrect,
  }) {
    final bool isSelected = selectedOption == index;
    Color borderColor = Colors.grey.shade700;

    if (isSubmitted) {
      if (isCorrect) borderColor = Colors.greenAccent;
      if (isSelected && !isCorrect) borderColor = Colors.redAccent;
    } else if (isSelected) {
      borderColor = Colors.amber;
    }

    return InkWell(
      onTap: isSubmitted
          ? null
          : () {
              setState(() {
                selectedOption = index;
              });
            },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.amber.withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor, width: isSelected ? 1.5 : 1.0),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? Colors.amber : Colors.grey,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 12))),
          ],
        ),
      ),
    );
  }
}
