import 'package:fyp_testing/generated/l10n.dart';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_modern_animated_loader/flutter_animated_loader.dart';

import '../System/daily_task_progress.dart';
import '../System/experience_progress.dart';
import '../System/knowledge_progress.dart';
import '../System/swipe_game_progress.dart';
import '../System/app_colors.dart';
import '../System/app_tooltip.dart';

class SwipeSafetyGame extends StatefulWidget {
  const SwipeSafetyGame({super.key});

  @override
  State<SwipeSafetyGame> createState() => _SwipeSafetyGameState();
}

class SwipeScenarioSchedule {
  static const scenariosPerDay = 5;

  static List<int> indicesForDate(
    DateTime date,
    int scenarioCount, {
    List<String>? categories,
  }) {
    if (scenarioCount < scenariosPerDay ||
        scenarioCount % scenariosPerDay != 0) {
      throw ArgumentError.value(
        scenarioCount,
        'scenarioCount',
        'Must be a multiple of $scenariosPerDay.',
      );
    }

    final dayIndex = DateTime.utc(
      date.year,
      date.month,
      date.day,
    ).difference(DateTime.utc(1970)).inDays;
    final daysPerCycle = scenarioCount ~/ scenariosPerDay;
    final cycleIndex = dayIndex ~/ daysPerCycle;
    final dayInCycle = dayIndex % daysPerCycle;

    if (categories != null) {
      if (categories.length != scenarioCount) {
        throw ArgumentError.value(
          categories,
          'categories',
          'Must provide one category for every scenario.',
        );
      }

      final groups = <String, List<int>>{};
      for (var index = 0; index < categories.length; index++) {
        groups.putIfAbsent(categories[index], () => []).add(index);
      }

      final expectedPerCategory = scenarioCount ~/ 3;
      if (groups.length != 3 ||
          scenarioCount % 3 != 0 ||
          groups.values.any(
            (indices) => indices.length != expectedPerCategory,
          )) {
        throw ArgumentError.value(
          categories,
          'categories',
          'Expected 3 categories with $expectedPerCategory scenarios each.',
        );
      }

      final random = math.Random(cycleIndex);
      final dailyIndices = List.generate(daysPerCycle, (_) => <int>[]);
      var slotOffset = 0;

      for (final indices in groups.values) {
        final shuffledIndices = List<int>.of(indices)..shuffle(random);
        for (final idx in shuffledIndices) {
          dailyIndices[slotOffset % daysPerCycle].add(idx);
          slotOffset++;
        }
      }

      return dailyIndices[dayInCycle]..shuffle(random);
    }

    final indices = List<int>.generate(scenarioCount, (index) => index)
      ..shuffle(math.Random(cycleIndex));
    return indices
        .skip(dayInCycle * scenariosPerDay)
        .take(scenariosPerDay)
        .toList(growable: false);
  }
}

