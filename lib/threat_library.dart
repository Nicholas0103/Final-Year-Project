import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'knowledge_progress.dart';

class ThreatLesson {
  const ThreatLesson({
    required this.id,
    required this.title,
    required this.icon,
    required this.summary,
    required this.whatIsThis,
    required this.whatTheyWant,
    required this.whatTheyDo,
    required this.howToRecognize,
    required this.howToSolve,
    required this.howToAvoid,
    required this.platformNote,
  });

  final String id;
  final String title;
  final IconData icon;
  final String summary;
  final String whatIsThis;
  final List<String> whatTheyWant;
  final List<String> whatTheyDo;
  final List<String> howToRecognize;
  final List<String> howToSolve;
  final List<String> howToAvoid;
  final List<String> platformNote;
}

const threatLessonsByTier = <int, List<ThreatLesson>>{
  1: [
    ThreatLesson(
      id: 'device-scanning',
      title: 'Device Scanning',
      icon: Icons.devices_rounded,
      summary: 'Spot devices being discovered on a network',
      whatIsThis:
          'Device scanning looks for active devices on a network. It can be normal admin work, but an unexpected scan may be someone mapping the network.',
      whatTheyWant: [
        'Find devices connected to the network',
        'Learn which devices may be worth targeting',
        'Notice which devices share information publicly',
        'Build a rough picture of the network',
      ],
      whatTheyDo: [
        'Send general discovery checks across a network',
        'Note which devices respond',
        'Use that information to decide what to check next',
        'Repeat checks to see what changes over time',
      ],
      howToRecognize: [
        'Repeated discovery or connection attempts',
        'Several local addresses appear in alerts',
        'One alert alone does not prove compromise',
        'New devices appear without a clear reason',
      ],
      howToSolve: [
        'Tell the network owner or administrator',
        'Review which devices are connected',
        'Turn off sharing you do not need',
        'Change Wi-Fi access details if an unknown device is connected',
      ],
      howToAvoid: [
        'Keep your router and devices updated',
        'Use a firewall',
        'Turn off device discovery on public Wi-Fi',
        'Use a strong password for your Wi-Fi network',
      ],
      platformNote: [
        'Tier 1 · monitoring signal in this project',
        'Exact alert and response depend on configured Snort rules',
      ],
    ),
    ThreatLesson(
      id: 'port-scanning',
      title: 'Port Scanning',
      icon: Icons.settings_ethernet_rounded,
      summary: 'Check which network services are exposed',
      whatIsThis:
          'Port scanning checks which network services may be reachable. It can be an authorized admin check, or an unexpected attempt to map exposed services.',
      whatTheyWant: [
        'Find services that respond to network requests',
        'Look for services that may be exposed or outdated',
        'Learn which services are active',
        'Choose what to investigate further',
      ],
      whatTheyDo: [
        'Check network connection points',
        'Note which services appear to respond',
        'Use the results to decide what to investigate next',
        'Compare results to see whether exposed services have changed',
      ],
      howToRecognize: [
        'One source probes many ports on a device',
        'Repeated connections get different responses',
        'A burst of connection attempts appears in network logs',
        'An alert records several service checks close together',
      ],
      howToSolve: [
        'Ask a network administrator to review the alert',
        'Close or secure services you do not need',
        'Update affected systems',
        'Check whether the activity was an approved security test',
      ],
      howToAvoid: [
        'Disable unused services',
        'Keep software and devices patched',
        'Use a firewall and scan only with permission',
        'Review which services are reachable from outside',
      ],
      platformNote: ['Tier 1 · monitoring event in this project guide'],
    ),
  ],
  2: [
    ThreatLesson(
      id: 'phishing-scam-link',
      title: 'Phishing Scam Link',
      icon: Icons.link_rounded,
      summary: 'Follow the clues before you tap a link',
      whatIsThis:
          'A phishing link leads to a message or website pretending to be from a trusted organization, hoping you will click or share private information.',
      whatTheyWant: [
        'Your password or one-time sign-in code',
        'Payment details or personal information',
        'A click that installs unwanted software',
        'Access to an account they can impersonate',
      ],
      whatTheyDo: [
        'Pretend to be a familiar company or person',
        'Send a link with an urgent or tempting message',
        'Ask you to sign in or provide information on a fake page',
        'Use the information you enter to access an account',
      ],
      howToRecognize: [
        'Look-alike web addresses',
        'Unexpected attachments or shortened links',
        'Unusual sender or requests that feel out of place',
        'A page asks for details that the real service should not request',
      ],
      howToSolve: [
        'Close the page; do not enter more information',
        'If you entered a password, change it on the official site',
        'Tell the real organization and a trusted adult',
        'Contact your bank if you entered payment details',
      ],
      howToAvoid: [
        'Open the official app or type its address yourself',
        'Check the sender and full web address',
        'Never share sign-in codes through a link',
        'Pause and verify unexpected requests before acting',
      ],
      platformNote: [
        'Tier 2 · social-engineering topic in this project',
        'Detection depends on configured rules and data',
      ],
    ),
    ThreatLesson(
      id: 'text-based-scam',
      title: 'Text-Based Scam',
      icon: Icons.sms_rounded,
      summary: 'Catch the pressure tactics in suspicious texts',
      whatIsThis:
          'A text scam uses SMS or chat to impersonate a service or person and pressure you into clicking, replying, or sharing information.',
      whatTheyWant: [
        'Passwords or one-time sign-in codes',
        'Payment or personal details',
        'A reply or link click that starts a scam',
        'Personal details they can use to pretend to be you',
      ],
      whatTheyDo: [
        'Pretend to be a delivery service, bank, or someone you know',
        'Create urgency with a threat, fee, or prize',
        'Ask you to follow a link or send private information',
        'Keep the conversation going until you act quickly',
      ],
      howToRecognize: [
        'Urgent threats, surprise fees, or prizes',
        'Requests for passwords or one-time codes',
        'Links that do not match the claimed sender',
        'A message that pressures you to keep it secret',
      ],
      howToSolve: [
        'Stop replying and do not open more links',
        'If you shared a password, change it through the official app',
        'If you shared payment details, contact your bank',
        'Block and report the sender through the messaging app',
      ],
      howToAvoid: [
        'Check requests with the company using its official number',
        'Do not share passwords or sign-in codes by text',
        'Block and report suspicious messages',
        'Ask someone you trust before responding to an urgent message',
      ],
      platformNote: [
        'Tier 2 · learning topic in this project',
        'An alert is a rule match, not proof a message is malicious',
      ],
    ),
  ],
  3: [
    ThreatLesson(
      id: 'dos-attack',
      title: 'DoS Attack',
      icon: Icons.speed_rounded,
      summary: 'Recognize traffic floods that disrupt a service',
      whatIsThis:
          'A denial-of-service (DoS) attack overwhelms a service with traffic or requests, making it slow or unavailable to other people.',
      whatTheyWant: [
        'Disrupt access to a website or online service',
        'Interrupt normal use for its users',
        'Cause delays for people who rely on the service',
        'Draw attention to the affected service',
      ],
      whatTheyDo: [
        'Send unusually large amounts of traffic or requests',
        'Overload the service’s ability to respond',
        'A distributed DoS uses many sources at once',
      ],
      howToRecognize: [
        'Sudden slowdown or service outage',
        'Unusually high traffic at the same time',
        'Congestion and outages can have other causes',
        'Several users report the same service problem',
      ],
      howToSolve: [
        'Tell the service provider or network administrator',
        'Save the alert and note when the problem began',
        'Use a trusted alternative while the service is checked',
        'Follow updates from the provider rather than retrying repeatedly',
      ],
      howToAvoid: [
        'Keep your router and devices updated',
        'Use trusted networks and services',
        'Service owners can use provider-level traffic protection',
        'Service owners can plan how to handle traffic spikes',
      ],
      platformNote: [
        'Tier 3 · high-impact flood in this project guide',
        'A reported IPS block does not guarantee all traffic stopped',
      ],
    ),
    ThreatLesson(
      id: 'password-guessing-attack',
      title: 'Password Guessing Attack',
      icon: Icons.password_rounded,
      summary: 'Spot repeated attempts to get into an account',
      whatIsThis:
          'A password-guessing attack tries many possible passwords to break into an account. Some attempts reuse passwords exposed in earlier data breaches.',
      whatTheyWant: [
        'Access to your account and personal information',
        'A way to impersonate you or target your contacts',
        'Use saved payment details or private messages',
        'Reuse a working password on other accounts',
      ],
      whatTheyDo: [
        'Try repeated password guesses on a sign-in page',
        'May reuse passwords leaked from other services',
        'If a guess works, try to access the account',
      ],
      howToRecognize: [
        'Repeated failed sign-ins',
        'Unfamiliar login or password-reset notices',
        'An account lockout you did not trigger',
        'A sign-in alert from a place or device you do not know',
      ],
      howToSolve: [
        'Change the password using the official app or website',
        'Sign out other sessions and turn on multi-factor sign-in',
        'Contact support if you cannot access your account',
        'Check recovery details and recent account activity',
      ],
      howToAvoid: [
        'Use a different, strong password for each account',
        'Store passwords in a trusted password manager',
        'Turn on multi-factor sign-in; never share login codes',
        'Use the official sign-in page and watch for unexpected prompts',
      ],
      platformNote: [
        'Tier 2 · classification in this learning guide',
        'Follow the active Snort rule and middleware for real alerts',
      ],
    ),
  ],
};

