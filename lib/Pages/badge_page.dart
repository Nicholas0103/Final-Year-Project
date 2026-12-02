import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import '../System/app_colors.dart';

class BadgePage extends StatelessWidget {
  const BadgePage({super.key});

  static final DatabaseReference _alertsRef = FirebaseDatabase.instance.ref(
    'alerts',
  );
  static final DatabaseReference _progressRef = FirebaseDatabase.instance.ref(
    'app_stats/badges',
  );
  static final DatabaseReference _swipeProgressRef = FirebaseDatabase.instance
      .ref('app_stats/swipe_game');

  static const _badges = [
    // BLOCK / UNBLOCK
    _BadgeDefinition(
      title: 'First Line',
      description: 'Block an IP address for the first time.',
      icon: Icons.shield_rounded,
      color: AppColors.colorFF69D6A8,
      progressKey: 'blockActions',
      target: 1,
    ),
    _BadgeDefinition(
      title: 'Second Chance',
      description: 'Unblock an IP address for the first time.',
      icon: Icons.lock_open_rounded,
      color: AppColors.colorFF79C8FF,
      progressKey: 'unblockActions',
      target: 1,
    ),

    _BadgeDefinition(
      title: 'Steady Guardian',
      description: 'Complete 10 block or unblock actions.',
      icon: Icons.security_rounded,
      color: AppColors.colorFFB49BFF,
      progressKey: 'actions',
      target: 10,
    ),
    _BadgeDefinition(
      title: 'Cyber Sentinel',
      description: 'Complete 50 block or unblock actions.',
      icon: Icons.policy_rounded,
      color: AppColors.colorFFFFC66D,
      progressKey: 'actions',
      target: 50,
    ),
    _BadgeDefinition(
      title: 'Network Champion',
      description: 'Complete 100 block or unblock actions.',
      icon: Icons.military_tech_rounded,
      color: AppColors.colorFFFF8A80,
      progressKey: 'actions',
      target: 100,
    ),
    _BadgeDefinition(
      title: 'Network Protector',
      description: 'Complete 200 block or unblock actions.',
      icon: Icons.health_and_safety_rounded,
      color: AppColors.colorFF8AA6FF,
      progressKey: 'actions',
      target: 200,
    ),
    _BadgeDefinition(
      title: 'Guardian Elite',
      description: 'Complete 500 block or unblock actions.',
      icon: Icons.shield_moon_rounded,
      color: AppColors.colorFFB388FF,
      progressKey: 'actions',
      target: 500,
    ),

    // THREAT ALERTS
    _BadgeDefinition(
      title: 'First Signals',
      description: 'Reach 10 captured alerts.',
      icon: Icons.find_in_page_rounded,
      color: AppColors.colorFF8BE0D0,
      progressKey: 'alerts',
      target: 10,
    ),
    _BadgeDefinition(
      title: 'Signal Spotter',
      description: 'Reach 50 captured alerts.',
      icon: Icons.notifications_active_rounded,
      color: AppColors.colorFF64B5F6,
      progressKey: 'alerts',
      target: 50,
    ),
    _BadgeDefinition(
      title: 'Alert Watcher',
      description: 'Reach 100 captured alerts.',
      icon: Icons.my_location_rounded,
      color: AppColors.colorFF9CCC65,
      progressKey: 'alerts',
      target: 100,
    ),
    _BadgeDefinition(
      title: 'Threat Tracker',
      description: 'Reach 500 captured alerts.',
      icon: Icons.radar_rounded,
      color: AppColors.colorFFFFB74D,
      progressKey: 'alerts',
      target: 500,
    ),
    _BadgeDefinition(
      title: 'Alert Archivist',
      description: 'Reach 1,000 captured alerts.',
      icon: Icons.inventory_2_rounded,
      color: AppColors.colorFF80CBC4,
      progressKey: 'alerts',
      target: 1000,
    ),

    // QUICK TEST (ANSWERED)
    _BadgeDefinition(
      title: 'Curious Mind',
      description: 'Answer your first Quick Test.',
      icon: Icons.lightbulb_rounded,
      color: AppColors.colorFFFFD54F,
      progressKey: 'quizAnswers',
      target: 1,
    ),
    _BadgeDefinition(
      title: 'Quick Learner',
      description: 'Answer 5 Quick Tests.',
      icon: Icons.menu_book_rounded,
      color: AppColors.colorFF80DEEA,
      progressKey: 'quizAnswers',
      target: 5,
    ),
    _BadgeDefinition(
      title: 'Knowledge Seeker',
      description: 'Answer 10 Quick Tests.',
      icon: Icons.school_rounded,
      color: AppColors.colorFFCE93D8,
      progressKey: 'quizAnswers',
      target: 10,
    ),
    _BadgeDefinition(
      title: 'Cyber Scholar',
      description: 'Answer 25 Quick Tests.',
      icon: Icons.workspace_premium_rounded,
      color: AppColors.colorFFFFAB91,
      progressKey: 'quizAnswers',
      target: 25,
    ),
    _BadgeDefinition(
      title: 'Threat Authority',
      description: 'Answer 50 Quick Tests.',
      icon: Icons.auto_stories_rounded,
      color: AppColors.colorFFB39DDB,
      progressKey: 'quizAnswers',
      target: 50,
    ),
    _BadgeDefinition(
      title: 'Quiz Whiz',
      description: 'Answer 100 Quick Tests.',
      icon: Icons.quiz_rounded,
      color: AppColors.colorFF78D9C0,
      progressKey: 'quizAnswers',
      target: 100,
    ),
    _BadgeDefinition(
      title: 'Knowledge Legend',
      description: 'Answer 500 Quick Tests.',
      icon: Icons.local_library_rounded,
      color: AppColors.colorFFFF6B9C,
      progressKey: 'quizAnswers',
      target: 500,
    ),

    // SWIPE CARD GAME (CORRECT)
    _BadgeDefinition(
      title: 'Sharp Eye',
      description: 'Answer 10 Swipe Safety scenarios correctly.',
      icon: Icons.center_focus_strong_rounded,
      color: AppColors.colorFF84D1CA,
      progressKey: 'correctSwipes',
      target: 10,
    ),
    _BadgeDefinition(
      title: 'Trust Tracker',
      description: 'Answer 30 Swipe Safety scenarios correctly.',
      icon: Icons.fact_check_rounded,
      color: AppColors.colorFF90DCFC,
      progressKey: 'correctSwipes',
      target: 30,
    ),
    _BadgeDefinition(
      title: 'Safety Expert',
      description: 'Answer 50 Swipe Safety scenarios correctly.',
      icon: Icons.verified_user_rounded,
      color: AppColors.colorFFE8F2A0,
      progressKey: 'correctSwipes',
      target: 50,
    ),
    _BadgeDefinition(
      title: 'Swipe Champion',
      description: 'Answer 100 Swipe Safety scenarios correctly.',
      icon: Icons.emoji_events_rounded,
      color: AppColors.colorFFFFA385,
      progressKey: 'correctSwipes',
      target: 100,
    ),
    _BadgeDefinition(
      title: 'Precision Defender',
      description: 'Answer 200 Swipe Safety scenarios correctly.',
      icon: Icons.gpp_good_rounded,
      color: AppColors.colorFFFFB179,
      progressKey: 'correctSwipes',
      target: 200,
    ),

    // SWIPE CARD GAME (ANSWERED)
    _BadgeDefinition(
      title: 'Getting Started',
      description: 'Swipe 10 Swipe Safety scenarios.',
      icon: Icons.swipe_rounded,
      color: AppColors.colorFFC4EB9B,
      progressKey: 'totalSwipes',
      target: 10,
    ),
    _BadgeDefinition(
      title: 'Swipe Regular',
      description: 'Swipe 50 Swipe Safety scenarios.',
      icon: Icons.touch_app_rounded,
      color: AppColors.colorFF8EE1E8,
      progressKey: 'totalSwipes',
      target: 50,
    ),
    _BadgeDefinition(
      title: 'Swipe Veteran',
      description: 'Swipe 100 Swipe Safety scenarios.',
      icon: Icons.stars_rounded,
      color: AppColors.colorFFD497DE,
      progressKey: 'totalSwipes',
      target: 100,
    ),
    _BadgeDefinition(
      title: 'Swipe Legend',
      description: 'Swipe 500 Swipe Safety scenarios.',
      icon: Icons.all_inclusive_rounded,
      color: AppColors.colorFFFFE47A,
      progressKey: 'totalSwipes',
      target: 500,
    ),
    _BadgeDefinition(
      title: 'Swipe Master',
      description: 'Swipe 1,000 Swipe Safety scenarios.',
      icon: Icons.bolt_rounded,
      color: AppColors.colorFF9BE1D0,
      progressKey: 'totalSwipes',
      target: 1000,
    ),

    // DECISION SPOT CHALLENGE (ANSWERED)
    _BadgeDefinition(
      title: 'Decision Spot Starter',
      description: 'Finish the daily Decision Spot Challenge once.',
      icon: Icons.control_point_rounded,
      color: AppColors.colorFF7986CB,
      progressKey: 'quickSpotDailyCompletions',
      target: 1,
    ),
    _BadgeDefinition(
      title: 'Decision Spot Regular',
      description: 'Finish the daily Decision Spot Challenge 5 times.',
      icon: Icons.track_changes_rounded,
      color: AppColors.colorFF82B883,
      progressKey: 'quickSpotDailyCompletions',
      target: 5,
    ),
    _BadgeDefinition(
      title: 'Decision Spot Expert',
      description: 'Finish the daily Decision Spot Challenge 10 times.',
      icon: Icons.psychology_rounded,
      color: AppColors.colorFFFFA285,
      progressKey: 'quickSpotDailyCompletions',
      target: 10,
    ),
    _BadgeDefinition(
      title: 'Decision Spot Master',
      description: 'Finish the daily Decision Spot Challenge 50 times.',
      icon: Icons.leaderboard_rounded,
      color: AppColors.colorFF66ADA7,
      progressKey: 'quickSpotDailyCompletions',
      target: 50,
    ),
    _BadgeDefinition(
      title: 'Decision Spot Legend',
      description: 'Finish the daily Decision Spot Challenge 100 times.',
      icon: Icons.workspace_premium_rounded,
      color: AppColors.colorFF8295FF,
      progressKey: 'quickSpotDailyCompletions',
      target: 100,
    ),
    _BadgeDefinition(
      title: 'Decision Spot Grandmaster',
      description: 'Finish the daily Decision Spot Challenge 500 times.',
      icon: Icons.military_tech_rounded,
      color: AppColors.colorFF8AEFFF,
      progressKey: 'quickSpotDailyCompletions',
      target: 500,
    ),

    // DECISION SPOT CHALLENGE (REPLAY)
    _BadgeDefinition(
      title: 'Review Starter',
      description: 'Replay the Decision Spot questions once.',
      icon: Icons.replay_rounded,
      color: AppColors.colorFF76B4E8,
      progressKey: 'quickSpotReviewCompletions',
      target: 1,
    ),
    _BadgeDefinition(
      title: 'Review Regular',
      description: 'Replay the Decision Spot questions 5 times.',
      icon: Icons.repeat_rounded,
      color: AppColors.colorFFF5D86E,
      progressKey: 'quickSpotReviewCompletions',
      target: 5,
    ),
    _BadgeDefinition(
      title: 'Review Expert',
      description: 'Replay the Decision Spot questions 10 times.',
      icon: Icons.auto_awesome_rounded,
      color: AppColors.colorFFE0799C,
      progressKey: 'quickSpotReviewCompletions',
      target: 10,
    ),
    _BadgeDefinition(
      title: 'Review Veteran',
      description: 'Replay the Decision Spot questions 50 times.',
      icon: Icons.repeat_on_rounded,
      color: AppColors.colorFFAB75BA,
      progressKey: 'quickSpotReviewCompletions',
      target: 50,
    ),
    _BadgeDefinition(
      title: 'Review Legend',
      description: 'Replay the Decision Spot questions 100 times.',
      icon: Icons.history_rounded,
      color: AppColors.colorFFE8D376,
      progressKey: 'quickSpotReviewCompletions',
      target: 100,
    ),
    /*_BadgeDefinition(
      title: 'Review Master',
      description: 'Replay the Decision Spot questions 200 times.',
      icon: Icons.auto_awesome_motion_rounded,
      color: AppColors.colorFFFFC400,
      progressKey: 'quickSpotReviewCompletions',
      target: 200,
    ),*/
  ];

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DatabaseEvent>(
      stream: _swipeProgressRef.onValue,
      builder: (context, swipeSnapshot) {
        if (swipeSnapshot.hasError) {
          return _loadError('Unable to load Swipe Safety progress');
        }
        if (swipeSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final swipeProgress = _readProgress(swipeSnapshot.data?.snapshot.value);
        final correctSwipes = swipeProgress['correctAnswers'] ?? 0;
        final totalSwipes =
            correctSwipes + (swipeProgress['incorrectAnswers'] ?? 0);

        return StreamBuilder<DatabaseEvent>(
          stream: _progressRef.onValue,
          builder: (context, progressSnapshot) {
            if (progressSnapshot.hasError) {
              return _loadError('Unable to load badge progress');
            }
            if (progressSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final progress = _readProgress(
              progressSnapshot.data?.snapshot.value,
            );
            final actions =
                (progress['blockActions'] ?? 0) +
                (progress['unblockActions'] ?? 0);

            return StreamBuilder<DatabaseEvent>(
              stream: _alertsRef.onValue,
              builder: (context, alertsSnapshot) {
                if (alertsSnapshot.hasError) {
                  return _loadError('Unable to load alert count');
                }
                if (alertsSnapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final alertCount = _countAlerts(
                  alertsSnapshot.data?.snapshot.value,
                );
                final counts = {
                  ...progress,
                  'actions': actions,
                  'alerts': alertCount,
                  'correctSwipes': correctSwipes,
                  'totalSwipes': totalSwipes,
                };
                final unlockedCount = _badges
                    .where(
                      (badge) =>
                          (counts[badge.progressKey] ?? 0) >= badge.target,
                    )
                    .length;

                return SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Earned Badges',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 3),
                      const Text(
                        'Earn badges as you grow your threat knowledge.',
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 18),
                      _ProgressCard(
                        unlocked: unlockedCount,
                        total: _badges.length,
                      ),
                      const SizedBox(height: 9),
                      Divider(
                        color: Colors.white.withValues(alpha: 0.2),
                        thickness: 1.5,
                        height: 30,
                      ),
                      const SizedBox(height: 9),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 700
                              ? 4
                              : constraints.maxWidth >= 460
                              ? 3
                              : 2;
                          return GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _badges.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: columns,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childAspectRatio: 0.8,
                                ),
                            itemBuilder: (context, index) {
                              final badge = _badges[index];
                              final current = counts[badge.progressKey] ?? 0;
                              final unlocked = current >= badge.target;
                              return _BadgeCard(
                                badge: badge,
                                current: current,
                                unlocked: unlocked,
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(height: 14),
                    ],
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  static Widget _loadError(String message) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: const TextStyle(color: Colors.redAccent),
      ),
    ),
  );

  static Map<String, int> _readProgress(Object? value) {
    if (value is! Map) return {};
    final progress = <String, int>{};
    value.forEach((key, rawValue) {
      if (rawValue is Map &&
          (key == 'quickSpotDailyCompletions' ||
              key == 'quickSpotReviewCompletions')) {
        progress[key.toString()] = rawValue.values
            .where((completion) => completion == true)
            .length;
        return;
      }
      final parsed = rawValue is num
          ? rawValue.toInt()
          : int.tryParse(rawValue?.toString() ?? '');
      if (parsed != null) progress[key.toString()] = parsed;
    });
    return progress;
  }

  static int _countAlerts(Object? value) {
    if (value is! Map) return 0;
    return value.values.whereType<Map>().length;
  }
}

class _BadgeDefinition {
  const _BadgeDefinition({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.progressKey,
    required this.target,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String progressKey;
  final int target;
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.unlocked, required this.total});

  final int unlocked;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.colorFF26364B, AppColors.colorFF1C2736],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.colorFF26364B),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.emoji_events_rounded,
            color: AppColors.colorFFFFC66D,
            size: 30,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$unlocked of $total badges unlocked',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 9),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: total == 0 ? 0 : unlocked / total,
                    minHeight: 8,
                    backgroundColor: AppColors.colorFF171624.withValues(
                      alpha: 0.9,
                    ),
                    valueColor: const AlwaysStoppedAnimation(
                      AppColors.colorFFFFC66D,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({
    required this.badge,
    required this.current,
    required this.unlocked,
  });

  final _BadgeDefinition badge;
  final int current;
  final bool unlocked;

  @override
  Widget build(BuildContext context) {
    final progress = (current / badge.target).clamp(0.0, 1.0);
    final foreground = unlocked ? badge.color : Colors.white38;
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 12),
      decoration: BoxDecoration(
        color: unlocked ? badge.color.withValues(alpha: 0.1) : Colors.white10,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: unlocked
              ? badge.color.withValues(alpha: 0.62)
              : Colors.white12,
        ),
        boxShadow: unlocked
            ? [
                BoxShadow(
                  color: badge.color.withValues(alpha: 0.12),
                  blurRadius: 14,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 66,
            height: 66,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: unlocked
                  ? badge.color.withValues(alpha: 0.16)
                  : Colors.black26,
              border: Border.all(
                color: unlocked
                    ? badge.color.withValues(alpha: 0.58)
                    : Colors.white12,
                width: 1.5,
              ),
            ),
            child: Icon(
              unlocked ? badge.icon : Icons.lock_rounded,
              color: foreground,
              size: 31,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            badge.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: unlocked ? Colors.white : Colors.white54,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: Text(
              badge.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 10,
                height: 1.3,
              ),
            ),
          ),
          const SizedBox(height: 5),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 5,
              backgroundColor: Colors.black26,
              valueColor: AlwaysStoppedAnimation(foreground),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            unlocked ? 'UNLOCKED' : '$current / ${badge.target}',
            style: TextStyle(
              color: foreground,
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    );
  }
}