class _SwipeSafetyGameState extends State<SwipeSafetyGame> {
  static const _allScenarios = <_SwipeScenario>[
    _SwipeScenario(
      icon: Icons.redeem_rounded,
      type: _ScenarioType.message,
      sender: 'Unknown number',
      message:
          'You won a RM500 gift card! Claim your prize in 10 minutes: [link]',
      isSuspicious: true,
      explanation:
          'Unexpected prizes and a countdown are pressure tactics. Do not open the link.',
    ),
    _SwipeScenario(
      icon: Icons.account_balance_rounded,
      type: _ScenarioType.message,
      sender: 'Bank Support',
      message:
          'Your bank account is locked. Send your PIN here to restore access immediately.',
      isSuspicious: true,
      explanation:
          'A bank should never ask for your PIN in a message. Contact the bank using its official app or number.',
    ),
    _SwipeScenario(
      icon: Icons.vpn_key_rounded,
      type: _ScenarioType.message,
      sender: 'Alex',
      message:
          'Hey, I lost my phone. Can you send me the six-digit sign-in code you just got?',
      isSuspicious: true,
      explanation:
          'Never share a sign-in code, even with someone claiming to be a friend. Verify with them another way.',
    ),
    _SwipeScenario(
      icon: Icons.school_rounded,
      type: _ScenarioType.message,
      sender: 'School Robotics Club',
      message:
          'Reminder: robotics club meets in Room 12 at 3:30 today. Ask Ms. Lee if you need directions.',
      isSuspicious: false,
      explanation:
          'This routine reminder gives clear details and does not ask you to click, pay, or share private information.',
    ),
    _SwipeScenario(
      icon: Icons.home_rounded,
      type: _ScenarioType.message,
      sender: 'Mum',
      message:
          'I\'m picking you up at the usual gate after practice. Call me if plans change.',
      isSuspicious: false,
      explanation:
          'This is an expected message from a known contact with no suspicious request or link.',
    ),
    _SwipeScenario(
      icon: Icons.local_shipping_rounded,
      type: _ScenarioType.message,
      sender: '+60 11-5892 4410',
      message:
          'Parcel delivery failed due to RM1.50 address fee. Pay here before 6 PM or item returns: [link]',
      isSuspicious: true,
      explanation:
          'Small delivery fees from random numbers are classic card scams. Check your parcel tracking inside the official courier app instead.',
    ),
    _SwipeScenario(
      icon: Icons.work_outline_rounded,
      type: _ScenarioType.message,
      sender: 'PartTime Jobs MY',
      message:
          'Easy remote task paying RM250 a day! Reply YES and deposit RM50 to unlock VIP tasks.',
      isSuspicious: true,
      explanation:
          'Real jobs do not ask you to pay a deposit to unlock tasks. Treat upfront payment requests as a scam.',
    ),
    _SwipeScenario(
      icon: Icons.event_available_rounded,
      type: _ScenarioType.message,
      sender: 'Campus Library',
      message:
          'Your borrowed book is due on Friday. You can renew it online through the student portal.',
      isSuspicious: false,
      explanation:
          'This is a normal reminder with no urgent threat, payment request, or suspicious link.',
    ),
    _SwipeScenario(
      icon: Icons.people_rounded,
      type: _ScenarioType.message,
      sender: 'Daniel',
      message:
          'Bro are you still joining futsal at 8 tonight? I can grab a drink for you on the way.',
      isSuspicious: false,
      explanation:
          'This is a casual message from a friend about normal plans and does not ask for money, codes, or links.',
    ),
    _SwipeScenario(
      icon: Icons.card_giftcard_rounded,
      type: _ScenarioType.message,
      sender: 'Wallet Rewards',
      message:
          'Congrats! You are selected for a free gaming console. Log in with your account here: [link]',
      isSuspicious: true,
      explanation:
          'Fake giveaway links often copy login pages to steal account credentials. Always check official accounts directly.',
    ),
    _SwipeScenario(
      icon: Icons.lock_rounded,
      type: _ScenarioType.email,
      sender: 'security-alert@bank-verify-my.com',
      message:
          'Dear Customer,\n\nYour online banking access will be suspended today due to unusual login activity. Open the attached HTML form and enter your password to keep your account active.\n\nRegards,\nAccount Security Team',
      isSuspicious: true,
      explanation:
          'Fake sender domains, threats of immediate closure, and HTML login attachments are classic phishing signs. Check your account in the official bank app instead.',
    ),
    _SwipeScenario(
      icon: Icons.sports_esports_rounded,
      type: _ScenarioType.email,
      sender: 'rewards@valor-freecredits.net',
      message:
          'Hey Gamer,\n\nCongrats! You were randomly picked for 5,000 free game credits. Reply to this email with your username and password within 2 hours so we can top up your account.\n\nCheers,\nPlayer Rewards Team',
      isSuspicious: true,
      explanation:
          'Real game companies will never ask for your password over email to send rewards. Do not reply or share login details.',
    ),
    _SwipeScenario(
      icon: Icons.menu_book_rounded,
      type: _ScenarioType.email,
      sender: 'library@campus.edu.my',
      message:
          'Hi,\n\nJust a quick reminder that your borrowed book is due next Wednesday. You can renew it at the main library counter before the due date.\n\nBest regards,\nCampus Library Desk',
      isSuspicious: false,
      explanation:
          'This normal reminder comes from an official school address and suggests an in-person action without asking for links or passwords.',
    ),
    _SwipeScenario(
      icon: Icons.science_rounded,
      type: _ScenarioType.email,
      sender: 'mslee@school.edu.my',
      message:
          'Hi everyone,\n\nThe science exhibition starts this Friday at 9:00 AM in the main hall. Please bring your printed poster by 8:30 AM to set up your booth.\n\nSee you there,\nMs. Lee',
      isSuspicious: false,
      explanation:
          'This expected notice from a known teacher gives clear event details and does not pressure you to click links or share private info.',
    ),
    _SwipeScenario(
      icon: Icons.cloud_rounded,
      type: _ScenarioType.email,
      sender: 'no-reply@cloud-drive-alert.org',
      message:
          'Warning,\n\nYour cloud storage is 100% full. Log in using the attached verification link within 1 hour or all your synced photos and files will be permanently deleted.\n\nThanks,\nCloud Storage Support',
      isSuspicious: true,
      explanation:
          'A short one-hour countdown and threat of losing your photos are meant to make you panic. Check your real storage status directly inside the official app.',
    ),
    _SwipeScenario(
      icon: Icons.school_rounded,
      type: _ScenarioType.email,
      sender: 'grants@student-aid-award.com',
      message:
          'Hello Student,\n\nYou qualify for a RM1,500 youth education grant! To claim your funds, reply with a clear photo of your IC and your bank card number today.\n\nSincerely,\nStudent Grant Committee',
      isSuspicious: true,
      explanation:
          'Real scholarships never ask you to email photos of your IC or bank card details. This is an identity theft scam.',
    ),
    _SwipeScenario(
      icon: Icons.subscriptions_rounded,
      type: _ScenarioType.email,
      sender: 'billing@streamflix-renew.co',
      message:
          'Hi,\n\nYour monthly streaming payment failed and your plan is on hold. Update your credit card details here to avoid a late penalty fee: [link]\n\nSupport Team,\nStreamFlix Billing',
      isSuspicious: true,
      explanation:
          'Notice the look-alike domain name and fake penalty threat. Always check subscription billing directly inside the official app or website.',
    ),
    _SwipeScenario(
      icon: Icons.folder_shared_rounded,
      type: _ScenarioType.email,
      sender: 'thomas.tan@student.edu.my',
      message:
          'Hey,\n\nI finished my part of the presentation slides for tomorrow. Let me know if the font size looks okay when you review it later.\n\nYour friend,\nThomas',
      isSuspicious: false,
      explanation:
          'This is a normal message from a classmate about ongoing group work with no suspicious attachments, urgency, or login requests.',
    ),
    _SwipeScenario(
      icon: Icons.confirmation_number_rounded,
      type: _ScenarioType.email,
      sender: 'events@youth-techfest.my',
      message:
          'Hi there,\n\nThanks for registering for Saturday\'s Youth Tech Workshop. Show your student ID at the registration desk when you arrive at 10:00 AM.\n\nWarm regards,\nYouth TechFest Organizers',
      isSuspicious: false,
      explanation:
          'This confirmation matches an expected event registration and asks for nothing sensitive online.',
    ),
    _SwipeScenario(
      icon: Icons.admin_panel_settings_rounded,
      type: _ScenarioType.email,
      sender: 'it-helpdesk@university-portal-login.net',
      message:
          'Urgent Notice,\n\nAll students must download and run the attached Password_Reset_Tool.exe file before midnight to keep campus Wi-Fi access.\n\nIT Department,\nCampus Helpdesk',
      isSuspicious: true,
      explanation:
          'Real IT teams never ask students to run .exe files sent over email to reset passwords. Executable attachments often carry malware.',
    ),
    _SwipeScenario(
      icon: Icons.security_rounded,
      type: _ScenarioType.browser,
      sender: 'security-check.example',
      message: 'Your device is infected! Tap to scan and remove viruses now.',
      isSuspicious: true,
      explanation:
          'A web ad cannot reliably diagnose your device this way. Close it and use security tools you already trust.',
    ),
    _SwipeScenario(
      icon: Icons.download_rounded,
      type: _ScenarioType.browser,
      sender: 'free-gems.example',
      message: 'Get unlimited game gems! Install this file to unlock them.',
      isSuspicious: true,
      explanation:
          'A free-currency offer asking you to install an unknown file may expose your device or account. Use the official store.',
    ),
    _SwipeScenario(
      icon: Icons.card_giftcard_rounded,
      type: _ScenarioType.browser,
      sender: 'prize-draw.example',
      message:
          'You are today\'s lucky visitor. Enter your home address to claim a new tablet.',
      isSuspicious: true,
      explanation:
          'Unrequested prizes that collect personal details are suspicious. Do not enter your address.',
    ),
    _SwipeScenario(
      icon: Icons.code_rounded,
      type: _ScenarioType.browser,
      sender: 'learn.school.example',
      message:
          'Sponsored: Free coding workshop for students. See the schedule on your school\'s learning portal.',
      isSuspicious: false,
      explanation:
          'The promotion points to a known school portal and does not request private information or rush you.',
    ),
    _SwipeScenario(
      icon: Icons.shopping_bag_rounded,
      type: _ScenarioType.browser,
      sender: 'store.example',
      message:
          'Sponsored: Save 20% on notebooks in the official school supplies store. Offer ends Sunday.',
      isSuspicious: false,
      explanation:
          'This is a normal sale notice from a recognizable store. If unsure, open the store\'s official site yourself.',
    ),
    _SwipeScenario(
      icon: Icons.system_update_rounded,
      type: _ScenarioType.browser,
      sender: 'browser-patch-now.example',
      message:
          'Critical Browser Update Required! Download Update_Patch.exe now or your browser will stop working.',
      isSuspicious: true,
      explanation:
          'Real browsers update through their built-in settings menu, never through random website pop-ups asking you to run an .exe file.',
    ),
    _SwipeScenario(
      icon: Icons.notifications_active_rounded,
      type: _ScenarioType.browser,
      sender: 'video-stream-hd.example',
      message:
          'Press Allow on the browser notification box above to prove you are not a robot and unlock the video.',
      isSuspicious: true,
      explanation:
          'Human verification checks never ask you to enable browser notifications. Clicking Allow lets shady sites spam fake virus alerts to your screen.',
    ),
    _SwipeScenario(
      icon: Icons.extension_rounded,
      type: _ScenarioType.browser,
      sender: 'fast-vpn-free.example',
      message:
          'Add our free extension to unblock all movies and read and change all your data on every website you visit.',
      isSuspicious: true,
      explanation:
          'Shady browser extensions asking to read all website data can spy on your passwords and session cookies.',
    ),
    _SwipeScenario(
      icon: Icons.cookie_rounded,
      type: _ScenarioType.browser,
      sender: 'news.campus.example',
      message:
          'We use essential cookies to keep this site running smoothly. Manage your cookie preferences or accept below.',
      isSuspicious: false,
      explanation:
          'This is a standard cookie notice on a normal site and does not ask you to download files or enter passwords.',
    ),
    _SwipeScenario(
      icon: Icons.dark_mode_rounded,
      type: _ScenarioType.browser,
      sender: 'docs.workspace.example',
      message:
          'New Feature: Dark theme is now available in your display settings. Try it anytime from the top menu.',
      isSuspicious: false,
      explanation:
          'This is a normal in-app feature tip pointing to your own menu settings without external downloads or urgent threats.',
    ),
  ];

