import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app_colors.dart';
import 'badge_progress.dart';
import 'threat_questions.dart';

class LearnPage extends StatelessWidget {
  const LearnPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 112),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Learn digital resilience',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Text(
            'Build the skills to spot scams, understand alerts, and respond safely online.',
            style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 18),
          _ThreatLibraryLauncher(onTap: () => _openThreatLibrary(context)),
          const SizedBox(height: 18),
          const _LearnSectionTitle(title: 'Quick spot challenge'),
          const SizedBox(height: 8),
          const _QuickSpotChallenge(),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF21483B), Color(0xFF1E344B)],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.school_rounded, color: Color(0xFF78D9C0), size: 28),
                SizedBox(height: 10),
                Text(
                  'What you will learn',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  'Recognize social-engineering tricks, read Snort alert severity, and choose practical steps that protect your accounts and devices.',
                  style: TextStyle(color: Colors.white70, height: 1.45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _LearnSectionTitle(title: 'Your learning path'),
          const SizedBox(height: 8),
          _LearnLesson(
            icon: Icons.message_rounded,
            color: const Color(0xFFFFB547),
            title: 'Spot scam messages',
            subtitle: 'Look for pressure, impersonation, and suspicious links',
            content:
                'Scam messages often create urgency (“act now”), threaten account closure, offer unexpected rewards, or ask for passwords and one-time codes. Check the sender and destination independently. Do not open an unexpected link; use the official app or a trusted contact method instead.',
          ),
          _LearnLesson(
            icon: Icons.radar_rounded,
            color: const Color(0xFF78D9C0),
            title: 'Understand Snort alerts',
            subtitle:
                'An alert is a signal to assess—not a verdict about a person',
            content:
                'This project groups detected activity into three tiers: Tier 1 records lower-severity reconnaissance such as port probing; Tier 2 highlights patterns such as text-based scams; Tier 3 represents higher-severity activity such as flooding, where the IPS may block traffic. Read the alert details and blocked status together.',
          ),
          _LearnLesson(
            icon: Icons.shield_rounded,
            color: const Color(0xFF8AA6FF),
            title: 'Respond without panic',
            subtitle: 'Pause, verify, protect, and report',
            content:
                'Pause before replying or clicking. Verify claims through a known official channel. If you shared a password, change it from the official site and enable multi-factor authentication. Tell a trusted adult, school contact, or service provider, and report the message using the platform’s reporting tools.',
          ),
          _LearnLesson(
            icon: Icons.science_rounded,
            color: const Color(0xFFC68CFF),
            title: 'Learn safely in the lab',
            subtitle: 'Practice detection and prevention responsibly',
            content:
                'Use only the project’s authorized test environment and sample traffic. Review how Snort rules detect events and how the dashboard communicates them. Never scan, flood, or test systems, networks, or accounts unless you have explicit permission.',
          ),
          const SizedBox(height: 18),
          const _LearnSectionTitle(title: 'Quick practice'),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E24),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '“Your account will be locked today. Verify now using this link.”',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 10),
                _PracticeClue(text: 'Urgent threat designed to rush you'),
                _PracticeClue(text: 'Unexpected link asking you to act'),
                _PracticeClue(
                  text: 'Safer move: open the official app yourself',
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _LearnSectionTitle(title: 'How this platform helps'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _LearningTag(
                icon: Icons.sensors_rounded,
                label: 'Snort detection',
                color: AppColors.tierColors[0],
              ),
              _LearningTag(
                icon: Icons.notifications_active_rounded,
                label: 'Clear alerts',
                color: AppColors.tierColors[1],
              ),
              _LearningTag(
                icon: Icons.block_rounded,
                label: 'IPS response',
                color: AppColors.tierColors[2],
              ),
              const _LearningTag(
                icon: Icons.psychology_alt_rounded,
                label: 'Scam resilience',
                color: Color(0xFF8AA6FF),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openThreatLibrary(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _ThreatLearningLibrary(),
    );
  }
}

class _ThreatLibraryLauncher extends StatelessWidget {
  const _ThreatLibraryLauncher({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF31345C), Color(0xFF202B43)],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: const Color(0xFF9AA7FF).withValues(alpha: 0.4),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF7189F4).withValues(alpha: 0.12),
              blurRadius: 18,
              offset: const Offset(0, 7),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF9AA7FF).withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Color(0xFFB9C3FF),
                size: 24,
              ),
            ),
            const SizedBox(width: 13),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Explore threat lessons',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Learn all 6 threats, grouped by tier',
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Color(0xFFB9C3FF),
              size: 17,
            ),
          ],
        ),
      ),
    ),
  );
}