Set<String> get threatLessonIds => threatLessonsByTier.values
    .expand((lessons) => lessons)
    .map((lesson) => lesson.id)
    .toSet();

int get threatLessonCount => threatLessonsByTier.values.fold(
  0,
  (total, lessons) => total + lessons.length,
);

class ThreatLearningLibrary extends StatefulWidget {
  const ThreatLearningLibrary({super.key});

  @override
  State<ThreatLearningLibrary> createState() => _ThreatLearningLibraryState();
}

class _ThreatLearningLibraryState extends State<ThreatLearningLibrary> {
  int? _selectedTier;
  ThreatLesson? _selectedLesson;
  final Set<String> _learnedLessonIds = {};
  bool _isLoadingLearnedLessons = true;
  bool _isSavingLearnedLesson = false;
  Object? _loadError;
  Object? _saveError;

  @override
  void initState() {
    super.initState();
    _restoreLearnedLessons();
  }

  Future<void> _restoreLearnedLessons() async {
    try {
      final learnedIds = await KnowledgeProgress.loadLearnedLessonIds();
      final knownIds = threatLessonsByTier.values
          .expand((lessons) => lessons)
          .map((lesson) => lesson.id)
          .toSet();
      learnedIds.removeWhere((id) => !knownIds.contains(id));

      if (!mounted) return;
      setState(() {
        _learnedLessonIds
          ..clear()
          ..addAll(learnedIds);
        _isLoadingLearnedLessons = false;
        _loadError = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingLearnedLessons = false;
        _loadError = error;
      });
    }
  }

