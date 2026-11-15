import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'swipe_game_progress.dart';
import 'app_colors.dart';

class SwipeSafetyGame extends StatefulWidget {
  const SwipeSafetyGame({super.key});

  @override
  State<SwipeSafetyGame> createState() => _SwipeSafetyGameState();
}

class _SwipeSafetyGameState extends State<SwipeSafetyGame> {
  static const _scenarios = <_SwipeScenario>[
    _SwipeScenario(
      type: _ScenarioType.message,
      sender: 'Unknown number',
      message:
          'You won a RM500 gift card! Claim your prize in 10 minutes: [link]',
      accent: r'$500 gift card',
      isSuspicious: true,
      explanation:
          'Unexpected prizes and a countdown are pressure tactics. Do not open the link.',
    ),
    _SwipeScenario(
      type: _ScenarioType.message,
      sender: 'Bank Support',
      message:
          'Your bank account is locked. Send your PIN here to restore access immediately.',
      accent: 'Send your PIN',
      isSuspicious: true,
      explanation:
          'A bank should never ask for your PIN in a message. Contact the bank using its official app or number.',
    ),
    _SwipeScenario(
      type: _ScenarioType.message,
      sender: 'Alex',
      message:
          'Hey, I lost my phone. Can you send me the six-digit sign-in code you just got?',
      accent: 'send me the six-digit sign-in code',
      isSuspicious: true,
      explanation:
          'Never share a sign-in code, even with someone claiming to be a friend. Verify with them another way.',
    ),
    _SwipeScenario(
      type: _ScenarioType.message,
      sender: 'School Robotics Club',
      message:
          'Reminder: robotics club meets in Room 12 at 3:30 today. Ask Ms. Lee if you need directions.',
      accent: 'Room 12 at 3:30',
      isSuspicious: false,
      explanation:
          'This routine reminder gives clear details and does not ask you to click, pay, or share private information.',
    ),
    _SwipeScenario(
      type: _ScenarioType.message,
      sender: 'Mum',
      message:
          'I’m picking you up at the usual gate after practice. Call me if plans change.',
      accent: 'usual gate after practice',
      isSuspicious: false,
      explanation:
          'This is an expected message from a known contact with no suspicious request or link.',
    ),
    _SwipeScenario(
      type: _ScenarioType.email,
      sender: 'security@bank-alerts.example',
      message:
          'Your account will close today. Open the attached form and enter your password to keep it active.',
      accent: 'enter your password',
      isSuspicious: true,
      explanation:
          'Threats of immediate account closure and requests for passwords are common phishing signs. Check through the official bank app.',
    ),
    _SwipeScenario(
      type: _ScenarioType.email,
      sender: 'rewards@game-prizes.example',
      message:
          'You have been selected for free game credits! Reply with your account password to receive them.',
      accent: 'Reply with your account password',
      isSuspicious: true,
      explanation:
          'A real service will not need your password by email to award a prize. Do not reply or share account details.',
    ),
    _SwipeScenario(
      type: _ScenarioType.email,
      sender: 'library@school.example',
      message:
          'Hello, your library book is due next Wednesday. You can renew it at the school library desk.',
      accent: 'due next Wednesday',
      isSuspicious: false,
      explanation:
          'This ordinary reminder names a clear action that can be completed in person, without asking for sensitive details.',
    ),
    _SwipeScenario(
      type: _ScenarioType.email,
      sender: 'Ms. Lee <lee@school.example>',
      message:
          'The science fair is on Friday in the main hall. Please bring your project poster. See you there!',
      accent: 'science fair is on Friday',
      isSuspicious: false,
      explanation:
          'This expected school notice gives useful event details and does not pressure you to follow a link or reveal information.',
    ),
    _SwipeScenario(
      type: _ScenarioType.email,
      sender: 'support@cloud-storage.example',
      message:
          'Your storage is full. Sign in using the attached page within one hour or your photos will be deleted.',
      accent: 'within one hour',
      isSuspicious: true,
      explanation:
          'A short deadline and threat of losing files can rush you into a fake sign-in page. Check storage in the official app.',
    ),
    _SwipeScenario(
      type: _ScenarioType.browser,
      sender: 'security-check.example',
      message: 'Your device is infected! Tap to scan and remove viruses now.',
      accent: 'device is infected',
      isSuspicious: true,
      explanation:
          'A web ad cannot reliably diagnose your device this way. Close it and use security tools you already trust.',
    ),
    _SwipeScenario(
      type: _ScenarioType.browser,
      sender: 'free-gems.example',
      message: 'Get unlimited game gems! Install this file to unlock them.',
      accent: 'Install this file',
      isSuspicious: true,
      explanation:
          'A free-currency offer asking you to install an unknown file may expose your device or account. Use the official store.',
    ),
    _SwipeScenario(
      type: _ScenarioType.browser,
      sender: 'prize-draw.example',
      message:
          'You are today’s lucky visitor. Enter your home address to claim a new tablet.',
      accent: 'Enter your home address',
      isSuspicious: true,
      explanation:
          'Unrequested prizes that collect personal details are suspicious. Do not enter your address.',
    ),
    _SwipeScenario(
      type: _ScenarioType.browser,
      sender: 'learn.school.example',
      message:
          'Sponsored: Free coding workshop for students. See the schedule on your school’s learning portal.',
      accent: 'your school’s learning portal',
      isSuspicious: false,
      explanation:
          'The promotion points to a known school portal and does not request private information or rush you.',
    ),
    _SwipeScenario(
      type: _ScenarioType.browser,
      sender: 'store.example',
      message:
          'Sponsored: Save 20% on notebooks in the official school supplies store. Offer ends Sunday.',
      accent: 'official school supplies store',
      isSuspicious: false,
      explanation:
          'This is a normal sale notice from a recognizable store. If unsure, open the store’s official site yourself.',
    ),
  ];