class _QuickSpotChallenge extends StatefulWidget {
  const _QuickSpotChallenge();

  @override
  State<_QuickSpotChallenge> createState() => _QuickSpotChallengeState();
}

class _QuickSpotChallengeState extends State<_QuickSpotChallenge> {
  static const _storageKey = 'quick_spot_daily_state_v2';
  static const _questionsPerDay = 3;

  bool _isLoading = true;
  bool _isSaving = false;
  bool _isReplay = false;
  bool _dailyComplete = false;
  String? _error;
  late String _today;
  List<int> _questionIndices = [];
  List<List<int>> _choiceOrders = [];
  List<int?> _dailyAnswers = List<int?>.filled(_questionsPerDay, null);
  int _dailyIndex = 0;
  int _replayIndex = 0;
  int? _replayAnswer;
  String? _replayCompletionId;

  @override
  void initState() {
    super.initState();
    _today = _dateKey(DateTime.now());
    _loadChallenge();
  }

  static String _dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  Future<void> _loadChallenge() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final preferences = await SharedPreferences.getInstance();
      final saved = preferences.getString(_storageKey);
      if (saved != null) {
        final decoded = jsonDecode(saved);
        if (decoded is Map<String, dynamic> && _restoreSavedState(decoded)) {
          if (mounted) setState(() => _isLoading = false);
          return;
        }
      }