  final List<_SwipeScenario> _scenarios = SwipeScenarioSchedule.indicesForDate(
    DateTime.now(),
    _allScenarios.length,
    categories: _allScenarios.map((scenario) => scenario.type.name).toList(),
  ).map((index) => _allScenarios[index]).toList(growable: false);

  int _currentIndex = 0;
  final List<bool> _answers = [];
  double _dragOffset = 0;
  bool _isSubmitting = false;
  bool _answerRevealed = false;
  bool _isAnswerCorrect = false;
  bool _isSavingAnswer = false;
  bool _answerSaved = false;
  bool _experienceSaved = false;
  bool? _selectedSuspicious;
  Object? _saveError;
  late String _roundId;

  static final _safeColor = AppColors.tierColors[0];
  static final _suspiciousColor = AppColors.tierColors[2];
  static final _highlightColor = AppColors.tierColors[1];

  @override
  void initState() {
    super.initState();
    _roundId = _newRoundId();
  }

  String _newRoundId() =>
      '${DateTime.now().microsecondsSinceEpoch}_${math.Random().nextInt(1 << 32)}';

  ExperienceAnswerResult get _experienceResult => _isAnswerCorrect
      ? ExperienceAnswerResult.correct
      : ExperienceAnswerResult.incorrect;

  Color get _decisionColor {
    if (_answerRevealed) {
      return _selectedSuspicious! ? _suspiciousColor : _safeColor;
    }
    if (_isSubmitting && _selectedSuspicious != null) {
      return _selectedSuspicious! ? _suspiciousColor : _safeColor;
    }
    if (_dragOffset != 0) {
      return _dragOffset < 0 ? _safeColor : _suspiciousColor;
    }
    return _highlightColor;
  }