  int _currentIndex = 0;
  final List<bool> _answers = [];
  double _dragOffset = 0;
  bool _isSubmitting = false;
  bool _answerRevealed = false;
  bool _isAnswerCorrect = false;
  bool _isSavingAnswer = false;
  bool _answerSaved = false;
  bool? _selectedSuspicious;
  Object? _saveError;

  static final _safeColor = AppColors.tierColors[0];
  static final _suspiciousColor = AppColors.tierColors[2];
  static final _highlightColor = AppColors.tierColors[1];

  Color get _decisionColor {
    if (_answerRevealed) {
      return _isAnswerCorrect ? _safeColor : _suspiciousColor;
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
      await SwipeGameProgress.recordAnswer(correct: isCorrect);
      if (!mounted) return;
      setState(() {
        _answerSaved = true;
        _saveError = null;
      });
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
      _saveError = null;
    });
  }

  Future<void> _retrySave() async {
    if (_isSavingAnswer || _answerSaved || _selectedSuspicious == null) return;
    setState(() => _isSavingAnswer = true);
    try {
      await SwipeGameProgress.recordAnswer(correct: _isAnswerCorrect);
      if (!mounted) return;
      setState(() {
        _answerSaved = true;
        _saveError = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _saveError = error);
    } finally {
      if (mounted) setState(() => _isSavingAnswer = false);
    }
  }

  void _advance() {
    if (_isSavingAnswer || !_answerRevealed) return;
    setState(() {
      _answers.add(_isAnswerCorrect);
      _currentIndex++;
      _dragOffset = 0;
      _answerRevealed = false;
      _selectedSuspicious = null;
      _answerSaved = false;
      _saveError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final isComplete = _currentIndex >= _scenarios.length;

    // Checking Answer
    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: screenSize.height * 0.96),
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF17171C),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
            child: Column(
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
                  Expanded(child: _buildCompletion())
                else ...[
                  _buildProgress(),
                  const SizedBox(height: 12),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final cardWidth = math
                            .min(
                              constraints.maxWidth,
                              constraints.maxHeight * 0.78,
                            )
                            .toDouble();
                        return Center(
                          child: SizedBox(
                            width: cardWidth,
                            child: _buildSwipeableCard(
                              _scenarios[_currentIndex],
                              constraints.maxWidth,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (_answerRevealed)
                    _buildAnswerFeedback()
                  else if (_isSubmitting)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Checking your answer…',
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    )
                  else ...[
                    _buildDirectionHint(),
                    const SizedBox(height: 12),
                    _buildActions(),
                  ],
                ],
              ],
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
            color: const Color(0xFFFFC400).withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.swipe_rounded,
            color: Color(0xFFFFC400),
            size: 23,
          ),
        ),
        const SizedBox(width: 11),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'SWIPE SAFETY',
                style: TextStyle(
                  color: Color(0xFFFFC400),
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'What would you do?',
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
          tooltip: 'Close',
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
              minHeight: 5,
              backgroundColor: Colors.white12,
              valueColor: const AlwaysStoppedAnimation(Color(0xFFFFC400)),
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
    final isDeciding =
        _dragOffset.abs() > 22 || _isSubmitting || _answerRevealed;
    final borderColor = _answerRevealed
        ? _decisionColor
        : isDeciding
        ? _decisionColor.withValues(alpha: 0.55 + dragProgress * 0.4)
        : const Color(0xFF9B9B9E);
    final highlightColor = _answerRevealed || _isSubmitting
        ? _decisionColor
        : Color.lerp(
            _highlightColor,
            _decisionColor,
            _dragOffset.abs() > 22 ? dragProgress : 0,
          )!;
    final highlightSurface = Color.lerp(
      const Color(0xFF625000),
      highlightColor,
      isDeciding ? 0.65 : 0,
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
          color: const Color(0xFF3B3B3D),
          borderRadius: BorderRadius.circular(46),
          border: Border.all(color: borderColor, width: 1.5),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.28),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 16.0,
            ),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF3B3B3D),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: borderColor, width: 1.5),
              ),
              child: _buildPhoneContent(
                scenario,
                highlightColor,
                highlightSurface,
              ),
            ),
          ),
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
          _buildBrowserHeader(scenario),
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
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFF858589))),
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
          ),
          //add icon inside the container here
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
          const Icon(Icons.more_horiz_rounded, color: Colors.white60),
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
    bool highlighted = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: highlighted ? highlightSurface : const Color(0xFF555557),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlighted ? highlightColor : const Color(0xFF9B9B9E),
          width: 1.2,
        ),
      ),
      child: Text(
        text,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: highlighted ? highlightColor : Colors.white70,
          fontSize: 13,
        ),
      ),
    );
  }

  Widget _buildBrowserHeader(_SwipeScenario scenario) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: const Color(0xFF555557),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFF9B9B9E), width: 1.2),
            ),
            child: Row(
              children: [
                const Icon(Icons.lock_outline, color: Colors.white54, size: 15),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    scenario.sender,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ),
                const Icon(
                  Icons.refresh_rounded,
                  color: Colors.white54,
                  size: 17,
                ),
              ],
            ),
          ),
          const SizedBox(height: 13),
          Container(height: 1, color: Colors.white24),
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
                TextSpan(
                  style: TextStyle(
                    color: highlightColor,
                    fontSize: 15,
                    height: 1.35,
                  ),
                  children: _highlightMessage(
                    scenario.message,
                    scenario.accent,
                    highlightColor,
                  ),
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
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF858589))),
      ),
      child: SingleChildScrollView(
        child: Text.rich(
          TextSpan(
            style: TextStyle(color: highlightColor, fontSize: 15, height: 1.35),
            children: _highlightMessage(
              scenario.message,
              scenario.accent,
              highlightColor,
            ),
          ),
        ),
      ),
    );
  }

  List<TextSpan> _highlightMessage(
    String message,
    String accent,
    Color highlightColor,
  ) {
    final start = message.toLowerCase().indexOf(accent.toLowerCase());
    if (start < 0) return [TextSpan(text: message)];
    final end = start + accent.length;
    return [
      if (start > 0) TextSpan(text: message.substring(0, start)),
      TextSpan(
        text: message.substring(start, end),
        style: TextStyle(color: highlightColor, fontWeight: FontWeight.w800),
      ),
      if (end < message.length) TextSpan(text: message.substring(end)),
    ];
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
                Icon(Icons.campaign_rounded, color: highlightColor, size: 52),
                const SizedBox(height: 13),
                Text(
                  scenario.message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: highlightColor,
                    fontSize: 15,
                    height: 1.3,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          for (final width in [1.0, 1.0, 1.0, 0.56, 1.0, 0.84, 1.0, 0.58])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: width,
                  child: Container(height: 2, color: Colors.white38),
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
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF858589))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 34,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.centerLeft,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF9B9B9E)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Type Message...',
                style: TextStyle(color: Colors.white60, fontSize: 11),
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.add_circle_outline, color: Colors.white60, size: 23),
          const SizedBox(width: 7),
          const Icon(Icons.mic_none_rounded, color: Colors.white60, size: 23),
        ],
      ),
    );
  }

  Widget _buildEmailActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: Row(
        children: [
          _emailAction('Reply'),
          const SizedBox(width: 10),
          _emailAction('Forward'),
        ],
      ),
    );
  }

  Widget _emailAction(String label) {
    return Expanded(
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFF9B9B9E), width: 1.2),
          borderRadius: BorderRadius.circular(24),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ),
    );
  }

  Widget _buildDirectionHint() {
    const double labelWidth = 70.0;
    return Row(
      children: [
        const SizedBox(
          width: labelWidth,
          child: Text(
            'Safe',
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
            'Suspicious',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActions() {
    return Row(
      children: [
        Expanded(
          child: _decisionButton(
            label: 'Safe',
            icon: Icons.check_rounded,
            color: const Color(0xFF70C943),
            onPressed: () => _submit(false),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _decisionButton(
            label: 'Suspicious',
            icon: Icons.warning_amber_rounded,
            color: const Color(0xFFE24B4B),
            onPressed: () => _submit(true),
          ),
        ),
      ],
    );
  }

  Widget _buildAnswerFeedback() {
    final scenario = _scenarios[_currentIndex];
    final answerColor = _isAnswerCorrect ? _safeColor : _suspiciousColor;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: answerColor.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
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
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  if (!_isAnswerCorrect) ...[
                    const SizedBox(width: 8),
                    Text(
                      'This message is ${scenario.isSuspicious ? 'suspicious' : 'safe'}.',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 5),
              Text(
                scenario.explanation,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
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
                        'Could not save your score: $_saveError',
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
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          height: 44,
          child: ElevatedButton(
            onPressed: _isSavingAnswer ? null : _advance,
            style: ElevatedButton.styleFrom(
              backgroundColor: answerColor,
              foregroundColor: const Color(0xFF17171C),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              textStyle: const TextStyle(fontWeight: FontWeight.w800),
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
    return SizedBox(
      height: 48,
      child: ElevatedButton.icon(
        onPressed: _isSubmitting ? null : onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: color.withValues(alpha: 0.34),
          foregroundColor: color,
          elevation: 0,
          side: BorderSide(color: color, width: 1.3),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          textStyle: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
    );
  }

  Widget _buildCompletion() {
    final correctCount = _answers.where((answer) => answer).length;
    final incorrectCount = _answers.length - correctCount;

    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: const Color(0xFF303034),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.white24),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.check_circle_outline_rounded,
              color: Color(0xFFFFC400),
              size: 54,
            ),
            const SizedBox(height: 14),
            const Text(
              'Round complete!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              'You reviewed all ${_scenarios.length} scenarios.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, height: 1.4),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _resultCount(
                  icon: Icons.check_circle_rounded,
                  label: 'Correct',
                  count: correctCount,
                  color: _safeColor,
                ),
                const SizedBox(width: 22),
                _resultCount(
                  icon: Icons.cancel_rounded,
                  label: 'Incorrect',
                  count: incorrectCount,
                  color: _suspiciousColor,
                ),
              ],
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _restart,
                icon: const Icon(Icons.replay_rounded),
                label: const Text('Play again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC400),
                  foregroundColor: const Color(0xFF25220F),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  textStyle: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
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
    return Row(
      children: [
        Icon(icon, color: color, size: 19),
        const SizedBox(width: 6),
        Text(
          '$label: $count',
          style: TextStyle(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

enum _ScenarioType { message, email, browser }

class _SwipeScenario {
  const _SwipeScenario({
    required this.type,
    required this.sender,
    required this.message,
    required this.accent,
    required this.isSuspicious,
    required this.explanation,
  });

  final _ScenarioType type;
  final String sender;
  final String message;
  final String accent;
  final bool isSuspicious;
  final String explanation;
}
