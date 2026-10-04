import 'package:flutter/material.dart';
import 'threat_questions.dart';

class ThreatDetailsSheet extends StatefulWidget {
  final String attackType;
  final String title;
  final String srcIp;
  final String protocol;
  final int tier;
  final String timestamp;

  const ThreatDetailsSheet({
    super.key,
    required this.attackType,
    required this.title,
    required this.srcIp,
    required this.protocol,
    required this.tier,
    required this.timestamp,
  });

  // ⚠️ Make sure this static method is declared!
  static void show(
    BuildContext context, {
    required String attackType,
    required String title,
    required String srcIp,
    required String protocol,
    required int tier,
    required String timestamp,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => ThreatDetailsSheet(
        attackType: attackType,
        title: title,
        srcIp: srcIp,
        protocol: protocol,
        tier: tier,
        timestamp: timestamp,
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
    // Match the corresponding question bank; use fallback if no match is found
    _eduData = QuizBank.bank[widget.attackType] ?? QuizBank.getFallbackData();
    // 🎲 Each time the popup opens, a random question is selected from 10 questions!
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
