import 'package:net_aware/generated/l10n.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import '../System/app_colors.dart';
import '../System/offline_banner.dart';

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

  static List<_BadgeDefinition> get _badges => [
    // BLOCK / UNBLOCK
    _BadgeDefinition(
      title: S.current.firstLine,
      description: S.current.blockAnIpAddressFor,
      icon: Icons.shield_rounded,
      color: AppColors.colorFF69D6A8,
      progressKey: 'blockActions',
      target: 1,
    ),
    _BadgeDefinition(
      title: S.current.secondChance,
      description: S.current.unblockAnIpAddressFor,
      icon: Icons.lock_open_rounded,
      color: AppColors.colorFF79C8FF,
      progressKey: 'unblockActions',
      target: 1,
    ),

    _BadgeDefinition(
      title: S.current.steadyGuardian,
      description: S.current.complete10BlockOrUnblock,
      icon: Icons.security_rounded,
      color: AppColors.colorFFB49BFF,
      progressKey: 'actions',
      target: 10,
    ),
    _BadgeDefinition(
      title: S.current.cyberSentinel,
      description: S.current.complete50BlockOrUnblock,
      icon: Icons.policy_rounded,
      color: AppColors.colorFFFFC66D,
      progressKey: 'actions',
      target: 50,
    ),
    _BadgeDefinition(
      title: S.current.networkChampion,
      description: S.current.complete100BlockOrUnblock,
      icon: Icons.military_tech_rounded,
      color: AppColors.colorFFFF8A80,
      progressKey: 'actions',
      target: 100,
    ),
    _BadgeDefinition(
      title: S.current.networkProtector,
      description: S.current.complete200BlockOrUnblock,
      icon: Icons.health_and_safety_rounded,
      color: AppColors.colorFF8AA6FF,
      progressKey: 'actions',
      target: 200,
    ),
    _BadgeDefinition(
      title: S.current.guardianElite,
      description: S.current.complete500BlockOrUnblock,
      icon: Icons.shield_moon_rounded,
      color: AppColors.colorFFB388FF,
      progressKey: 'actions',
      target: 500,
    ),

    // THREAT ALERTS
    _BadgeDefinition(
      title: S.current.firstSignals,
      description: S.current.reach10CapturedAlerts,
      icon: Icons.find_in_page_rounded,
      color: AppColors.colorFF8BE0D0,
      progressKey: 'alerts',
      target: 10,
    ),
    _BadgeDefinition(
      title: S.current.signalSpotter,
      description: S.current.reach50CapturedAlerts,
      icon: Icons.notifications_active_rounded,
      color: AppColors.colorFF64B5F6,
      progressKey: 'alerts',
      target: 50,
    ),
    _BadgeDefinition(
      title: S.current.alertWatcher,
      description: S.current.reach100CapturedAlerts,
      icon: Icons.my_location_rounded,
      color: AppColors.colorFF9CCC65,
      progressKey: 'alerts',
      target: 100,
    ),
    _BadgeDefinition(
      title: S.current.threatTracker,
      description: S.current.reach500CapturedAlerts,
      icon: Icons.radar_rounded,
      color: AppColors.colorFFFFB74D,
      progressKey: 'alerts',
      target: 500,
    ),
    _BadgeDefinition(
      title: S.current.alertArchivist,
      description: S.current.reach1000CapturedAlerts,
      icon: Icons.inventory_2_rounded,
      color: AppColors.colorFF80CBC4,
      progressKey: 'alerts',
      target: 1000,
    ),

    // QUICK TEST (ANSWERED)
    _BadgeDefinition(
      title: S.current.curiousMind,
      description: S.current.answerYourFirstQuickTest,
      icon: Icons.lightbulb_rounded,
      color: AppColors.colorFFFFD54F,
      progressKey: 'quizAnswers',
      target: 1,
    ),
    _BadgeDefinition(
      title: S.current.quickLearner,
      description: S.current.answer5QuickTests,
      icon: Icons.menu_book_rounded,
      color: AppColors.colorFF80DEEA,
      progressKey: 'quizAnswers',
      target: 5,
    ),
    _BadgeDefinition(
      title: S.current.knowledgeSeeker,
      description: S.current.answer10QuickTests,
      icon: Icons.school_rounded,
      color: AppColors.colorFFCE93D8,
      progressKey: 'quizAnswers',
      target: 10,
    ),
    _BadgeDefinition(
      title: S.current.cyberScholar,
      description: S.current.answer25QuickTests,
      icon: Icons.workspace_premium_rounded,
      color: AppColors.colorFFFFAB91,
      progressKey: 'quizAnswers',
      target: 25,
    ),
    _BadgeDefinition(
      title: S.current.threatAuthority,
      description: S.current.answer50QuickTests,
      icon: Icons.auto_stories_rounded,
      color: AppColors.colorFFB39DDB,
      progressKey: 'quizAnswers',
      target: 50,
    ),
    _BadgeDefinition(
      title: S.current.quizWhiz,
      description: S.current.answer100QuickTests,
      icon: Icons.quiz_rounded,
      color: AppColors.colorFF78D9C0,
      progressKey: 'quizAnswers',
      target: 100,
    ),
    _BadgeDefinition(
      title: S.current.knowledgeLegend,
      description: S.current.answer500QuickTests,
      icon: Icons.local_library_rounded,
      color: AppColors.colorFFFF6B9C,
      progressKey: 'quizAnswers',
      target: 500,
    ),

    // SWIPE CARD GAME (CORRECT)
    _BadgeDefinition(
      title: S.current.sharpEye,
      description: S.current.answer10SwipeSafetyScenarios,
      icon: Icons.center_focus_strong_rounded,
      color: AppColors.colorFF84D1CA,
      progressKey: 'correctSwipes',
      target: 10,
    ),
    _BadgeDefinition(
      title: S.current.trustTracker,
      description: S.current.answer30SwipeSafetyScenarios,
      icon: Icons.fact_check_rounded,
      color: AppColors.colorFF90DCFC,
      progressKey: 'correctSwipes',
      target: 30,
    ),
    _BadgeDefinition(
      title: S.current.safetyExpert,
      description: S.current.answer50SwipeSafetyScenarios,
      icon: Icons.verified_user_rounded,
      color: AppColors.colorFFE8F2A0,
      progressKey: 'correctSwipes',
      target: 50,
    ),
    _BadgeDefinition(
      title: S.current.swipeChampion,
      description: S.current.answer100SwipeSafetyScenarios,
      icon: Icons.emoji_events_rounded,
      color: AppColors.colorFFFFA385,
      progressKey: 'correctSwipes',
      target: 100,
    ),
    _BadgeDefinition(
      title: S.current.precisionDefender,
      description: S.current.answer200SwipeSafetyScenarios,
      icon: Icons.gpp_good_rounded,
      color: AppColors.colorFFFFB179,
      progressKey: 'correctSwipes',
      target: 200,
    ),

    // SWIPE CARD GAME (ANSWERED)
    _BadgeDefinition(
      title: S.current.gettingStarted,
      description: S.current.swipe10SwipeSafetyScenarios,
      icon: Icons.swipe_rounded,
      color: AppColors.colorFFC4EB9B,
      progressKey: 'totalSwipes',
      target: 10,
    ),
    _BadgeDefinition(
      title: S.current.swipeRegular,
      description: S.current.swipe50SwipeSafetyScenarios,
      icon: Icons.touch_app_rounded,
      color: AppColors.colorFF8EE1E8,
      progressKey: 'totalSwipes',
      target: 50,
    ),
    _BadgeDefinition(
      title: S.current.swipeVeteran,
      description: S.current.swipe100SwipeSafetyScenarios,
      icon: Icons.stars_rounded,
      color: AppColors.colorFFD497DE,
      progressKey: 'totalSwipes',
      target: 100,
    ),
    _BadgeDefinition(
      title: S.current.swipeLegend,
      description: S.current.swipe500SwipeSafetyScenarios,
      icon: Icons.all_inclusive_rounded,
      color: AppColors.colorFFFFE47A,
      progressKey: 'totalSwipes',
      target: 500,
    ),
    _BadgeDefinition(
      title: S.current.swipeMaster,
      description: S.current.swipe1000SwipeSafetyScenarios,
      icon: Icons.bolt_rounded,
      color: AppColors.colorFF9BE1D0,
      progressKey: 'totalSwipes',
      target: 1000,
    ),

    // DECISION SPOT CHALLENGE (ANSWERED)
    _BadgeDefinition(
      title: S.current.decisionSpotStarter,
      description: S.current.finishTheDailyDecisionSpot,
      icon: Icons.control_point_rounded,
      color: AppColors.colorFF7986CB,
      progressKey: 'quickSpotDailyCompletions',
      target: 1,
    ),
    _BadgeDefinition(
      title: S.current.decisionSpotRegular,
      description: S.current.finishTheDailyDecisionSpot2,
      icon: Icons.track_changes_rounded,
      color: AppColors.colorFF82B883,
      progressKey: 'quickSpotDailyCompletions',
      target: 5,
    ),
    _BadgeDefinition(
      title: S.current.decisionSpotExpert,
      description: S.current.finishTheDailyDecisionSpot3,
      icon: Icons.psychology_rounded,
      color: AppColors.colorFFFFA285,
      progressKey: 'quickSpotDailyCompletions',
      target: 10,
    ),
    _BadgeDefinition(
      title: S.current.decisionSpotMaster,
      description: S.current.finishTheDailyDecisionSpot4,
      icon: Icons.leaderboard_rounded,
      color: AppColors.colorFF66ADA7,
      progressKey: 'quickSpotDailyCompletions',
      target: 50,
    ),
    _BadgeDefinition(
      title: S.current.decisionSpotLegend,
      description: S.current.finishTheDailyDecisionSpot5,
      icon: Icons.workspace_premium_rounded,
      color: AppColors.colorFF8295FF,
      progressKey: 'quickSpotDailyCompletions',
      target: 100,
    ),
    _BadgeDefinition(
      title: S.current.decisionSpotGrandmaster,
      description: S.current.finishTheDailyDecisionSpot6,
      icon: Icons.military_tech_rounded,
      color: AppColors.colorFF8AEFFF,
      progressKey: 'quickSpotDailyCompletions',
      target: 500,
    ),

    // DECISION SPOT CHALLENGE (REPLAY)
    _BadgeDefinition(
      title: S.current.reviewStarter,
      description: S.current.replayTheDecisionSpotQuestions,
      icon: Icons.replay_rounded,
      color: AppColors.colorFF76B4E8,
      progressKey: 'quickSpotReviewCompletions',
      target: 1,
    ),
    _BadgeDefinition(
      title: S.current.reviewRegular,
      description: S.current.replayTheDecisionSpotQuestions2,
      icon: Icons.repeat_rounded,
      color: AppColors.colorFFF5D86E,
      progressKey: 'quickSpotReviewCompletions',
      target: 5,
    ),
    _BadgeDefinition(
      title: S.current.reviewExpert,
      description: S.current.replayTheDecisionSpotQuestions3,
      icon: Icons.auto_awesome_rounded,
      color: AppColors.colorFFE0799C,
      progressKey: 'quickSpotReviewCompletions',
      target: 10,
    ),
    _BadgeDefinition(
      title: S.current.reviewVeteran,
      description: S.current.replayTheDecisionSpotQuestions4,
      icon: Icons.repeat_on_rounded,
      color: AppColors.colorFFAB75BA,
      progressKey: 'quickSpotReviewCompletions',
      target: 50,
    ),
    _BadgeDefinition(
      title: S.current.reviewLegend,
      description: S.current.replayTheDecisionSpotQuestions5,
      icon: Icons.history_rounded,
      color: AppColors.colorFFE8D376,
      progressKey: 'quickSpotReviewCompletions',
      target: 100,
    ),
    /*_BadgeDefinition(
      title: S.current.reviewMaster,
      description: S.of(context).replayTheDecisionSpotQuestions6,
      icon: Icons.auto_awesome_motion_rounded,
      color: AppColors.colorFFFFC400,
      progressKey: 'quickSpotReviewCompletions',
      target: 200,
    ),*/
  ];

  @override
  Widget build(BuildContext context) {
    if (OfflineStatusScope.isOfflineOf(context) ||
        OfflineStatusScope.isCheckingOf(context)) {
      return const OfflinePageMessage();
    }

    return StreamBuilder<DatabaseEvent>(
      stream: _swipeProgressRef.onValue,
      builder: (context, swipeSnapshot) {
        if (swipeSnapshot.hasError) {
          return _loadError(S.of(context).unableToLoadSwipeSafety);
        }
        if (swipeSnapshot.connectionState == ConnectionState.waiting) {
          return const OfflineStaggerLoader();
        }

        final swipeProgress = _readProgress(swipeSnapshot.data?.snapshot.value);
        final correctSwipes = swipeProgress['correctAnswers'] ?? 0;
        final totalSwipes =
            correctSwipes + (swipeProgress['incorrectAnswers'] ?? 0);

        return StreamBuilder<DatabaseEvent>(
          stream: _progressRef.onValue,
          builder: (context, progressSnapshot) {
            if (progressSnapshot.hasError) {
              return _loadError(S.of(context).unableToLoadBadgeProgress);
            }
            if (progressSnapshot.connectionState == ConnectionState.waiting) {
              return const OfflineStaggerLoader();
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
                  return _loadError(S.of(context).unableToLoadAlertCount);
                }
                if (alertsSnapshot.connectionState == ConnectionState.waiting) {
                  return const OfflineStaggerLoader();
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
                      Text(
                        S.current.earnedBadges,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 3),
                      Text(
                        S.current.earnBadgesAsYouGrow,
                        textAlign: TextAlign.justify,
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
                  S.of(context).badgesUnlocked(unlocked, total),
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