      final random = Random();
      final selectedIndices = QuickSpotChallengeBank.selectDailyQuestions(
        random,
      );
      final choiceOrders = List.generate(
        _questionsPerDay,
        (_) => QuickSpotChallengeBank.randomChoiceOrder(random),
      );
      final answers = List<int?>.filled(_questionsPerDay, null);
      await _writeDailyState(
        selectedIndices: selectedIndices,
        choiceOrders: choiceOrders,
        answers: answers,
        currentIndex: 0,
        completed: false,
      );
      if (!mounted) return;
      setState(() {
        _questionIndices = selectedIndices;
        _choiceOrders = choiceOrders;
        _dailyAnswers = answers;
        _dailyIndex = 0;
        _dailyComplete = false;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = "Could not load today's challenge: $error";
        _isLoading = false;
      });
    }
  }

  bool _restoreSavedState(Map<String, dynamic> saved) {
    final indicesValue = saved['indices'];
    final choiceOrdersValue = saved['choiceOrders'];
    final answersValue = saved['answers'];
    final currentValue = saved['currentIndex'];
    final completedValue = saved['completed'];
    if (saved['date'] != _today ||
        indicesValue is! List ||
        answersValue is! List ||
        currentValue is! int ||
        completedValue is! bool ||
        indicesValue.length != _questionsPerDay ||
        answersValue.length != _questionsPerDay ||
        !indicesValue.every(
          (value) =>
              value is int &&
              value >= 0 &&
              value < QuickSpotChallengeBank.questions.length,
        ) ||
        indicesValue.toSet().length != _questionsPerDay ||
        !answersValue.every(
          (value) => value == null || (value is int && value >= 0 && value < 3),
        ) ||
        currentValue < 0 ||
        currentValue > _questionsPerDay) {
      return false;
    }

    final indices = indicesValue.cast<int>();
    final hasValidChoiceOrders =
        choiceOrdersValue is List &&
        choiceOrdersValue.length == _questionsPerDay &&
        choiceOrdersValue.every(
          (order) =>
              order is List &&
              order.length == 3 &&
              order.every((value) => value is int && value >= 0 && value < 3) &&
              order.toSet().length == 3,
        );
    final choiceOrders = hasValidChoiceOrders
        ? choiceOrdersValue
              .map<List<int>>((order) => (order as List).cast<int>())
              .toList()
        : List.generate(
            _questionsPerDay,
            (_) => QuickSpotChallengeBank.randomChoiceOrder(Random()),
          );
    final tiers = indices
        .map(
          (index) => QuickSpotChallengeBank.tierForThreat(
            QuickSpotChallengeBank.questions[index].threatType,
          ),
        )
        .toList();
    if (tiers[0] != 1 || tiers[1] != 2 || tiers[2] != 3) return false;
    final answers = answersValue
        .map<int?>((value) => value == null ? null : value as int)
        .toList();
    for (var index = 0; index < currentValue; index++) {
      if (answers[index] == null) return false;
    }
    if (completedValue &&
        (currentValue != _questionsPerDay || answers.contains(null))) {
      return false;
    }

    _questionIndices = indices;
    _choiceOrders = choiceOrders;
    _dailyAnswers = answers;
    _dailyIndex = currentValue;
    _dailyComplete = completedValue;
    return true;
  }

  Future<void> _writeDailyState({
    required List<int> selectedIndices,
    required List<List<int>> choiceOrders,
    required List<int?> answers,
    required int currentIndex,
    required bool completed,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _storageKey,
      jsonEncode({
        'date': _today,
        'indices': selectedIndices,
        'choiceOrders': choiceOrders,
        'answers': answers,
        'currentIndex': currentIndex,
        'completed': completed,
      }),
    );
    if (!saved) {
      throw StateError('The daily challenge progress could not be saved.');
    }
  }

  Future<void> _selectDailyAnswer(int answerIndex) async {
    if (_isSaving || _dailyAnswers[_dailyIndex] != null) return;
    final answers = List<int?>.of(_dailyAnswers)..[_dailyIndex] = answerIndex;
    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      await _writeDailyState(
        selectedIndices: _questionIndices,
        choiceOrders: _choiceOrders,
        answers: answers,
        currentIndex: _dailyIndex,
        completed: false,
      );
      if (!mounted) return;
      setState(() {
        _dailyAnswers = answers;
        _isSaving = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _error = 'Your answer was not saved. Please try again. ($error)';
      });
    }
  }

  Future<void> _nextDailyQuestion() async {
    if (_isSaving || _dailyAnswers[_dailyIndex] == null) return;
    final nextIndex = _dailyIndex + 1;
    final completed = nextIndex == _questionsPerDay;
    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      if (completed) {
        await BadgeProgress.recordQuickSpotDailyCompletion(_today);
      }
      await _writeDailyState(
        selectedIndices: _questionIndices,
        choiceOrders: _choiceOrders,
        answers: _dailyAnswers,
        currentIndex: nextIndex,
        completed: completed,
      );
      if (!mounted) return;
      setState(() {
        _dailyIndex = nextIndex;
        _dailyComplete = completed;
        _isSaving = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _error =
            'Could not save your challenge progress. Please try again. ($error)';
      });
    }
  }

  void _startReplay() {
    setState(() {
      _isReplay = true;
      _replayIndex = 0;
      _replayAnswer = null;
      _replayCompletionId =
          '${DateTime.now().microsecondsSinceEpoch}_${Random().nextInt(1 << 32)}';
      _error = null;
    });
  }

  void _selectReplayAnswer(int answerIndex) {
    if (_replayAnswer != null) return;
    setState(() => _replayAnswer = answerIndex);
  }

  Future<void> _nextReplayQuestion() async {
    if (_isSaving || _replayAnswer == null) return;
    if (_replayIndex == _questionsPerDay - 1) {
      final completionId = _replayCompletionId;
      if (completionId == null) {
        setState(() {
          _error = 'Could not identify this review. Please restart it.';
        });
        return;
      }
      setState(() {
        _isSaving = true;
        _error = null;
      });
      try {
        await BadgeProgress.recordQuickSpotReviewCompletion(completionId);
        if (!mounted) return;
        setState(() {
          _isReplay = false;
          _replayAnswer = null;
          _replayCompletionId = null;
          _isSaving = false;
        });
      } catch (error) {
        if (!mounted) return;
        setState(() {
          _isSaving = false;
          _error =
              'Could not save your review badge progress. Please try again. ($error)';
        });
      }
      return;
    }
    setState(() {
      _replayIndex++;
      _replayAnswer = null;
    });
  }

  QuickSpotQuestion _questionAt(int index) =>
      QuickSpotChallengeBank.questions[_questionIndices[index]];

  List<QuickSpotChoice> _choicesAt(int index) {
    final question = _questionAt(index);
    if (index >= _choiceOrders.length) return question.choices;
    final order = _choiceOrders[index];
    if (order.length != question.choices.length ||
        order.toSet().length != question.choices.length ||
        order.any(
          (choiceIndex) =>
              choiceIndex < 0 || choiceIndex >= question.choices.length,
        )) {
      return question.choices;
    }
    return order.map((choiceIndex) => question.choices[choiceIndex]).toList();
  }

  Color _levelColor(QuickSpotAnswerLevel level) => switch (level) {
    QuickSpotAnswerLevel.correct => const Color(0xFF78D9A8),
    QuickSpotAnswerLevel.partial => const Color(0xFFFFC857),
    QuickSpotAnswerLevel.incorrect => const Color(0xFFFF7185),
  };

  IconData _levelIcon(QuickSpotAnswerLevel level) => switch (level) {
    QuickSpotAnswerLevel.correct => Icons.check_circle_rounded,
    QuickSpotAnswerLevel.partial => Icons.remove_circle_rounded,
    QuickSpotAnswerLevel.incorrect => Icons.cancel_rounded,
  };

  String _levelLabel(QuickSpotAnswerLevel level) => switch (level) {
    QuickSpotAnswerLevel.correct => 'Correct answer',
    QuickSpotAnswerLevel.partial => 'Partly correct',
    QuickSpotAnswerLevel.incorrect => 'Incorrect answer',
  };

  IconData _iconForThreat(String threatType) => switch (threatType) {
    'Text-based scam' => Icons.sms_rounded,
    'Phishing scam link' => Icons.link_rounded,
    'Password guessing attack' => Icons.lock_outline_rounded,
    'Port scanning' => Icons.radar_rounded,
    'Device scanning' => Icons.devices_rounded,
    'DoS attack' => Icons.warning_amber_rounded,
    _ => Icons.visibility_rounded,
  };

  int _tierForThreat(String threatType) =>
      QuickSpotChallengeBank.tierForThreat(threatType);

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return _challengeCard(
        const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: CircularProgressIndicator(),
          ),
        ),
      );
    }
    if (_error != null && _questionIndices.isEmpty) {
      return _challengeCard(
        Column(
          children: [
            Text(_error!, style: const TextStyle(color: Colors.redAccent)),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _loadChallenge,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Try again'),
            ),
          ],
        ),
      );
    }
    if (_isReplay) return _buildQuestion(replay: true);
    if (_dailyComplete) return _buildCompletionCard();
    return _buildQuestion(replay: false);
  }

  Widget _challengeCard(Widget child) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFF1E2432),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: const Color(0xFF8AA6FF).withValues(alpha: 0.3)),
    ),
    child: child,
  );

  Widget _buildCompletionCard() => _challengeCard(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.celebration_rounded, color: Color(0xFFFFC857), size: 24),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                'You did it!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          "You're so great! You've finished today's Quick Spot Challenge. Yippee! Come back tomorrow for three new questions.",
          style: TextStyle(color: Colors.white70, fontSize: 13, height: 1.45),
        ),
        const SizedBox(height: 14),
        _QuickSpotActionButton(
          label: "Repeat today's questions",
          icon: Icons.replay_rounded,
          onPressed: _startReplay,
        ),
      ],
    ),
  );

  Widget _buildQuestion({required bool replay}) {
    final index = replay ? _replayIndex : _dailyIndex;
    final question = _questionAt(index);
    final selectedAnswer = replay ? _replayAnswer : _dailyAnswers[index];
    final answered = selectedAnswer != null;
    final choices = _choicesAt(index);
    final selectedLevel = answered ? choices[selectedAnswer].level : null;
    final progressText = '${index + 1} of $_questionsPerDay';
    final tierColor =
        AppColors.tierColors[_tierForThreat(question.threatType) - 1];

    return _challengeCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.visibility_rounded,
                color: Color(0xFF9AA7FF),
                size: 19,
              ),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Quick Spot Challenge',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
              ),
              Text(
                progressText,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(_questionsPerDay, (segmentIndex) {
              final isComplete =
                  segmentIndex < index || (segmentIndex == index && answered);
              return Expanded(
                child: Container(
                  height: 7,
                  margin: EdgeInsets.only(
                    right: segmentIndex == _questionsPerDay - 1 ? 0 : 5,
                  ),
                  decoration: BoxDecoration(
                    color: isComplete ? tierColor : Colors.white12,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF151A25),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tierColor.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // 1. Left side group: Icon + Sender tightly packed together
                    Row(
                      mainAxisSize: MainAxisSize
                          .min, // Takes up only as much space as the icon and text need
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: const Color(
                            0xFF8AA6FF,
                          ).withValues(alpha: 0.16),
                          child: Icon(
                            _iconForThreat(question.threatType),
                            color: tierColor,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          question.sender,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),

                    // 2. This empty space safely fills the middle gap
                    const Spacer(),

                    // 3. Right side: Threat type badge, pinned cleanly to the right
                    Container(
                      constraints: const BoxConstraints(
                        maxWidth: 140, // Keeps it from expanding too much
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: tierColor.withValues(alpha: 0.13),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: tierColor.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Text(
                        question.threatType,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: tierColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Text(
                  '"${question.message}"',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Text(
            question.question,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          for (
            var choiceIndex = 0;
            choiceIndex < question.choices.length;
            choiceIndex++
          ) ...[
            if (choiceIndex > 0) const SizedBox(height: 7),
            _QuickSpotChoiceTile(
              choice: choices[choiceIndex],
              selected: selectedAnswer == choiceIndex,
              showResult: answered,
              enabled: !answered && !_isSaving,
              resultIcon: answered
                  ? _levelIcon(choices[choiceIndex].level)
                  : null,
              onTap: () => replay
                  ? _selectReplayAnswer(choiceIndex)
                  : _selectDailyAnswer(choiceIndex),
            ),
          ],
          if (answered) ...[
            const SizedBox(height: 11),
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: _levelColor(selectedLevel!).withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _levelColor(selectedLevel).withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Your answer is:',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Icon(
                        _levelIcon(selectedLevel),
                        color: _levelColor(selectedLevel),
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        _levelLabel(selectedLevel),
                        style: TextStyle(
                          color: _levelColor(selectedLevel),
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 9),
                    child: Divider(height: 1, color: Colors.white24),
                  ),
                  Text(
                    question.explanation,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 11),
            _QuickSpotActionButton(
              label: replay
                  ? index == _questionsPerDay - 1
                        ? 'Finish review'
                        : 'Next question'
                  : index == _questionsPerDay - 1
                  ? "Finish today's challenge"
                  : 'Next question',
              icon: replay && index == _questionsPerDay - 1
                  ? Icons.done_all_rounded
                  : Icons.arrow_forward_rounded,
              onPressed: _isSaving
                  ? null
                  : replay
                  ? _nextReplayQuestion
                  : _nextDailyQuestion,
              isLoading: _isSaving,
            ),
            if (!replay && _error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                style: const TextStyle(color: Colors.redAccent, fontSize: 11),
              ),
            ],
          ],
          if (_isSaving && !answered) ...[
            const SizedBox(height: 8),
            const LinearProgressIndicator(minHeight: 2),
          ],
          if (_error != null && !answered) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: const TextStyle(color: Colors.redAccent, fontSize: 11),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuickSpotChoiceTile extends StatelessWidget {
  const _QuickSpotChoiceTile({
    required this.choice,
    required this.selected,
    required this.showResult,
    required this.enabled,
    required this.resultIcon,
    required this.onTap,
  });

  final QuickSpotChoice choice;
  final bool selected;
  final bool showResult;
  final bool enabled;
  final IconData? resultIcon;
  final VoidCallback onTap;

  Color get _resultColor => switch (choice.level) {
    QuickSpotAnswerLevel.correct => const Color(0xFF78D9A8),
    QuickSpotAnswerLevel.partial => const Color(0xFFFFC857),
    QuickSpotAnswerLevel.incorrect => const Color(0xFFFF7185),
  };

  @override
  Widget build(BuildContext context) {
    final color = showResult ? _resultColor : const Color(0xFF8894B2);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
          decoration: BoxDecoration(
            color: showResult
                ? color.withValues(alpha: selected ? 0.17 : 0.08)
                : Colors.white.withValues(alpha: 0.035),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: showResult
                  ? color.withValues(alpha: selected ? 0.85 : 0.38)
                  : Colors.white.withValues(alpha: 0.1),
              width: selected ? 1.7 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showResult)
                Icon(resultIcon!, color: color, size: 18)
              else
                const Icon(
                  Icons.circle_outlined,
                  color: Colors.white38,
                  size: 17,
                ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      choice.text,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuickSpotActionButton extends StatelessWidget {
  const _QuickSpotActionButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: onPressed == null ? 0.55 : 1,
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF7189F4), Color(0xFF526DDA)],
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6079E8).withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            width: double.infinity,
            height: 48,
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          label,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(icon, size: 18, color: Colors.white),
                      ],
                    ),
            ),
          ),
        ),
      ),
    ),
  );
}

class _ThreatLesson {
  const _ThreatLesson({
    required this.title,
    required this.icon,
    required this.summary,
    required this.whatItIs,
    required this.howToRecognize,
    required this.whyItMatters,
    required this.safeResponse,
    required this.platformNote,
  });

  final String title;
  final IconData icon;
  final String summary;
  final String whatItIs;
  final String howToRecognize;
  final String whyItMatters;
  final String safeResponse;
  final String platformNote;
}

const _threatLessonsByTier = <int, List<_ThreatLesson>>{
  1: [
    _ThreatLesson(
      title: 'Device Scanning',
      icon: Icons.devices_rounded,
      summary: 'Someone is looking for active devices on a network.',
      whatItIs:
          'Device scanning sends discovery traffic to find which devices respond on a network. It can be part of routine network administration, but unexpected scanning may be early reconnaissance.',
      howToRecognize:
          'A security alert may show repeated connection or discovery attempts involving several local addresses. One alert alone does not prove a device was compromised.',
      whyItMatters:
          'Knowing which devices are visible helps explain how attackers can identify possible targets before attempting anything more harmful.',
      safeResponse:
          'Keep device and router software updated, use the network firewall, turn off sharing and discovery on public Wi-Fi, and report repeated unexpected activity to the network owner.',
      platformNote:
          'The project treats device discovery as a lower-severity Tier 1 signal for monitoring. The exact Snort rule and response depend on the configured rules.',
    ),
    _ThreatLesson(
      title: 'Port Scanning',
      icon: Icons.settings_ethernet_rounded,
      summary: 'Repeated checks look for network services that may be exposed.',
      whatItIs:
          'A port scan checks network connection points to learn whether services are available. Administrators use scans for authorized checks; unexpected scans can be reconnaissance.',
      howToRecognize:
          'Logs may show one source contacting multiple ports on a device over a short period, or repeated connection attempts that receive different responses.',
      whyItMatters:
          'Exposed or outdated services can increase risk. A scan is not itself proof that a service was accessed or exploited.',
      safeResponse:
          'Close services you do not use, keep systems patched, use a firewall, and ask a network administrator to investigate scans you do not recognize. Only scan systems with permission.',
      platformNote:
          'Port-probing activity is represented as a Tier 1 monitoring event in the current project training material.',
    ),
  ],
  2: [
    _ThreatLesson(
      title: 'Phishing Scam Link',
      icon: Icons.link_rounded,
      summary:
          'A deceptive link tries to steal information or lead to a harmful site.',
      whatItIs:
          'Phishing uses a message or website pretending to be a trusted organization to persuade someone to reveal credentials, payment details, or personal information.',
      howToRecognize:
          'Watch for look-alike domains, unexpected attachments, shortened URLs, unusual sender addresses, and requests that do not match what the real service would normally ask.',
      whyItMatters:
          'A convincing fake page can capture passwords or payment information. HTTPS only encrypts the connection; it does not prove that a website is legitimate.',
      safeResponse:
          'Do not follow an unexpected link. Open the official app or type a known address yourself, verify the request with the organization, and report suspicious messages.',
      platformNote:
          'The project’s current learning classification groups phishing-link alerts with Tier 2 social-engineering threats. Detection depends on configured rules and data.',
    ),
    _ThreatLesson(
      title: 'Text-Based Scam',
      icon: Icons.sms_rounded,
      summary:
          'A text message uses deception or pressure to prompt an unsafe action.',
      whatItIs:
          'Text-based scams (often called smishing) use SMS or messaging apps to impersonate a delivery company, bank, service provider, or someone the recipient knows.',
      howToRecognize:
          'Common clues include urgent threats, unexpected fees or prizes, requests for passwords or one-time codes, and links that do not match the claimed sender.',
      whyItMatters:
          'Scammers use urgency to bypass careful checking. Sharing a code or password can let someone take over an account.',
      safeResponse:
          'Pause and verify using a trusted contact method. Never share one-time codes or passwords in response to a message. If you clicked or shared details, contact the service through its official channel and secure the account.',
      platformNote:
          'Text-based scam patterns are treated as a Tier 2 learning topic in this project. An alert indicates a rule match, not certainty that a message is malicious.',
    ),
  ],
  3: [
    _ThreatLesson(
      title: 'DoS Attack',
      icon: Icons.speed_rounded,
      summary: 'A flood of traffic can make a service slow or unavailable.',
      whatItIs:
          'A denial-of-service attack overwhelms a device or service with requests or traffic so that legitimate users have difficulty reaching it. A distributed DoS uses multiple sources.',
      howToRecognize:
          'Possible signs include sudden service slowdown or unavailability alongside unusually high traffic. Network congestion or outages can have other causes too.',
      whyItMatters:
          'An unavailable service can interrupt communication, schoolwork, or access to important resources.',
      safeResponse:
          'Do not try to retaliate or generate test traffic. Notify the service or network administrator, preserve relevant alert details, and use an alternate trusted service while the issue is investigated.',
      platformNote:
          'The project’s training material treats severe flood events as Tier 3 and may apply IPS blocking. A blocked alert means the configured control reported a block; it is not a guarantee that all traffic was stopped.',
    ),
    _ThreatLesson(
      title: 'Password Guessing Attack',
      icon: Icons.password_rounded,
      summary: 'Repeated sign-in attempts try to guess or reuse a password.',
      whatItIs:
          'Password guessing includes repeated guesses and attempts using passwords exposed in other breaches. Automated attempts may target many accounts or focus on one account.',
      howToRecognize:
          'Look for repeated failed sign-ins, unfamiliar login notifications, unexpected password-reset messages, or account lockouts you did not trigger.',
      whyItMatters:
          'Weak or reused passwords can let an attacker access personal information and use the account to target others.',
      safeResponse:
          'Use a unique long password for each account, enable multi-factor authentication, use a password manager, and change a password immediately if a sign-in alert is not yours.',
      platformNote:
          'Password guessing is placed in Tier 2 for this learning guide. The actual alert tier should follow the project’s active Snort rule and middleware configuration.',
    ),
  ],
};

class _ThreatLearningLibrary extends StatefulWidget {
  const _ThreatLearningLibrary();

  @override
  State<_ThreatLearningLibrary> createState() => _ThreatLearningLibraryState();
}

class _ThreatLearningLibraryState extends State<_ThreatLearningLibrary> {
  int? _selectedTier;
  _ThreatLesson? _selectedLesson;

  @override
  Widget build(BuildContext context) {
    final tier = _selectedTier;
    final lesson = _selectedLesson;
    final tierColor = tier == null ? null : AppColors.tierColors[tier - 1];

    return SafeArea(
      top: false,
      child: FractionallySizedBox(
        heightFactor: 0.88,
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF171A24),
            borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 12, 12),
                child: Row(
                  children: [
                    if (tier != null)
                      IconButton(
                        tooltip: lesson == null ? 'All tiers' : 'Threats',
                        onPressed: () => setState(() {
                          if (lesson != null) {
                            _selectedLesson = null;
                          } else {
                            _selectedTier = null;
                          }
                        }),
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lesson?.title ??
                                (tier == null
                                    ? 'Threat learning library'
                                    : 'Tier $tier threats'),
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            lesson == null
                                ? 'Explore common alerts and safe responses'
                                : 'Learn the signs and what to do',
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: Colors.white12),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 180),
                  child: lesson != null
                      ? _buildLessonDetail(lesson, tierColor!)
                      : tier != null
                      ? _buildTierLessons(tier, tierColor!)
                      : _buildTierList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTierList() => ListView(
    key: const ValueKey('tier-list'),
    padding: const EdgeInsets.all(16),
    children: [
      const Text(
        'Start with a tier',
        style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
      ),
      const SizedBox(height: 10),
      for (var tier = 1; tier <= 3; tier++)
        _TierLearningCard(
          tier: tier,
          lessons: _threatLessonsByTier[tier]!,
          onTap: () => setState(() => _selectedTier = tier),
        ),
      const SizedBox(height: 4),
      Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.045),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, color: Colors.white54, size: 18),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                'These six lessons cover the current project examples. Snort can also generate alerts from other configured rules. Tier names and responses are determined by the active rules and project configuration.',
                style: TextStyle(
                  color: Colors.white60,
                  fontSize: 11,
                  height: 1.45,
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );

  Widget _buildTierLessons(int tier, Color color) {
    final lessons = _threatLessonsByTier[tier]!;
    return ListView(
      key: ValueKey('tier-$tier'),
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          tier == 1
              ? 'Lower-severity activity to notice and monitor.'
              : tier == 2
              ? 'Suspicious activity that deserves careful attention.'
              : 'Higher-impact activity that may need an immediate response.',
          style: const TextStyle(color: Colors.white60, height: 1.4),
        ),
        const SizedBox(height: 14),
        for (final lesson in lessons)
          Card(
            color: const Color(0xFF222633),
            margin: const EdgeInsets.only(bottom: 9),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: color.withValues(alpha: 0.2)),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 7,
              ),
              leading: CircleAvatar(
                backgroundColor: color.withValues(alpha: 0.13),
                child: Icon(lesson.icon, color: color, size: 21),
              ),
              title: Text(
                lesson.title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  lesson.summary,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ),
              trailing: const Icon(
                Icons.chevron_right_rounded,
                color: Colors.white54,
              ),
              onTap: () => setState(() => _selectedLesson = lesson),
            ),
          ),
        const SizedBox(height: 5),
        Text(
          'Tier assignment is a project learning guide; follow the tier shown by the actual alert.',
          style: TextStyle(
            color: color.withValues(alpha: 0.9),
            fontSize: 11,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildLessonDetail(_ThreatLesson lesson, Color color) => ListView(
    key: ValueKey(lesson.title),
    padding: const EdgeInsets.all(16),
    children: [
      Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.09),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.24)),
        ),
        child: Row(
          children: [
            Icon(lesson.icon, color: color, size: 27),
            const SizedBox(width: 11),
            Expanded(
              child: Text(
                lesson.summary,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  height: 1.4,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 15),
      _ThreatLessonSection(
        title: 'What it is',
        icon: Icons.help_outline_rounded,
        color: color,
        content: lesson.whatItIs,
      ),
      _ThreatLessonSection(
        title: 'How to recognize it',
        icon: Icons.visibility_rounded,
        color: color,
        content: lesson.howToRecognize,
      ),
      _ThreatLessonSection(
        title: 'Why it matters',
        icon: Icons.lightbulb_outline_rounded,
        color: color,
        content: lesson.whyItMatters,
      ),
      _ThreatLessonSection(
        title: 'Safer response',
        icon: Icons.shield_outlined,
        color: color,
        content: lesson.safeResponse,
      ),
      _ThreatLessonSection(
        title: 'In this platform',
        icon: Icons.radar_rounded,
        color: color,
        content: lesson.platformNote,
      ),
    ],
  );
}

class _TierLearningCard extends StatelessWidget {
  const _TierLearningCard({
    required this.tier,
    required this.lessons,
    required this.onTap,
  });

  final int tier;
  final List<_ThreatLesson> lessons;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.tierColors[tier - 1];
    return Card(
      color: const Color(0xFF222633),
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withValues(alpha: 0.3)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(Icons.layers_rounded, color: color),
        ),
        title: Text(
          'Tier $tier',
          style: TextStyle(color: color, fontWeight: FontWeight.w800),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            '${lessons.length} lessons · ${lessons.map((lesson) => lesson.title).join(', ')}',
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 11,
              height: 1.35,
            ),
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Colors.white54,
        ),
      ),
    );
  }
}