  Future<void> _retryLoadLearnedLessons() async {
    setState(() {
      _isLoadingLearnedLessons = true;
      _loadError = null;
    });
    await _restoreLearnedLessons();
  }

  Future<void> _setLessonLearned(
    ThreatLesson lesson, {
    required bool isLearned,
  }) async {
    if (_isSavingLearnedLesson) return;
    final updatedIds = {..._learnedLessonIds};
    if (isLearned) {
      updatedIds.add(lesson.id);
    } else {
      updatedIds.remove(lesson.id);
    }
    setState(() {
      _isSavingLearnedLesson = true;
      _saveError = null;
    });

    try {
      await KnowledgeProgress.saveLearnedLessonIds(updatedIds);
      if (!mounted) return;
      setState(() {
        _learnedLessonIds
          ..clear()
          ..addAll(updatedIds);
        if (isLearned) _selectedLesson = null;
        _isSavingLearnedLesson = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSavingLearnedLesson = false;
        _saveError = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tier = _selectedTier;
    final lesson = _selectedLesson;
    final subtitle = lesson != null
        ? 'Tier $tier · lesson details'
        : tier == null
        ? 'Choose a tier to start'
        : 'Tier $tier · choose a threat';

    return SafeArea(
      top: false,
      child: FractionallySizedBox(
        heightFactor: 0.9,
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.colorFF1F1E31,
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
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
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
                          _saveError = null;
                        }),
                        icon: const Icon(Icons.chevron_left_rounded, size: 25),
                      ),
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.colorFFB9A2FF.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        color: AppColors.colorFFB9A2FF,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'THREAT LESSONS',
                            style: const TextStyle(
                              color: AppColors.colorFFB9A2FF,
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                          Text(
                            'Threat Library',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          /*Text(
                            subtitle,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 11,
                            ),
                          ),*/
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
                  duration: const Duration(milliseconds: 220),
                  child: _buildLibraryContent(tier, lesson),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLibraryContent(int? tier, ThreatLesson? lesson) {
    if (_isLoadingLearnedLessons) {
      return const Center(
        key: ValueKey('threat-lessons-loading'),
        child: CircularProgressIndicator(color: AppColors.colorFFB9C3FF),
      );
    }
    if (_loadError != null) {
      return Center(
        key: const ValueKey('threat-lessons-load-error'),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline_rounded,
                color: AppColors.colorFFFFB547,
                size: 30,
              ),
              const SizedBox(height: 10),
              const Text(
                'Could not load your lesson progress.',
                textAlign: TextAlign.center,
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                '$_loadError',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: _retryLoadLearnedLessons,
                child: const Text('Try again'),
              ),
            ],
          ),
        ),
      );
    }

    if (lesson != null) {
      return _buildLessonDetail(lesson, AppColors.tierColors[tier! - 1]);
    }
    if (tier != null) {
      return _buildTierLessons(tier, AppColors.tierColors[tier - 1]);
    }
    return _buildTierList();
  }

  Widget _buildTierList() => ListView(
    key: const ValueKey('tier-list'),
    padding: const EdgeInsets.all(16),
    children: [
      const Text(
        'Choose a tier',
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
      const SizedBox(height: 4),
      const Text(
        'Learn about threats and track what you have covered.',
        style: TextStyle(color: Colors.white60, fontSize: 12),
      ),
      const SizedBox(height: 14),
      for (var tier = 1; tier <= 3; tier++) _buildTierCard(tier),
      const SizedBox(height: 4),
      Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.045),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
        ),
        child: const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline_rounded, color: Colors.white54, size: 18),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                'Some lessons cover the current project examples. Snort can also generate alerts from other configured rules. Tier names and responses are determined by the active rules and project configuration.',
                textAlign: TextAlign.justify,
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
      const SizedBox(height: 10),
    ],
  );

  Widget _buildTierCard(int tier) {
    final lessons = threatLessonsByTier[tier]!;
    final completedCount = lessons
        .where((lesson) => _learnedLessonIds.contains(lesson.id))
        .length;
    return _TierLearningCard(
      key: ValueKey('threat-tier-$tier'),
      tier: tier,
      lessons: lessons,
      completedCount: completedCount,
      onTap: () => setState(() => _selectedTier = tier),
    );
  }

  Widget _buildTierLessons(int tier, Color color) {
    final lessons = threatLessonsByTier[tier]!;
    final learnedCount = lessons
        .where((lesson) => _learnedLessonIds.contains(lesson.id))
        .length;
    final progress = learnedCount / lessons.length;
    return ListView(
      key: ValueKey('tier-$tier'),
      padding: const EdgeInsets.all(16),
      children: [
        /*Text(
          _tierDescription(tier),
          style: const TextStyle(color: Colors.white60, height: 1.4),
        ),*/
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.24),
                color.withValues(alpha: 0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$learnedCount of ${lessons.length} lessons learned',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 15),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        backgroundColor: Colors.white12,
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _LessonProgressPill(
                text: '${(progress * 100).round()}%',
                color: color,
              ),
            ],
          ),
        ),
        const SizedBox(height: 17),
        Divider(height: 1, color: Colors.white24),
        const SizedBox(height: 17),
        for (final lesson in lessons)
          _ThreatLessonCard(
            color: color,
            key: ValueKey('threat-lesson-${lesson.id}'),
            lesson: lesson,
            isLearned: _learnedLessonIds.contains(lesson.id),
            onTap: () => setState(() {
              _selectedLesson = lesson;
              _saveError = null;
            }),
          ),
        const SizedBox(height: 5),
        /*Text(
          'Tier assignment is a project learning guide; follow the tier shown by the actual alert.',
          style: TextStyle(
            color: color.withValues(alpha: 0.9),
            fontSize: 11,
            height: 1.4,
          ),
        ),*/
      ],
    );
  }

  Widget _buildLessonDetail(ThreatLesson lesson, Color color) {
    final isLearned = _learnedLessonIds.contains(lesson.id);
    final definitionColor = AppColors.colorFFB8B8C2;
    final attackerColor = AppColors.colorFFFF7185;
    final recognitionColor = AppColors.colorFF8AEFFF;
    final safetyColor = AppColors.colorFF35C98A;
    return ListView(
      key: ValueKey('lesson-${lesson.id}'),
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withValues(alpha: 0.24),
                color.withValues(alpha: 0.06),
              ],
            ),
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: color.withValues(alpha: 0.5)),
            boxShadow: [
              BoxShadow(
                color: color.withValues(alpha: 0.02),
                blurRadius: 10,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(lesson.icon, color: color, size: 20),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      'TIER ${_selectedTier ?? ''}',
                      style: TextStyle(
                        color: color,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ),
                  _ThreatLibraryPill(
                    label: _threatCategory(lesson),
                    color: _threatCategoryColor(),
                    icon: _threatCategoryIcon(lesson),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              Text(
                lesson.title,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                lesson.summary,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 2),
            ],
          ),
        ),
        const SizedBox(height: 15),
        _buildLessonStatusBanner(isLearned, color),
        const SizedBox(height: 9),
        Divider(
          color: Colors.white.withOpacity(0.2),
          thickness: 1.5,
          height: 30,
        ),
        const SizedBox(height: 9),
        _ThreatLessonSection(
          title: 'What is this?',
          icon: Icons.help_outline_rounded,
          color: definitionColor,
          child: Text(
            lesson.whatIsThis,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ),
        _ThreatLessonSection(
          title: 'What do they want?',
          icon: Icons.flag_outlined,
          color: attackerColor,
          child: _ThreatPointList(
            points: lesson.whatTheyWant,
            color: attackerColor,
            style: _ThreatPointStyle.bullets,
          ),
        ),
        _ThreatLessonSection(
          title: 'What do they do?',
          icon: Icons.route_rounded,
          color: attackerColor,
          child: _ThreatPointList(
            points: lesson.whatTheyDo,
            color: attackerColor,
            style: _ThreatPointStyle.steps,
          ),
        ),
        _ThreatLessonSection(
          title: 'How to recognize it?',
          icon: Icons.visibility_rounded,
          color: definitionColor,
          child: _ThreatPointList(
            points: lesson.howToRecognize,
            color: definitionColor,
            style: _ThreatPointStyle.bullets,
          ),
        ),
        _ThreatLessonSection(
          title: 'What should I do if it happens?',
          icon: Icons.checklist_rounded,
          color: definitionColor,
          child: _ThreatPointList(
            points: lesson.howToSolve,
            color: definitionColor,
            style: _ThreatPointStyle.steps,
          ),
        ),
        _ThreatLessonSection(
          title: 'How can I avoid it?',
          icon: Icons.shield_outlined,
          color: recognitionColor,
          child: _ThreatPointList(
            points: lesson.howToAvoid,
            color: recognitionColor,
            style: _ThreatPointStyle.avoidance,
          ),
        ),
        /*_ThreatLessonSection(
          title: 'In this app',
          icon: Icons.radar_rounded,
          color: color,
          child: _ThreatPointList(
            points: lesson.platformNote,
            color: color,
            style: _ThreatPointStyle.bullets,
          ),
        ),*/
        if (_saveError != null) ...[
          const SizedBox(height: 4),
          Text(
            'Could not save progress: $_saveError',
            style: const TextStyle(
              color: AppColors.colorFFFFB547,
              fontSize: 12,
            ),
          ),
        ],
        const SizedBox(height: 8),
        _ThreatLibraryActionButton(
          key: ValueKey('learned-button-${lesson.id}'),
          label: _isSavingLearnedLesson
              ? 'Saving progress...'
              : isLearned
              ? 'Learned'
              : 'Mark as Learned',
          icon: isLearned
              ? Icons.check_circle_rounded
              : Icons.library_books_rounded,
          isLearned: isLearned,
          onPressed: _isSavingLearnedLesson
              ? null
              : () => _setLessonLearned(lesson, isLearned: !isLearned),
          isLoading: _isSavingLearnedLesson,
        ),

        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildLessonStatusBanner(bool isLearned, Color color) {
    final statusColor = isLearned ? color : AppColors.colorFFB8B8C2;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            statusColor.withValues(alpha: 0.1),
            statusColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: statusColor.withValues(alpha: 0.5), width: 1),
        boxShadow: [
          BoxShadow(
            color: statusColor.withValues(alpha: 0.02),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left Icon Badge
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(11),
              border: Border.all(
                color: statusColor.withValues(alpha: 0.0),
                width: 1,
              ),
            ),
            child: Icon(
              isLearned ? Icons.verified_rounded : Icons.auto_stories_outlined,
              size: 18,
              color: statusColor,
            ),
          ),
          const SizedBox(width: 12),

          // Title + Contextual Subtext
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'STATUS',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  isLearned ? 'Saved to library!' : 'Ready to review!',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Right Status Pill
          _ThreatLibraryPill(
            label: isLearned ? 'LEARNED' : 'NOT LEARNED',
            color: statusColor,
            icon: isLearned ? Icons.school_rounded : Icons.schedule_rounded,
          ),
        ],
      ),
    );
  }

  String _threatCategory(ThreatLesson lesson) {
    final title = lesson.title.toLowerCase();
    if (title.contains('scan')) return 'SCANNING';
    if (title.contains('phishing') || title.contains('scam')) return 'SCAM';
    if (title.contains('password')) return 'ATTACK';
    if (title.contains('dos')) return 'ATTACK';
    return 'THREAT';
  }

  Color _threatCategoryColor() => switch (_selectedTier) {
    1 => AppColors.tierColors[0],
    2 => AppColors.tierColors[1],
    _ => AppColors.tierColors[2],
  };

  IconData _threatCategoryIcon(ThreatLesson lesson) {
    final title = lesson.title.toLowerCase();
    if (title.contains('scan')) return Icons.radar_rounded;
    if (title.contains('phishing') || title.contains('scam')) {
      return Icons.phishing_rounded;
    }
    if (title.contains('password')) return Icons.warning_amber_rounded;
    if (title.contains('dos')) return Icons.warning_amber_rounded;
    return Icons.category_rounded;
  }
}

