import 'package:flutter/material.dart';
import 'threat_questions.dart';
import 'package:firebase_database/firebase_database.dart';

class BlockUnblockButton extends StatefulWidget {
  final String alertKey;
  final String sourceIp;
  final bool initialBlocked;

  const BlockUnblockButton({
    super.key,
    required this.alertKey,
    required this.sourceIp,
    required this.initialBlocked,
  });

  @override
  State<BlockUnblockButton> createState() => _BlockUnblockButtonState();
}

class _BlockUnblockButtonState extends State<BlockUnblockButton> {
  late bool isBlocked;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    isBlocked = widget.initialBlocked;
  }

  Future<void> _handleIpBlockToggle() async {
    final String action = isBlocked ? "unblock" : "block";

    setState(() {
      isLoading = true;
    });

    try {
      final DatabaseReference dbRef = FirebaseDatabase.instance.ref();

      // Send global command to Firebase for Python listener
      await dbRef.child("commands").set({
        "action": action,
        "ip": widget.sourceIp,
        "timestamp": DateTime.now().millisecondsSinceEpoch,
      });

      // Update local alert status in Realtime Database
      await dbRef.child("alerts/${widget.alertKey}").update({
        "blocked": !isBlocked,
        "status_action": !isBlocked
            ? "BLOCKED VIA IPTABLES"
            : "LOGGED & MONITORED",
      });

      setState(() {
        isBlocked = !isBlocked;
        isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isBlocked
                  ? "🚨 IP ${widget.sourceIp} has been BLOCKED!"
                  : "🔓 IP ${widget.sourceIp} has been UNBLOCKED!",
            ),
            backgroundColor: isBlocked ? Colors.redAccent : Colors.green,
          ),
        );
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Failed to update status: $e"),
            backgroundColor: Colors.grey[800],
          ),
        );
      }
    }
  }

  void _showConfirmationDialog() {
    final String actionText = isBlocked ? "Unblock" : "Block";
    final String warningText = isBlocked
        ? "This will remove the active iptables firewall rule and allow traffic from ${widget.sourceIp}."
        : "This will execute an iptables rule on the Linux kernel to drop all incoming packets from ${widget.sourceIp}.";

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E2C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            "Confirm $actionText IP?",
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            warningText,
            style: const TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("Cancel", style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: isBlocked ? Colors.green : Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                _handleIpBlockToggle();
              },
              child: Text(
                "Confirm $actionText",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: isBlocked ? Colors.grey[800] : Colors.redAccent,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isBlocked ? Colors.greenAccent : Colors.red,
              width: 1,
            ),
          ),
        ),
        onPressed: isLoading ? null : _showConfirmationDialog,
        icon: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(
                isBlocked ? Icons.lock_open : Icons.block,
                color: isBlocked ? Colors.greenAccent : Colors.white,
              ),
        label: Text(
          isBlocked ? "UNBLOCK IP ADDRESS" : "BLOCK IP ADDRESS",
          style: TextStyle(
            color: isBlocked ? Colors.greenAccent : Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}

class ThreatDetailsSheet extends StatefulWidget {
  final String alertKey;
  final String attackType;
  final String title;
  final String srcIp;
  final String protocol;
  final int tier;
  final String timestamp;
  final bool initialBlocked;

  const ThreatDetailsSheet({
    super.key,
    required this.alertKey,
    required this.attackType,
    required this.title,
    required this.srcIp,
    required this.protocol,
    required this.tier,
    required this.timestamp,
    required this.initialBlocked,
  });

  static void show(
    BuildContext context, {
    required String alertKey,
    required String attackType,
    required String title,
    required String srcIp,
    required String protocol,
    required int tier,
    required String timestamp,
    required bool initialBlocked,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ThreatDetailsSheet(
        alertKey: alertKey,
        attackType: attackType,
        title: title,
        srcIp: srcIp,
        protocol: protocol,
        tier: tier,
        timestamp: timestamp,
        initialBlocked: initialBlocked,
      ),
    );
  }

  @override
  _ThreatDetailsSheetState createState() => _ThreatDetailsSheetState();
}

class _ThreatDetailsSheetState extends State<ThreatDetailsSheet> {
  late ThreatEducationData _eduData;
  late QuizQuestion _currentQuestion;
  int? _selectedOption;
  bool _hasAnswered = false;

  @override
  void initState() {
    super.initState();
    _eduData = QuizBank.bank[widget.attackType] ?? QuizBank.getFallbackData();
    _currentQuestion = _eduData.getRandomQuestion();
  }

  Color _getTierColor() {
    switch (widget.tier) {
      case 3:
        return Colors.redAccent;
      case 2:
        return Colors.orangeAccent;
      default:
        return Colors.blueAccent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = _getTierColor();

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E2C),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top handle bar
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),

          // Title bar
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: themeColor.withOpacity(0.2),
                  border: Border.all(color: themeColor),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "Tier ${widget.tier}",
                  style: TextStyle(
                    color: themeColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Log metadata card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMetaItem("Source IP", widget.srcIp),
                _buildMetaItem("Protocol", widget.protocol),
                _buildMetaItem("Time", widget.timestamp),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Scrollable area: analysis + random quiz
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Attack mechanism overview
                  Text(
                    _eduData.categoryTitle,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _eduData.overview,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const Divider(color: Colors.white12, height: 30),

                  // 🎮 Random anti-scam micro-quiz module
                  Row(
                    children: const [
                      Icon(
                        Icons.quiz_outlined,
                        color: Colors.amberAccent,
                        size: 20,
                      ),
                      SizedBox(width: 6),
                      Text(
                        "Anti-Scam Micro-Test (Randomized Training)",
                        style: TextStyle(
                          color: Colors.amberAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    _currentQuestion.question,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Option list
                  ...List.generate(_currentQuestion.options.length, (index) {
                    bool isSelected = _selectedOption == index;
                    bool isCorrect = index == _currentQuestion.correctIndex;

                    Color btnBg = Colors.white.withOpacity(0.05);
                    Color borderColor = Colors.white12;

                    if (_hasAnswered) {
                      if (isCorrect) {
                        btnBg = Colors.green.withOpacity(0.2);
                        borderColor = Colors.greenAccent;
                      } else if (isSelected && !isCorrect) {
                        btnBg = Colors.red.withOpacity(0.2);
                        borderColor = Colors.redAccent;
                      }
                    }

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: InkWell(
                        onTap: _hasAnswered
                            ? null
                            : () {
                                setState(() {
                                  _selectedOption = index;
                                  _hasAnswered = true;
                                });
                              },
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: btnBg,
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _currentQuestion.options[index],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              if (_hasAnswered && isCorrect)
                                const Icon(
                                  Icons.check_circle,
                                  color: Colors.greenAccent,
                                  size: 18,
                                ),
                              if (_hasAnswered && isSelected && !isCorrect)
                                const Icon(
                                  Icons.cancel,
                                  color: Colors.redAccent,
                                  size: 18,
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

                  // Explanation area
                  if (_hasAnswered) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.amber.withOpacity(0.3),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.lightbulb_outline,
                            color: Colors.amberAccent,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _currentQuestion.explanation,
                              style: const TextStyle(
                                color: Colors.amber,
                                fontSize: 12,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  BlockUnblockButton(
                    alertKey: widget.alertKey,
                    sourceIp: widget.srcIp,
                    initialBlocked: widget.initialBlocked,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaItem(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white38, fontSize: 11),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