class _ThreatLessonSection extends StatelessWidget {
  const _ThreatLessonSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.content,
  });

  final String title;
  final IconData icon;
  final Color color;
  final String content;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFF222633),
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.white.withValues(alpha: 0.055)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: color, size: 17),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          content,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
            height: 1.5,
          ),
        ),
      ],
    ),
  );
}

class _LearnSectionTitle extends StatelessWidget {
  const _LearnSectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => Text(
    title,
    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
  );
}

class _LearnLesson extends StatelessWidget {
  const _LearnLesson({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
    required this.content,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF1E1E24),
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
          childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
          leading: CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.14),
            child: Icon(icon, color: color, size: 21),
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              subtitle,
              style: const TextStyle(color: Colors.white54, fontSize: 11),
            ),
          ),
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                content,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PracticeClue extends StatelessWidget {
  const _PracticeClue({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.check_circle_outline,
          color: Color(0xFF78D9C0),
          size: 17,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ),
      ],
    ),
  );
}

class _LearningTag extends StatelessWidget {
  const _LearningTag({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.1),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: color.withValues(alpha: 0.35)),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    ),
  );
}

class TestingPage extends StatefulWidget {
  const TestingPage({super.key});

  @override
  State<TestingPage> createState() => _TestingPageState();
}

class _TestingPageState extends State<TestingPage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Simple Page'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Icon Card Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.blueAccent.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.flutter_dash,
                size: 72,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 24),

            // Welcome Text
            const Text(
              'Welcome to Flutter!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            const Text(
              'You have pushed the button this many times:',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 12),

            // Counter Display
            Text(
              '$_counter',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _incrementCounter,
        icon: const Icon(Icons.add),
        label: const Text('Increment'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
    );
  }
}