class _TierLearningCard extends StatelessWidget {
  const _TierLearningCard({
    super.key,
    required this.tier,
    required this.lessons,
    required this.completedCount,
    required this.onTap,
  });

  final int tier;
  final List<ThreatLesson> lessons;
  final int completedCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.tierColors[tier - 1];
    final icon = switch (tier) {
      1 => Icons.radar_rounded,
      2 => Icons.phishing_rounded,
      _ => Icons.warning_amber_rounded,
    };
    final progress = lessons.isEmpty ? 0.0 : completedCount / lessons.length;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(19),
        child: InkWell(
          key: key,
          onTap: onTap,
          borderRadius: BorderRadius.circular(19),
          child: Ink(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(AppColors.colorFF202033, color, 0.24)!,
                  AppColors.colorFF202033,
                ],
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(color: color.withValues(alpha: 0.85)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(icon, color: color, size: 21),
                    ),
                    const Spacer(),
                    _LessonProgressPill(
                      text: '${(progress * 100).round()}%',
                      color: color,
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                Text(
                  'TIER $tier',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),

                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 1),
                        child: Text(
                          _tierDescription(tier),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ),
                    //const SizedBox(height: 9),
                    /*Text(
                      '$completedCount of ${lessons.length} lessons learned',
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),*/
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: color,
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ThreatLessonCard extends StatelessWidget {
  const _ThreatLessonCard({
    super.key,
    required this.lesson,
    required this.isLearned,
    required this.onTap,
    required this.color,
  });

  final ThreatLesson lesson;
  final bool isLearned;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final statusColor = isLearned
        ? color.withValues(alpha: 0.7)
        : Colors.white54;
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          key: key,
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 90,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isLearned
                    ? color.withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.2),
                width: 1,
              ),
              gradient: isLearned
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        color.withValues(alpha: 0.3),
                        color.withValues(alpha: 0.1),
                      ],
                    )
                  : LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Colors.white.withValues(alpha: 0.2),
                        Colors.white.withValues(alpha: 0.05),
                      ],
                    ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    lesson.icon,
                    color: isLearned ? color : Colors.white54,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        lesson.title,
                        style: TextStyle(
                          color: isLearned ? Colors.white : Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        child: Text(
                          lesson.summary,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 7),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isLearned
                          ? Icons.check_circle_rounded
                          : Icons.chevron_right_rounded,
                      color: isLearned ? statusColor : Colors.white54,
                      size: 21,
                    ),
                    if (isLearned) ...[
                      const SizedBox(height: 2),
                      Text(
                        'Learned',
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(width: 6),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _LessonProgressPill extends StatelessWidget {
  const _LessonProgressPill({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color),
    ),
    child: Text(
      text,
      style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w800),
    ),
  );
}