  Future<void> _submit(bool suspicious) async {
    if (_isSubmitting ||
        _answerRevealed ||
        _currentIndex >= _scenarios.length) {
      return;
    }
    final scenario = _scenarios[_currentIndex];
    final isCorrect = suspicious == scenario.isSuspicious;
    setState(() {
      _isSubmitting = true;
      _selectedSuspicious = suspicious;
      _isAnswerCorrect = isCorrect;
      _dragOffset = 0;
    });

    await Future<void>.delayed(const Duration(milliseconds: 260));
    if (!mounted) return;

    setState(() => _isSavingAnswer = true);
    try {
      await _saveAnswerProgress();
    } catch (error) {
      if (!mounted) return;
      setState(() => _saveError = error);
    } finally {
      if (mounted) {
        setState(() {
          _answerRevealed = true;
          _isSubmitting = false;
          _isSavingAnswer = false;
        });
      }
    }
  }

  Future<void> _saveAnswerProgress() async {
    if (!_answerSaved) {
      await SwipeGameProgress.recordAnswer(correct: _isAnswerCorrect);
      if (!mounted) return;
      setState(() => _answerSaved = true);
    }
    if (!_experienceSaved) {
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.swipeGame,
        answerId: 'swipe:$_roundId:$_currentIndex',
        result: _experienceResult,
      );
      await ExperienceProgress.recordAnswer(
        answerId: 'swipe:$_roundId:$_currentIndex',
        result: _experienceResult,
      );
      if (!mounted) return;
      setState(() => _experienceSaved = true);
    }
    if (mounted) setState(() => _saveError = null);
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (_isSubmitting || _answerRevealed) return;
    setState(() => _dragOffset += details.delta.dx);
  }

  void _handleDragEnd(DragEndDetails details) {
    if (_isSubmitting || _answerRevealed) return;
    final velocity = details.velocity.pixelsPerSecond.dx;
    if (_dragOffset.abs() > 70 || velocity.abs() > 650) {
      final direction = _dragOffset.abs() > 70 ? _dragOffset : velocity;
      _submit(direction > 0);
    } else {
      setState(() => _dragOffset = 0);
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _answers.clear();
      _dragOffset = 0;
      _isSubmitting = false;
      _answerRevealed = false;
      _selectedSuspicious = null;
      _answerSaved = false;
      _experienceSaved = false;
      _saveError = null;
      _roundId = _newRoundId();
    });
  }

  Future<void> _retrySave() async {
    if (_isSavingAnswer ||
        (_answerSaved && _experienceSaved) ||
        _selectedSuspicious == null) {
      return;
    }
    setState(() {
      _isSavingAnswer = true;
      _saveError = null;
    });
    try {
      await _saveAnswerProgress();
    } catch (error) {
      if (!mounted) return;
      setState(() => _saveError = error);
    } finally {
      if (mounted) setState(() => _isSavingAnswer = false);
    }
  }

  Future<void> _advance() async {
    if (_isSavingAnswer ||
        !_answerRevealed ||
        !_answerSaved ||
        !_experienceSaved) {
      return;
    }
    final completedRound = _currentIndex + 1 == _scenarios.length;
    setState(() {
      _answers.add(_isAnswerCorrect);
      _currentIndex++;
      _dragOffset = 0;
      _answerRevealed = false;
      _selectedSuspicious = null;
      _answerSaved = false;
      _experienceSaved = false;
      _saveError = null;
    });
    if (completedRound) {
      try {
        await DailyTaskProgress.completeSwipeGame();
      } catch (error) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Your game is complete, but daily task progress could not be saved: $error',
            ),
            backgroundColor: AppColors.colorFF303038,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final isComplete = _currentIndex >= _scenarios.length;

    // Checking Answer
    return SizedBox(
      height: screenSize.height * 0.96,
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.colorFF1F1E31,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 42,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.white30,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildHeader(),
                  const SizedBox(height: 12),
                  if (isComplete)
                    SizedBox(
                      height: screenSize.height * 0.7,
                      child: Center(child: _buildCompletion()),
                    )
                  else ...[
                    _buildProgress(),
                    const SizedBox(height: 12),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final cardHeight = math
                            .min(screenSize.height * 0.62, 560.0)
                            .toDouble();
                        final cardWidth = math
                            .min(constraints.maxWidth, cardHeight * 0.78)
                            .toDouble();
                        return Center(
                          child: SizedBox(
                            width: cardWidth,
                            height: cardHeight,
                            child: _buildSwipeableCard(
                              _scenarios[_currentIndex],
                              constraints.maxWidth,
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      child: Center(
                        child: _answerRevealed
                            ? _buildAnswerFeedback()
                            : _isSubmitting
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FlutterAnimatedLoader.staggerWave(
                                    color: AppColors.tierColors[1],
                                    size: 32,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    S.of(context).checkingYourAnswer,
                                    style: TextStyle(
                                      color: AppColors.colorFF9B9B9E.withValues(
                                        alpha: 0.8,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : _buildActions(),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.tierColors[1].withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            Icons.swipe_rounded,
            color: AppColors.tierColors[1],
            size: 23,
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).swipeCardGame2,
                style: TextStyle(
                  color: AppColors.tierColors[1],
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 3),
              Text(
                S.of(context).whatWouldYouDo,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: S.of(context).close,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.close_rounded, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildProgress() {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: _currentIndex / _scenarios.length,
              minHeight: 10,
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation(AppColors.tierColors[1]),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '${_currentIndex + 1} / ${_scenarios.length}',
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _buildSwipeableCard(_SwipeScenario scenario, double availableWidth) {
    final dragProgress = (_dragOffset.abs() / 150).clamp(0.0, 1.0).toDouble();
    final highlightColor = _answerRevealed || _isSubmitting
        ? _decisionColor
        : Color.lerp(_highlightColor, _decisionColor, dragProgress)!;
    final highlightSurface = _answerRevealed
        ? _selectedSuspicious!
              ? AppColors.swipeSuspiciousSurfaceColor
              : AppColors.swipeSafeSurfaceColor
        : _isSubmitting
        ? _selectedSuspicious == true
              ? AppColors.swipeSuspiciousSurfaceColor
              : AppColors.swipeSafeSurfaceColor
        : Color.lerp(
            AppColors.swipeNeutralSurfaceColor,
            _dragOffset < 0
                ? AppColors.swipeSafeSurfaceColor
                : AppColors.swipeSuspiciousSurfaceColor,
            dragProgress,
          )!;
    final translation = _dragOffset
        .clamp(-availableWidth, availableWidth)
        .toDouble();

    return GestureDetector(
      onHorizontalDragUpdate: _handleDragUpdate,
      onHorizontalDragEnd: _handleDragEnd,
      child: AnimatedContainer(
        duration: _isSubmitting
            ? const Duration(milliseconds: 250)
            : Duration.zero,
        curve: Curves.easeOutCubic,
        transform: Matrix4.identity()
          ..translate(translation.toDouble())
          ..rotateZ(_dragOffset.clamp(-100, 100).toDouble() * 0.0008),
        transformAlignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.colorFF5A5AAD.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(46),
          border: Border.all(
            color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.28),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 16.0,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.colorFF3B3B63.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
                      width: 1,
                    ),
                  ),
                  child: _buildPhoneContent(
                    scenario,
                    highlightColor,
                    highlightSurface,
                  ),
                ),
              ),
            ),
            if (dragProgress > 0)
              Positioned.fill(
                child: Align(
                  alignment: Alignment(_dragOffset > 0 ? -0.5 : 0.5, 0.5),
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: dragProgress,
                      child: Transform.rotate(
                        angle: _dragOffset > 0 ? 0.0 : -0.0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.colorFF1F1E31.withValues(
                              alpha: 0.94,
                            ),
                            border: Border.all(
                              color: _decisionColor,
                              width: 1.8,
                            ),
                            borderRadius: BorderRadius.circular(15),
                            /*boxShadow: [
                              BoxShadow(
                                color: _decisionColor.withValues(alpha: 0.28),
                                blurRadius: 12,
                                spreadRadius: 1,
                              ),
                            ],*/
                          ),
                          child: Text(
                            _dragOffset < 0 ? 'SAFE' : 'SUSPICIOUS',
                            style: TextStyle(
                              color: _decisionColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                              /*shadows: [
                                Shadow(
                                  color: _decisionColor.withValues(alpha: 0.7),
                                  blurRadius: 8,
                                ),
                              ],*/
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhoneContent(
    _SwipeScenario scenario,
    Color highlightColor,
    Color highlightSurface,
  ) {
    return Column(
      children: [
        if (scenario.type == _ScenarioType.message)
          _buildMessageHeader(scenario, highlightColor, highlightSurface)
        else if (scenario.type == _ScenarioType.email)
          _buildEmailHeader(scenario, highlightColor, highlightSurface)
        else
          _buildBrowserHeader(scenario, highlightColor),
        Expanded(
          child: switch (scenario.type) {
            _ScenarioType.message => _buildMessageBody(
              scenario,
              highlightColor,
              highlightSurface,
            ),
            _ScenarioType.email => _buildEmailBody(scenario, highlightColor),
            _ScenarioType.browser => _buildBrowserBody(
              scenario,
              highlightColor,
              highlightSurface,
            ),
          },
        ),
        if (scenario.type == _ScenarioType.message) _buildMessageComposer(),
        if (scenario.type == _ScenarioType.email) _buildEmailActions(),
      ],
    );
  }

  Widget _buildMessageHeader(
    _SwipeScenario scenario,
    Color highlightColor,
    Color highlightSurface,
  ) {
    return Container(
      height: 62,
      padding: const EdgeInsets.symmetric(horizontal: 18),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: highlightSurface,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(scenario.icon, color: highlightColor, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              scenario.sender,
              style: TextStyle(
                color: highlightColor,
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Icon(
            Icons.more_horiz_rounded,
            color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
          ),
        ],
      ),
    );
  }

  Widget _buildEmailHeader(
    _SwipeScenario scenario,
    Color highlightColor,
    Color highlightSurface,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 15, 16, 13),
      child: Column(
        children: [
          _emailAddressRow(
            'From: ${scenario.sender}',
            highlightColor,
            highlightSurface,
            leadingIcon: scenario.icon,
            highlighted: true,
          ),
          const SizedBox(height: 9),
          _emailAddressRow('To: You', highlightColor, highlightSurface),
        ],
      ),
    );
  }

  Widget _emailAddressRow(
    String text,
    Color highlightColor,
    Color highlightSurface, {
    IconData? leadingIcon,
    bool highlighted = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: highlighted
            ? highlightSurface
            : AppColors.colorFF5A5AAD.withValues(alpha: 0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: highlighted
              ? highlightColor
              : AppColors.colorFF5A5AAD.withValues(alpha: 1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: highlighted ? highlightColor : AppColors.colorFF5A5AAD,
                fontSize: 13,
              ),
            ),
          ),
          if (leadingIcon != null) ...[
            Icon(
              leadingIcon,
              color: highlighted ? highlightColor : AppColors.colorFF5A5AAD,
              size: 16,
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBrowserHeader(_SwipeScenario scenario, Color highlightColor) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.colorFF5A5AAD.withValues(alpha: 0),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.lock_outline, color: highlightColor, size: 15),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    scenario.sender,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: highlightColor, fontSize: 13),
                  ),
                ),
                const Icon(
                  Icons.refresh_rounded,
                  color: AppColors.colorFF5A5AAD,
                  size: 17,
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          Container(height: 1, color: AppColors.colorFF5A5AAD),
        ],
      ),
    );
  }

  Widget _buildMessageBody(
    _SwipeScenario scenario,
    Color highlightColor,
    Color highlightSurface,
  ) {
    return LayoutBuilder(
      builder: (context, constraints) => Padding(
        padding: const EdgeInsets.all(18),
        child: Align(
          alignment: Alignment.topLeft,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: constraints.maxWidth * 0.78),
            child: Container(
              padding: const EdgeInsets.fromLTRB(15, 13, 15, 16),
              decoration: BoxDecoration(
                color: highlightSurface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: highlightColor, width: 1.5),
              ),
              child: Text.rich(
                textAlign: TextAlign.justify,
                TextSpan(
                  style: TextStyle(
                    color: highlightColor,
                    fontSize: 15,
                    height: 1.35,
                  ),
                  children: _highlightMessage(scenario.message, highlightColor),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmailBody(_SwipeScenario scenario, Color highlightColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 14),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.colorFF3B3B63.withValues(alpha: 1)),
        ),
      ),
      child: SingleChildScrollView(
        child: Text.rich(
          textAlign: TextAlign.justify,
          TextSpan(
            style: TextStyle(
              color: highlightColor,
              fontSize: 15.5,
              height: 1.35,
            ),
            children: _highlightMessage(scenario.message, highlightColor),
          ),
        ),
      ),
    );
  }

  List<TextSpan> _highlightMessage(String message, Color highlightColor) {
    return [TextSpan(text: message)];
  }

  Widget _buildBrowserBody(
    _SwipeScenario scenario,
    Color highlightColor,
    Color highlightSurface,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 3, 17, 18),
      child: Column(
        children: [
          SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 12),
            decoration: BoxDecoration(
              color: highlightSurface,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: highlightColor, width: 1.5),
            ),
            child: Column(
              children: [
                Icon(scenario.icon, color: highlightColor, size: 52),
                const SizedBox(height: 13),
                Text(
                  scenario.message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: highlightColor,
                    fontSize: 15,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 25),
          for (final width in [1.0, 1.0, 1.0, 0.56])
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: width,
                  child: Container(
                    height: 1,
                    color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 10),
          for (final width in [1.0, 0.84, 1.0, 0.58])
            Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: width,
                  child: Container(
                    height: 1,
                    color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildMessageComposer() {
    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: AppColors.colorFF5A5AAD.withValues(alpha: 1)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                border: Border.all(
                  color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                S.of(context).typeMessage,
                style: TextStyle(
                  color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            Icons.add_circle_outline,
            color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
            size: 23,
          ),
          const SizedBox(width: 7),
          Icon(
            Icons.mic_none_rounded,
            color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
            size: 23,
          ),
        ],
      ),
    );
  }

  Widget _buildEmailActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: Row(
        children: [
          _emailAction('Reply', Icons.chat_rounded),
          const SizedBox(width: 10),
          _emailAction('Forward', Icons.forward_to_inbox_rounded),
        ],
      ),
    );
  }

  Widget _emailAction(String label, [IconData? icon]) {
    return Expanded(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(
            color: AppColors.colorFF5A5AAD.withValues(alpha: 1),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: AppColors.colorFF5A5AAD, size: 16),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: const TextStyle(
                color: AppColors.colorFF5A5AAD,
                fontSize: 13,
              ),
            ),
            SizedBox(width: 5),
          ],
        ),
      ),
    );
  }

  /*Widget _buildDirectionHint() {
    const double labelWidth = 70.0;
    return Row(
      children: [
        const SizedBox(
          width: labelWidth,
          child: Text(
            S.of(context).safe2,
            textAlign: TextAlign.end,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(width: 8),
        const Icon(Icons.arrow_back_rounded, color: Colors.white54, size: 16),
        const Expanded(
          child: Divider(color: Colors.white24, indent: 8, endIndent: 8),
        ),
        const Icon(
          Icons.arrow_forward_rounded,
          color: Colors.white54,
          size: 16,
        ),
        const SizedBox(width: 8),
        const SizedBox(
          width: labelWidth,
          child: Text(
            S.of(context).suspicious2,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }*/

  Widget _buildActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _decisionButton(
          label: 'Safe',
          icon: Icons.check_rounded,
          color: AppColors.tierColors[0],
          onPressed: () => _submit(false),
        ),
        const SizedBox(width: 28),
        _decisionButton(
          label: 'Suspicious',
          icon: Icons.phishing_rounded,
          color: AppColors.tierColors[2],
          onPressed: () => _submit(true),
        ),
      ],
    );
  }

  Widget _buildAnswerFeedback() {
    final scenario = _scenarios[_currentIndex];
    final answerColor = _isAnswerCorrect ? _safeColor : _suspiciousColor;
    final scenarioColor = scenario.isSuspicious ? _suspiciousColor : _safeColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: answerColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: answerColor.withValues(alpha: 0.55)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    _isAnswerCorrect
                        ? Icons.check_circle_rounded
                        : Icons.cancel_rounded,
                    color: answerColor,
                    size: 19,
                  ),
                  const SizedBox(width: 7),
                  Text(
                    _isAnswerCorrect ? 'Correct!' : 'Not quite',
                    style: TextStyle(
                      color: answerColor,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  if (_experienceSaved)
                    AppTooltip(
                      message:
                          '${ExperienceProgress.pointsFor(_experienceResult)} XP earned',
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.colorFFFFC857.withValues(
                            alpha: 0.14,
                          ),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: AppColors.colorFFFFC857.withValues(
                              alpha: 0.48,
                            ),
                          ),
                        ),
                        child: Text(
                          '+${ExperienceProgress.pointsFor(_experienceResult)} XP',
                          style: const TextStyle(
                            color: AppColors.colorFFFFC857,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 15),
              Text(
                'This scenario is ${scenario.isSuspicious ? 'suspicious' : 'safe'}.',
                style: TextStyle(
                  color: scenarioColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                scenario.explanation,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.justify,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  height: 1.25,
                ),
              ),
              if (_saveError != null) ...[
                const SizedBox(height: 5),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Could not save your answer or XP: $_saveError',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.orangeAccent,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _isSavingAnswer ? null : _retrySave,
                      child: Text(_isSavingAnswer ? 'Saving…' : 'Retry'),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 15),
        Container(
          width: double.infinity,
          height: 44,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                answerColor.withValues(alpha: 0.9),
                answerColor.withValues(alpha: 0.5),
              ],
            ),
            border: Border.all(
              color: answerColor.withValues(alpha: 0.5),
              width: 1,
            ),
          ),
          child: ElevatedButton(
            onPressed: _isSavingAnswer || !_answerSaved || !_experienceSaved
                ? null
                : _advance,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              disabledBackgroundColor: Colors.transparent,
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              textStyle: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 16,
              ),
            ),
            child: Text(
              _currentIndex + 1 == _scenarios.length
                  ? 'See results'
                  : 'Next scenario',
            ),
          ),
        ),
      ],
    );
  }

  Widget _decisionButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return AppTooltip(
      message: label,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _isSubmitting ? null : onPressed,
              customBorder: const CircleBorder(),
              child: Ink(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withValues(alpha: 0.34),
                      color.withValues(alpha: 0.12),
                    ],
                  ),
                  border: Border.all(
                    color: color.withValues(alpha: 0.9),
                    width: 2,
                  ),
                  /*boxShadow: [
                    BoxShadow(
                      color: color.withValues(alpha: 0.18),
                      blurRadius: 16,
                      spreadRadius: 1,
                    ),
                  ],*/
                ),
                child: Icon(icon, size: 30, color: color),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletion() {
    final correctCount = _answers.where((answer) => answer).length;
    final incorrectCount = _answers.length - correctCount;
    final accuracy = _scenarios.isEmpty
        ? 0.0
        : correctCount / _scenarios.length;

    return Center(
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.colorFF21483B,
              AppColors.colorFF202033,
              AppColors.colorFF171725,
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: _safeColor.withValues(alpha: 0.48)),
          boxShadow: [
            BoxShadow(
              color: _safeColor.withValues(alpha: 0.12),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Stack(
          children: [
            /*Positioned(
              top: -72,
              right: -56,
              child: IgnorePointer(
                child: Container(
                  width: 170,
                  height: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _safeColor.withValues(alpha: 0.07),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 76,
              left: -82,
              child: IgnorePointer(
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.colorFF8AEFFF.withValues(alpha: 0.045),
                  ),
                ),
              ),
            ),*/
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: _safeColor.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: _safeColor.withValues(alpha: 0.34),
                        ),
                      ),
                      child: Icon(
                        Icons.emoji_events_rounded,
                        color: _safeColor,
                        size: 31,
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).sessionComplete,
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            S.of(context).roundComplete,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.auto_awesome_rounded,
                      color: AppColors.colorFFFFC66D,
                      size: 22,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  "Well done! You completed today's ${_scenarios.length} scenarios. "
                  'Here is how you did:',
                  textAlign: TextAlign.justify,
                  style: const TextStyle(
                    color: Colors.white70,
                    height: 1.45,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    _resultCount(
                      icon: Icons.check_circle_rounded,
                      label: 'Correct',
                      count: correctCount,
                      color: _safeColor,
                    ),
                    const SizedBox(width: 11),
                    _resultCount(
                      icon: Icons.cancel_rounded,
                      label: 'Incorrect',
                      count: incorrectCount,
                      color: _suspiciousColor,
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      S.of(context).accuracy,
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1,
                      ),
                    ),
                    Text(
                      '${(accuracy * 100).round()}%',
                      style: TextStyle(
                        color: _safeColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: accuracy,
                    minHeight: 13,
                    backgroundColor: Colors.white12,
                    valueColor: AlwaysStoppedAnimation<Color>(_safeColor),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.tierColors[0].withValues(alpha: 0.5),
                        AppColors.tierColors[0].withValues(alpha: 0.2),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: AppColors.tierColors[0].withValues(alpha: 0.5),
                    ),
                  ),
                  child: ElevatedButton.icon(
                    onPressed: _restart,
                    icon: const Icon(Icons.replay_rounded, color: Colors.white),
                    label: const Text(
                      "Replay today's set",
                      style: TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      foregroundColor: AppColors
                          .colorFF25220F, // Change to Colors.white if the screen background is dark
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      textStyle: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultCount({
    required IconData icon,
    required String label,
    required int count,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.17),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 19),
                const SizedBox(width: 7),
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    color: color,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$count',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w800,
                height: 1,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              label == 'Correct'
                  ? 'Trustworthy items'
                  : 'Items needing caution',
              style: const TextStyle(color: Colors.white60, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}

enum _ScenarioType { message, email, browser }

class _SwipeScenario {
  const _SwipeScenario({
    required this.icon,
    required this.type,
    required this.sender,
    required this.message,
    required this.isSuspicious,
    required this.explanation,
  });

  final IconData icon;
  final _ScenarioType type;
  final String sender;
  final String message;
  final bool isSuspicious;
  final String explanation;
}