class _ThreatLibraryPill extends StatelessWidget {
  const _ThreatLibraryPill({
    required this.label,
    required this.color,
    required this.icon,
  });

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [color.withValues(alpha: 0.2), color.withValues(alpha: 0.2)],
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withValues(alpha: 0.55), width: 1),
      /*boxShadow: [
        BoxShadow(
          color: color.withValues(alpha: 0.12),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],*/
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.5,
          ),
        ),
      ],
    ),
  );
}

class _ThreatLibraryActionButton extends StatelessWidget {
  const _ThreatLibraryActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.isLearned = false,
    this.isLoading = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLearned;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    // Purple action color when unlearned; mint green to match your status pill when learned
    final color = isLearned ? AppColors.colorFF78D9A8 : AppColors.colorFFB9A2FF;
    final foregroundColor = isLearned ? AppColors.colorFF78D9A8 : Colors.white;

    return Opacity(
      opacity: onPressed == null ? 0.55 : 1,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isLearned
                  ? [
                      // Subtle, settled transparency when already learned
                      color.withValues(alpha: 0.16),
                      color.withValues(alpha: 0.06),
                    ]
                  : [
                      // Richer, punchier gradient when ready to mark as learned
                      color.withValues(alpha: 0.48),
                      color.withValues(alpha: 0.22),
                    ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: color.withValues(alpha: isLearned ? 0.45 : 0.65),
              width: isLearned ? 1 : 1.2,
            ),
            boxShadow: isLearned
                ? null
                : [
                    BoxShadow(
                      color: color.withValues(alpha: 0.18),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(14),
            splashColor: color.withValues(alpha: 0.15),
            highlightColor: color.withValues(alpha: 0.08),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: Center(
                child: isLoading
                    ? SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: foregroundColor,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icon, size: 18, color: foregroundColor),
                          const SizedBox(width: 8),
                          Text(
                            label,
                            style: TextStyle(
                              color: foregroundColor,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String _romanNumeral(int number) => switch (number) {
  1 => 'I',
  2 => 'II',
  3 => 'III',
  4 => 'IV',
  5 => 'V',
  _ => number.toString(),
};

String _tierDescription(int tier) => switch (tier) {
  1 => 'Lower-severity activity to notice and monitor.',
  2 => 'Suspicious activity that deserves careful attention.',
  3 => 'Higher-impact activity that may need an immediate response.',
  _ => 'Explore common threat examples and safe responses.',
};

enum _ThreatPointStyle { bullets, steps, avoidance }

class _ThreatLessonSection extends StatefulWidget {
  const _ThreatLessonSection({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Color color;
  final Widget child;

  @override
  State<_ThreatLessonSection> createState() => _ThreatLessonSectionState();
}

class _ThreatLessonSectionState extends State<_ThreatLessonSection> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 10),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          Color.lerp(AppColors.colorFF242338, widget.color, 0.14)!,
          AppColors.colorFF242338,
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: widget.color, width: 0.7),
    ),
    child: Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => setState(() => _isExpanded = !_isExpanded),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                      color: widget.color.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(widget.icon, size: 15, color: widget.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _isExpanded ? 0 : 0.25,
                    duration: const Duration(milliseconds: 180),
                    child: Icon(
                      Icons.expand_more_rounded,
                      color: AppColors.colorFFB8B8C2,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: _isExpanded
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        /*gradient: LinearGradient(
                          colors: [
                            widget.color.withValues(alpha: 0.2),
                            AppColors.colorFF1F1E31,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        gradient: LinearGradient(
                          colors: [
                            Color.lerp(
                              AppColors.colorFF1F1E31,
                              widget.color,
                              0.14,
                            )!,
                            AppColors.colorFF1F1E31,
                          ] */
                        color: Color.lerp(
                          AppColors.colorFF1F1E31.withValues(alpha: 0.6),
                          // widget.color.withValues(alpha: 0.01),
                          AppColors.colorFF1F1E31.withValues(alpha: 0.8),
                          0.06,
                        ),

                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: widget.color.withValues(alpha: 0.3),
                        ),
                      ),
                      child: widget.child,
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    ),
  );
}

class _ThreatPointList extends StatelessWidget {
  const _ThreatPointList({
    required this.points,
    required this.color,
    required this.style,
  });

  final List<String> points;
  final Color color;
  final _ThreatPointStyle style;

  @override
  Widget build(BuildContext context) => switch (style) {
    _ThreatPointStyle.bullets => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var index = 0; index < points.length; index++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    const [
                      Icons.bolt_rounded,
                      Icons.search_rounded,
                      Icons.shield_outlined,
                      Icons.info_outline_rounded,
                    ][index % 4],
                    size: 14,
                    color: color,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 22),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        points[index],
                        textAlign: TextAlign.justify,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    ),

    _ThreatPointStyle.steps => Builder(
      builder: (context) {
        const double stepGap = 16;

        return Column(
          children: [
            for (var index = 0; index < points.length; index++)
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      width: 22,
                      child: Column(
                        children: [
                          Container(
                            width: 22,
                            height: 22,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.18),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: color.withValues(alpha: 0.1),
                              ),
                            ),
                            child: Text(
                              _romanNumeral(index + 1),
                              style: TextStyle(
                                color: color,
                                fontSize: 8,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          if (index < points.length - 1)
                            Expanded(
                              child: Container(
                                width: 2,
                                color: color.withValues(alpha: 0.55),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: 1,
                          bottom: index == points.length - 1 ? 0 : stepGap,
                        ),
                        child: Text(
                          points[index],
                          textAlign: TextAlign.justify,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    ),

    _ThreatPointStyle.avoidance => Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final point in points)
          Container(
            constraints: const BoxConstraints(maxWidth: double.infinity),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),

            decoration: BoxDecoration(
              color: AppColors.colorFF78D9A8.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.colorFF78D9A8.withValues(alpha: 0.38),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.check_rounded,
                  color: AppColors.colorFF78D9A8.withValues(alpha: 0.8),
                  size: 15,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    point,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
              ],
            ),
          ),
      ],
    ),
  };
}
