import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../System/app_colors.dart';
import '../System/app_tooltip.dart';
import '../System/badge_progress.dart';
import '../System/daily_task_progress.dart';
import '../System/experience_progress.dart';
import '../System/knowledge_progress.dart';
import '../Subpages/swipe_game.dart';
import '../Subpages/threat_library.dart';
import '../System/threat_questions.dart';
import '../generated/l10n.dart';

import '../Subpages/ai_message.dart';

class LearnPage extends StatefulWidget {
  const LearnPage({super.key});

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  KnowledgeProgressSnapshot? _knowledgeProgress;
  int _learnedLessonCount = 0;
  int _level = 1;
  bool _isLoadingKnowledge = true;
  Object? _knowledgeLoadError;
  int _loadGeneration = 0;

  @override
  void initState() {
    super.initState();
    KnowledgeProgress.revision.addListener(_refreshKnowledgeStatus);
    ExperienceProgress.totalXp.addListener(_refreshKnowledgeStatus);
    _refreshKnowledgeStatus();
  }

  @override
  void dispose() {
    KnowledgeProgress.revision.removeListener(_refreshKnowledgeStatus);
    ExperienceProgress.totalXp.removeListener(_refreshKnowledgeStatus);
    super.dispose();
  }

  Future<void> _refreshKnowledgeStatus() async {
    final generation = ++_loadGeneration;
    try {
      final progressFuture = KnowledgeProgress.load();
      final learnedIdsFuture = KnowledgeProgress.loadLearnedLessonIds();
      await ExperienceProgress.load();
      final progress = await progressFuture;
      final learnedIds = await learnedIdsFuture;
      final knownLessonIds = threatLessonIds;
      if (!mounted || generation != _loadGeneration) return;
      setState(() {
        _knowledgeProgress = progress;
        _learnedLessonCount = learnedIds.intersection(knownLessonIds).length;
        _level = ExperienceProgress.levelForXp(
          ExperienceProgress.totalXp.value,
        );
        _isLoadingKnowledge = false;
        _knowledgeLoadError = null;
      });
    } catch (error) {
      if (!mounted || generation != _loadGeneration) return;
      setState(() {
        _isLoadingKnowledge = false;
        _knowledgeLoadError = error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 112),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).learnDigitalResilience,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 3),
          Text(
            S.of(context).buildYourSkillsToSpot,
            style: TextStyle(color: Colors.white60, fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 18),
          _buildKnowledgeStatus(),

          /*Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.colorFF21483B, AppColors.colorFF1E344B],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.school_rounded,
                  color: AppColors.colorFF78D9C0,
                  size: 28,
                ),
                SizedBox(height: 10),
                Text(
                  S.of(context).whatYouWillLearn,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 6),
                Text(
                  S.of(context).recognizeSocialengineeringTricksReadSn,
                  style: TextStyle(color: Colors.white70, height: 1.45),
                ),
              ],
            ),
          ),*/
          const SizedBox(height: 12),
          Divider(color: Colors.white.withValues(alpha: 0.3), height: 15),
          const SizedBox(height: 12),
          _ScamDetectionTrainingLauncher(
            onTap: () => _openScamDetectionTraining(context),
          ),
          const SizedBox(height: 12),
          _ThreatLibraryLauncher(onTap: () => _openThreatLibrary(context)),
          const SizedBox(height: 12),
          _SwipeSafetyGameLauncher(onTap: () => _openSwipeSafetyGame(context)),
          const SizedBox(height: 12),
          const _QuickSpotChallengeLauncher(),
          const SizedBox(height: 14),
          /*
          const _LearnSectionTitle(title: S.of(context).yourLearningPath),
          const SizedBox(height: 8),
          _LearnLesson(
            icon: Icons.message_rounded,
            color: AppColors.colorFFFFB547,
            title: S.of(context).spotScamMessages,
            subtitle: 'Look for pressure, impersonation, and suspicious links',
            content:
                'Scam messages often create urgency (“act now”), threaten account closure, offer unexpected rewards, or ask for passwords and one-time codes. Check the sender and destination independently. Do not open an unexpected link; use the official app or a trusted contact method instead.',
          ),
          _LearnLesson(
            icon: Icons.radar_rounded,
            color: AppColors.colorFF78D9C0,
            title: S.of(context).understandSnortAlerts,
            subtitle:
                'An alert is a signal to assess—not a verdict about a person',
            content:
                'This project groups detected activity into three tiers: Tier 1 records lower-severity reconnaissance such as port probing; Tier 2 highlights patterns such as text-based scams; Tier 3 represents higher-severity activity such as flooding, where the IPS may block traffic. Read the alert details and blocked status together.',
          ),
          _LearnLesson(
            icon: Icons.shield_rounded,
            color: AppColors.colorFF8AA6FF,
            title: S.of(context).respondWithoutPanic,
            subtitle: 'Pause, verify, protect, and report',
            content:
                'Pause before replying or clicking. Verify claims through a known official channel. If you shared a password, change it from the official site and enable multi-factor authentication. Tell a trusted adult, school contact, or service provider, and report the message using the platform\'s reporting tools.',
          ),
          _LearnLesson(
            icon: Icons.science_rounded,
            color: AppColors.colorFFC68CFF,
            title: S.of(context).learnSafelyInTheLab,
            subtitle: 'Practice detection and prevention responsibly',
            content:
                'Use only the project\'s authorized test environment and sample traffic. Review how Snort rules detect events and how the dashboard communicates them. Never scan, flood, or test systems, networks, or accounts unless you have explicit permission.',
          ),
          const SizedBox(height: 18),
          const _LearnSectionTitle(title: S.of(context).quickPractice),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.colorFF1F1E31,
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
          const _LearnSectionTitle(title: S.of(context).howThisPlatformHelps),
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
                color: AppColors.colorFF8AA6FF,
              ),
            ],
          ),*/
        ],
      ),
    );
  }

  Widget _buildKnowledgeStatus() {
    if (_isLoadingKnowledge) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(18),
          child: CircularProgressIndicator(color: AppColors.colorFFB9C3FF),
        ),
      );
    }
    if (_knowledgeLoadError != null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.colorFF25220F,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.colorFFFFB547.withValues(alpha: 0.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              S.of(context).couldNotLoadYourKnowledge,
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              '$_knowledgeLoadError',
              style: const TextStyle(color: Colors.white60, fontSize: 11),
            ),
            TextButton(
              onPressed: () {
                setState(() => _isLoadingKnowledge = true);
                _refreshKnowledgeStatus();
              },
              child: Text(S.of(context).tryAgain),
            ),
          ],
        ),
      );
    }
    final progress = _knowledgeProgress;
    if (progress == null) return const SizedBox.shrink();
    final totalLessons = threatLessonCount;
    return _KnowledgeStatusCard(
      progress: progress,
      learnedLessons: _learnedLessonCount,
      totalLessons: totalLessons,
      level: _level,
    );
  }

  Future<void> _openThreatLibrary(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const ThreatLearningLibrary(),
    );
    await _refreshKnowledgeStatus();
  }

  Future<void> _openSwipeSafetyGame(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const SwipeSafetyGame(),
    );
    await _refreshKnowledgeStatus();
  }

  Future<void> _openScamDetectionTraining(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.94,
        minChildSize: 0.5,
        maxChildSize: 0.96,
        builder: (context, scrollController) => ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
          child: ScamRiskCheckerScreen(scrollController: scrollController),
        ),
      ),
    );
  }
}

IconData _rankIconFor(int rankNumber) => switch (rankNumber) {
  1 => Icons.cruelty_free_rounded,
  2 => Icons.extension_rounded,
  3 => Icons.bug_report_rounded,
  4 => Icons.local_police_rounded,
  5 => Icons.spa_rounded,
  _ => Icons.castle_rounded,
};

String _formatCalculationNumber(num value) {
  if (value == value.roundToDouble()) return value.toInt().toString();
  return value
      .toStringAsFixed(2)
      .replaceFirst(RegExp(r'0+$'), '')
      .replaceFirst(RegExp(r'\.$'), '');
}

String _activityCalculationTooltip(
  KnowledgeAnswerStats stats, {
  required double percentage,
  required bool includePartialCredit,
}) {
  final creditedAnswers =
      stats.correct + (includePartialCredit ? stats.partial * 0.5 : 0);
  final adjustment = 100 * (1 - (stats.total / 200).clamp(0.0, 1.0));
  final adjustedAttempts = stats.total + adjustment;
  final partialCreditNote = includePartialCredit
      ? '\n\nPartial answers count as half credit.'
      : '';
  return '${_formatCalculationNumber(creditedAnswers)} ÷ '
      '${_formatCalculationNumber(adjustedAttempts)} × 100 = '
      '${_formatCalculationNumber(percentage)}%$partialCreditNote';
}

class _KnowledgeStatusCard extends StatelessWidget {
  const _KnowledgeStatusCard({
    required this.progress,
    required this.learnedLessons,
    required this.totalLessons,
    required this.level,
  });

  final KnowledgeProgressSnapshot progress;
  final int learnedLessons;
  final int totalLessons;
  final int level;

  void _openRankOverview(BuildContext context, KnowledgeRank rank) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _RankOverviewPage(currentRank: rank, score: rankScore),
      ),
    );
  }

  int get rankScore => progress.score(
    learnedLessons: learnedLessons,
    totalLessons: totalLessons,
    level: level,
  );

  @override
  Widget build(BuildContext context) {
    final score = rankScore;
    // final score = 75;
    final rank = KnowledgeRank.fromPercentage(score);
    final color = AppColors.rankColorFor(rank.number);
    final nextRank = rank.nextRank;
    final lessonPercentage = totalLessons == 0
        ? 0.0
        : (learnedLessons / totalLessons * 100).clamp(0.0, 100.0).toDouble();
    final levelPercentage = level.clamp(0, 100).toInt();
    final swipePercentage = progress.swipeGame.percentage();
    final decisionSpotPercentage = progress.quickSpot.percentage(
      includePartialCredit: true,
    );
    final quickTestPercentage = progress.quickLearning.percentage();
    final formatPercent = _formatCalculationNumber;
    final lessonTooltip = totalLessons == 0
        ? 'No lessons are available, so this part contributes 0%.'
        : '$learnedLessons ÷ $totalLessons × 100 = '
              '${formatPercent(lessonPercentage)}%';
    final swipeTooltip = _activityCalculationTooltip(
      progress.swipeGame,
      percentage: swipePercentage,
      includePartialCredit: false,
    );
    final decisionSpotTooltip = _activityCalculationTooltip(
      progress.quickSpot,
      percentage: decisionSpotPercentage,
      includePartialCredit: true,
    );
    final quickTestTooltip = _activityCalculationTooltip(
      progress.quickLearning,
      percentage: quickTestPercentage,
      includePartialCredit: false,
    );
    final experienceTooltip = S
        .of(context)
        .experienceLevelTooltip(level, levelPercentage);
    final breakdownRows = <_KnowledgeBreakdownRow>[
      _KnowledgeBreakdownRow(
        label: S.of(context).threatLibrary,
        detail: S.of(context).lessonCountDetail(learnedLessons, totalLessons),
        percent: lessonPercentage.round(),
        color: color,
        tooltip: lessonTooltip,
      ),
      _KnowledgeBreakdownRow(
        label: S.of(context).swipeCardGame,
        detail: _statsDetail(context, progress.swipeGame),
        percent: swipePercentage.round(),
        color: color,
        tooltip: swipeTooltip,
      ),
      _KnowledgeBreakdownRow(
        label: S.of(context).decisionSpotChallenge,
        detail: _statsDetail(context, progress.quickSpot),
        percent: decisionSpotPercentage.round(),
        color: color,
        tooltip: decisionSpotTooltip,
      ),
      _KnowledgeBreakdownRow(
        label: S.of(context).quickTest,
        detail: _statsDetail(context, progress.quickLearning),
        percent: quickTestPercentage.round(),
        color: color,
        tooltip: quickTestTooltip,
      ),
      _KnowledgeBreakdownRow(
        label: S.of(context).experienceLevel,
        detail: level > 100
            ? S.of(context).experienceLevelCapped(level)
            : S.of(context).experienceLevelOf100(level),
        percent: levelPercentage,
        color: color,
        tooltip: experienceTooltip,
      ),
    ];
    final scoreFormula =
        '(${[formatPercent(lessonPercentage.round()), formatPercent(swipePercentage.round()), formatPercent(decisionSpotPercentage.round()), formatPercent(quickTestPercentage.round()), '$levelPercentage'].join('% + ')}%) ÷ 5 = $score%';
    final scoreTooltip = scoreFormula;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color.withValues(alpha: 0.25), color.withValues(alpha: 0.1)],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        /*boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.13),
            blurRadius: 24,
            offset: const Offset(0, 9),
          ),
        ],*/
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(17, 16, 17, 15),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              AppTooltip(
                                message:
                                    'View all ranks and their score ranges.',
                                child: IconButton(
                                  onPressed: () =>
                                      _openRankOverview(context, rank),
                                  style: IconButton.styleFrom(
                                    fixedSize: const Size(48, 48),
                                    padding: EdgeInsets.zero,
                                    foregroundColor: color,
                                    backgroundColor: color,
                                    shape: CircleBorder(
                                      side: BorderSide(
                                        color: color.withValues(alpha: 0.6),
                                      ),
                                    ),
                                  ),
                                  icon: Icon(
                                    _rankIconFor(rank.number),
                                    color: AppColors.colorFF1F1E31.withValues(
                                      alpha: 0.8,
                                    ),
                                    size: 28,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 11),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      S.of(context).yourRank,
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                    // const SizedBox(height: 7),
                                    Text(
                                      rank.displayName,
                                      style: TextStyle(
                                        color: color,
                                        fontSize: 21,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: Text(
                              rank.description,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.justify,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                                height: 1.25,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 14),
                    SizedBox(
                      width: 88,
                      height: 88,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox.expand(
                            child: CircularProgressIndicator(
                              value: score / 100,
                              strokeWidth: 9,
                              strokeCap: StrokeCap.round,
                              backgroundColor: color.withValues(alpha: 0.18),
                              valueColor: AlwaysStoppedAnimation<Color>(color),
                            ),
                          ),
                          Text(
                            '$score%',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Divider(color: Colors.white.withValues(alpha: 0.55)),
                const SizedBox(height: 7),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        S.of(context).toReachNextRank,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (nextRank == null)
                      Text(
                        S.of(context).maxRank,
                        style: TextStyle(
                          color: color,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: rank.progressToNext(score),
                    minHeight: 9,
                    backgroundColor: color.withValues(alpha: 0.18),
                    valueColor: AlwaysStoppedAnimation<Color>(color),
                  ),
                ),
                const SizedBox(height: 7),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${rank.displayName} · ${rank.minimumPercentage}%',
                        style: TextStyle(
                          color: color,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Text(
                      '${nextRank?.displayName ?? 'Highest rank'} · '
                      '${nextRank?.minimumPercentage ?? rank.band.maximumPercentage}%',
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
            child: Theme(
              data: Theme.of(context).copyWith(
                dividerColor: Colors.transparent,
                colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: Colors.white,
                  onSurface: Colors.white,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: color.withValues(alpha: 0.3)),

                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withValues(alpha: 0.2),
                      color.withValues(alpha: 0.1),
                    ],
                  ),
                ),
                child: ExpansionTile(
                  key: const ValueKey('knowledge-breakdown'),
                  tilePadding: const EdgeInsets.symmetric(horizontal: 13),
                  childrenPadding: const EdgeInsets.fromLTRB(13, 0, 13, 13),
                  collapsedShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  backgroundColor: Colors.transparent,
                  collapsedBackgroundColor: Colors.transparent,
                  leading: Container(
                    width: 39,
                    height: 39,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.2),

                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.calculate_rounded,
                      color: color,
                      size: 21,
                    ),
                  ),
                  title: Text(
                    S.of(context).scoreCalculation,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(
                    S.of(context).fiveEqualPartsOfYour,
                    style: TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(13, 12, 13, 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,

                          colors: [
                            AppColors.colorFF1F1E31.withValues(alpha: 0.4),
                            AppColors.colorFF1F1E31.withValues(alpha: 0.6),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: color.withValues(alpha: 0.22),
                        ),
                      ),
                      child: Column(
                        children: [
                          for (
                            var index = 0;
                            index < breakdownRows.length;
                            index++
                          ) ...[
                            breakdownRows[index],
                            if (index < breakdownRows.length - 1)
                              Divider(
                                color: Colors.white.withValues(alpha: 0.3),
                                height: 15,
                              ),
                          ],
                          Divider(
                            color: Colors.white.withValues(alpha: 0.3),
                            height: 15,
                          ),
                          const SizedBox(height: 8),
                          AppTooltip(
                            message: scoreTooltip,
                            triggerMode: TooltipTriggerMode.longPress,
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    S.of(context).totalScore,
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                                Text(
                                  '$score%',
                                  style: TextStyle(
                                    color: color,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _statsDetail(BuildContext context, KnowledgeAnswerStats stats) {
    if (stats.total == 0) return S.of(context).notPlayedYet;
    final partialDetail = stats.partial == 0
        ? ''
        : S.of(context).partialAnswerCount(stats.partial);
    return stats.partial == 0
        ? S.of(context).statsDetailWithoutPartial(stats.correct, stats.total)
        : S
              .of(context)
              .statsDetailWithPartial(
                stats.correct,
                partialDetail,
                stats.total,
              );
  }
}

/*
class _RankOverviewPage extends StatelessWidget {
  const _RankOverviewPage({required this.currentRank, required this.score});

  final KnowledgeRank currentRank;
  final int score;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.colorFF17171C,
    appBar: AppBar(
      backgroundColor: AppColors.colorFF17171C,
      foregroundColor: Colors.white,
      centerTitle: true,
      title: Text(S.of(context).rank,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
      leading: AppTooltip(
        message: 'Close the rank list.',
        child: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
    ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 24),
        children: [
          Text(S.of(context).allRanks,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 5),
          Text(S.of(context).yourPercentageSetsYourRank,
            style: TextStyle(color: Colors.white60, fontSize: 12),
          ),
          const SizedBox(height: 18),
          for (final band in KnowledgeRank.bands)
            _RankBandCard(band: band, currentRank: currentRank, score: score),
        ],
      ),
    ),
  );
}

class _RankBandCard extends StatelessWidget {
  const _RankBandCard({
    required this.band,
    required this.currentRank,
    required this.score,
  });

  final KnowledgeRankBand band;
  final KnowledgeRank currentRank;
  final int score;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.rankColorFor(band.number);
    final isCurrent = currentRank.number == band.number;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(AppColors.colorFF242338, color, isCurrent ? 0.3 : 0.2)!,
            Color.lerp(AppColors.colorFF202033, color, isCurrent ? 0.2 : 0.1)!,
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: color.withValues(alpha: isCurrent ? 0.4 : 0.4),
          width: isCurrent ? 1.5 : 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(_rankIconFor(band.number), color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        band.hasSublevels
                            ? '${band.name} (I/II/III)'
                            : band.name,
                        style: TextStyle(
                          color: color,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        const SizedBox(height: 3),
                        if (isCurrent)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: color.withValues(alpha: 0.7),
                              ),
                            ),
                            child: Text(
                              S.of(context).currentRank,
                              style: TextStyle(
                                letterSpacing: 0.7,
                                color: color,
                                fontSize: 8,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            /*child: Text(
                          'CURRENT ${currentRank.displayName}',
                          style: TextStyle(
                            color: color,
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                          ),
                        ),*/
                          ),
                        const SizedBox(height: 5),
                        if (isCurrent) ...[
                          Text(
                            'Your score: $score%',
                            style: TextStyle(
                              color: color,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                if (!isCurrent) ...[const SizedBox(height: 15)],
                Text(
                  band.fullName,
                  style: TextStyle(
                    color: color.withValues(alpha: 0.9),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  band.description,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 10,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  band.sublevelRanges,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 10,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
*/

class _RankOverviewPage extends StatelessWidget {
  const _RankOverviewPage({required this.currentRank, required this.score});

  final KnowledgeRank currentRank;
  final int score;

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: AppColors.colorFF17171C,
    appBar: AppBar(
      backgroundColor: AppColors.colorFF17171C,
      foregroundColor: Colors.white,
      centerTitle: true,
      title: Text(
        S.of(context).rankPath,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
      ),
      leading: AppTooltip(
        message: 'Close the rank list.',
        child: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.close_rounded),
        ),
      ),
    ),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.lerp(
                    AppColors.rankColorFor(
                      currentRank.number,
                    ).withValues(alpha: 0.7),
                    AppColors.colorFF202033.withValues(alpha: 0.8),
                    0.7,
                  )!,
                  AppColors.colorFF202033.withValues(alpha: 0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: AppColors.rankColorFor(
                  currentRank.number,
                ).withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: AppColors.rankColorFor(
                      currentRank.number,
                    ).withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _rankIconFor(currentRank.number),
                    color: AppColors.rankColorFor(currentRank.number),
                    size: 28,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).yourCurrentRank,
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        currentRank.displayName,
                        style: TextStyle(
                          color: AppColors.rankColorFor(currentRank.number),
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        currentRank.fullName,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.colorFF17171C.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    '$score%',
                    style: TextStyle(
                      color: AppColors.rankColorFor(currentRank.number),
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Divider(
            color: Colors.white.withValues(alpha: 0.2),
            thickness: 1.5,
            height: 30,
          ),
          const SizedBox(height: 9),
          Text(
            S.of(context).allRanks2,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            S.of(context).buildYourScoreToUnlock,
            style: TextStyle(color: Colors.white60, fontSize: 12),
          ),
          const SizedBox(height: 14),
          for (final band in KnowledgeRank.bands)
            _RankBandCard(band: band, currentRank: currentRank, score: score),
        ],
      ),
    ),
  );
}

class _RankBandCard extends StatefulWidget {
  const _RankBandCard({
    required this.band,
    required this.currentRank,
    required this.score,
  });

  final KnowledgeRankBand band;
  final KnowledgeRank currentRank;
  final int score;

  @override
  State<_RankBandCard> createState() => _RankBandCardState();
}

class _RankBandCardState extends State<_RankBandCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pressController;
  late final Animation<double> _pressScale;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    _pressScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 0.99,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.99,
          end: 1.01,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.01,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 1,
      ),
    ]).animate(_pressController);
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final band = widget.band;
    final currentRank = widget.currentRank;
    final score = widget.score;
    final color = AppColors.rankColorFor(band.number);
    final isCurrent = currentRank.number == band.number;
    final isCompleted = score > band.maximumPercentage;
    final status = isCurrent
        ? S.of(context).rankStatusCurrent
        : isCompleted
        ? S.of(context).rankStatusCompleted
        : S.of(context).rankStatusLocked;
    final statusIcon = isCurrent
        ? Icons.my_location_rounded
        : isCompleted
        ? Icons.check_rounded
        : Icons.lock_outline_rounded;
    final statusColor = isCurrent
        ? color
        : isCompleted
        ? color
        : AppColors.colorFFDFDFDF;
    final sublevelRanges = band.sublevelRanges.split(', ');

    return Semantics(
      button: true,
      label: '${band.fullName}, $status',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _pressController.forward(from: 0),
        child: ScaleTransition(
          scale: _pressScale,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 15),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.colorFF202033,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: color.withValues(alpha: isCurrent ? 0.75 : 0.25),
                  width: isCurrent ? 1.5 : 1,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.lerp(
                      color.withValues(alpha: isCurrent ? 0.9 : 0.4),

                      AppColors.colorFF202033,
                      0.85,
                    )!,

                    AppColors.colorFF202033,
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.16),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _rankIconFor(band.number),
                          color: color,
                          size: 23,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              band.name,
                              style: TextStyle(
                                color: color,
                                fontSize: 16,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              band.fullName,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.13),

                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: statusColor.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(statusIcon, color: statusColor, size: 12),
                            const SizedBox(width: 4),
                            Text(
                              status,
                              style: TextStyle(
                                color: statusColor,
                                fontSize: 9,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    band.description,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: [
                      for (final range in sublevelRanges)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.colorFF17171C.withValues(
                              alpha: 0.55,
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            range,
                            style: TextStyle(
                              color: color.withValues(alpha: 0.95),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _KnowledgeBreakdownRow extends StatelessWidget {
  const _KnowledgeBreakdownRow({
    required this.label,
    required this.detail,
    required this.percent,
    required this.color,
    required this.tooltip,
  });

  final String label;
  final String detail;
  final int percent;
  final Color color;
  final String tooltip;

  @override
  Widget build(BuildContext context) => AppTooltip(
    message: tooltip,
    triggerMode: TooltipTriggerMode.longPress,
    child: Padding(
      padding: const EdgeInsets.only(top: 7, bottom: 7),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  detail,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
          Text(
            '$percent%',
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          // const SizedBox(width: 8),
        ],
      ),
    ),
  );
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
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.colorFF35305D, AppColors.colorFF24243A],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.colorFFB9A2FF.withValues(alpha: 0.3),
          ),

          /*boxShadow: [
            BoxShadow(
              color: AppColors.colorFFC68CFF.withValues(alpha: 0.10),
              blurRadius: 10,
              offset: const Offset(0, 7),
            ),
          ],*/
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.colorFFB9A2FF.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: AppColors.colorFFB9A2FF,
                size: 25,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).threatLibrary,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 4),
                  Text(
                    S.of(context).learnAll6ThreatsGrouped,
                    style: TextStyle(color: Colors.white60, fontSize: 12),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: Colors.white60,
            ),
          ],
        ),
      ),
    ),
  );
}

class _SwipeSafetyGameLauncher extends StatelessWidget {
  const _SwipeSafetyGameLauncher({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.tierColors[1].withValues(alpha: 0.3),
              AppColors.tierColors[1].withValues(alpha: 0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.tierColors[1].withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.tierColors[1].withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.swipe_rounded,
                color: AppColors.tierColors[1],
                size: 25,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).swipeCardGame,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 3),
                  Text(
                    S.of(context).sort6ScenariosSafeOr,
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: Colors.white60,
            ),
          ],
        ),
      ),
    ),
  );
}
/*
class _ScamDetectionTrainingLauncher extends StatelessWidget {
  const _ScamDetectionTrainingLauncher({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.colorFF526DDA.withValues(alpha: 0.28),
              AppColors.colorFF526DDA.withValues(alpha: 0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.colorFF8AA6FF.withValues(alpha: 0.32),
          ),
        ),
        child: const Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0x248AA6FF),
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  Icons.psychology_alt_rounded,
                  color: AppColors.colorFF8AA6FF,
                  size: 25,
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).scamSignalLab,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 3),
                  Text(
                    S.of(context).practiceWithPhishingDeepfakesAnd,
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: Colors.white60,
            ),
          ],
        ),
      ),
    ),
  );
}*/

class _ScamDetectionTrainingLauncher extends StatelessWidget {
  const _ScamDetectionTrainingLauncher({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Ink(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.colorFF64B5F6.withValues(alpha: 0.28),
              AppColors.colorFF64B5F6.withValues(alpha: 0.1),
            ],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.colorFF64B5F6.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0x2464B5F6),
                borderRadius: BorderRadius.all(Radius.circular(14)),
              ),
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: AppColors.colorFF64B5F6,
                  size: 25,
                ),
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    S.of(context).scamSignalLab,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 3),
                  Text(
                    S.of(context).analyzeSuspiciousMessagesAndLinks,
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: AppColors.colorFF64B5F6,
            ),
          ],
        ),
      ),
    ),
  );
}

class _QuickSpotChallengeLauncher extends StatefulWidget {
  const _QuickSpotChallengeLauncher();

  @override
  State<_QuickSpotChallengeLauncher> createState() =>
      _QuickSpotChallengeLauncherState();
}

class _QuickSpotChallengeLauncherState
    extends State<_QuickSpotChallengeLauncher> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.colorFF151A25,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFFF6B9C.withValues(alpha: 0.5),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: Column(
          children: [
            InkWell(
              borderRadius: _isExpanded
                  ? const BorderRadius.vertical(top: Radius.circular(20))
                  : BorderRadius.circular(20),
              onTap: () => setState(() => _isExpanded = !_isExpanded),
              child: Ink(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      AppColors.colorFFFF6B9C.withValues(alpha: 0.3),
                      AppColors.colorFFFF6B9C.withValues(alpha: 0.1),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: _isExpanded
                      ? const BorderRadius.vertical(top: Radius.circular(20))
                      : BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 15,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.colorFFFF6B9C.withValues(
                            alpha: 0.16,
                          ),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.visibility_rounded,
                          color: AppColors.colorFFFF6B9C,
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).decisionSpotChallenge,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              S.of(context).practiceSpottingThreatsIn3,
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                      ),
                      AnimatedRotation(
                        turns: _isExpanded ? 0.25 : 0,
                        duration: const Duration(milliseconds: 180),
                        child: const Icon(
                          Icons.chevron_right_rounded,
                          color: Colors.white60,
                          size: 25,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: Offstage(
                offstage: !_isExpanded,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.topRight,
                      colors: [
                        AppColors.colorFFFF6B9C.withValues(alpha: 0.3),
                        AppColors.colorFFFF6B9C.withValues(alpha: 0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(20),
                    ),
                  ),
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: const _QuickSpotChallenge(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeSafetyGame extends StatefulWidget {
  const _SwipeSafetyGame();

  @override
  State<_SwipeSafetyGame> createState() => _SwipeSafetyGameState();
}

class _SwipeSafetyGameState extends State<_SwipeSafetyGame> {
  late List<SwipeSafetyCard> _cards;
  final List<bool> _answers = [];
  final Random _random = Random();
  int _currentIndex = 0;
  double _dragOffset = 0;
  bool _roundComplete = false;

  @override
  void initState() {
    super.initState();
    _cards = SwipeSafetyGameBank.shuffledRound(_random);
  }

  SwipeSafetyCard get _currentCard => _cards[_currentIndex];

  void _recordAnswer(bool isSuspicious) {
    if (_answers.length > _currentIndex) return;
    setState(() {
      _answers.add(isSuspicious);
      _dragOffset = 0;
    });
  }

  void _handleDragEnd(DragEndDetails details) {
    if (_answers.length > _currentIndex) return;
    final velocity = details.primaryVelocity ?? 0;
    if (_dragOffset.abs() >= 70) {
      _recordAnswer(_dragOffset > 0);
    } else if (velocity.abs() >= 280) {
      _recordAnswer(velocity > 0);
    } else {
      setState(() => _dragOffset = 0);
    }
  }

  void _nextCard() {
    setState(() {
      if (_currentIndex == _cards.length - 1) {
        _roundComplete = true;
      } else {
        _currentIndex++;
      }
      _dragOffset = 0;
    });
  }

  void _restart() {
    setState(() {
      _cards = SwipeSafetyGameBank.shuffledRound(_random);
      _answers.clear();
      _currentIndex = 0;
      _dragOffset = 0;
      _roundComplete = false;
    });
  }

  int get _correctCount => _answers.indexed
      .where((entry) => entry.$2 == _cards[entry.$1].isSuspicious)
      .length;

  (IconData, Color) _threatVisuals(String threatType) {
    if (threatType == S.current.deviceScanning2) {
      return (Icons.devices_rounded, AppColors.colorFF78D9C0);
    }
    if (threatType == S.current.portScanning2) {
      return (Icons.radar_rounded, AppColors.colorFF78D9C0);
    }
    if (threatType == S.current.phishingScamLink2) {
      return (Icons.phishing_rounded, AppColors.colorFFFF80AB);
    }
    if (threatType == S.current.textbasedScam2) {
      return (Icons.sms_rounded, AppColors.colorFFFF80AB);
    }
    if (threatType == S.current.dosAttack2) {
      return (Icons.speed_rounded, AppColors.colorFFFF7185);
    }
    if (threatType == S.current.passwordGuessingAttack2) {
      return (Icons.password_rounded, AppColors.colorFFFFC857);
    }
    return (Icons.visibility_rounded, AppColors.colorFFFFC857);
  }

  @override
  Widget build(BuildContext context) {
    final isComplete = _roundComplete;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.88,
      minChildSize: 0.65,
      maxChildSize: 0.96,
      builder: (context, scrollController) => Container(
        decoration: const BoxDecoration(
          color: AppColors.colorFF1F1E31,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SafeArea(
          top: false,
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      S.of(context).swipeCardGame,
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    tooltip: S.of(context).closeGame,
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                isComplete
                    ? S.of(context).roundComplete2
                    : S
                          .of(context)
                          .cardProgress(_currentIndex + 1, _cards.length),
                style: const TextStyle(color: Colors.white60, fontSize: 13),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (_answers.length / _cards.length),
                  minHeight: 6,
                  backgroundColor: Colors.white12,
                  color: AppColors.colorFFB9A2FF,
                ),
              ),
              const SizedBox(height: 18),
              if (!isComplete) _buildScenarioCard(),
              if (isComplete) _buildCompletionCard(),
              if (!isComplete && _answers.length > _currentIndex) ...[
                const SizedBox(height: 14),
                _buildFeedback(),
                const SizedBox(height: 12),
                _actionButton(
                  label: _currentIndex == _cards.length - 1
                      ? S.of(context).seeMyScore
                      : S.of(context).nextCard,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: _nextCard,
                ),
              ] else if (!isComplete) ...[
                const SizedBox(height: 14),
                Text(
                  S.of(context).swipeLeftForSafeOr,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _answerButton(
                        label: S.of(context).safe2,
                        icon: Icons.check_circle_outline_rounded,
                        color: AppColors.colorFF78D9A8,
                        onPressed: () => _recordAnswer(false),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _answerButton(
                        label: S.of(context).suspicious2,
                        icon: Icons.warning_amber_rounded,
                        color: AppColors.colorFFFF7185,
                        onPressed: () => _recordAnswer(true),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScenarioCard() {
    final card = _currentCard;
    final visuals = _threatVisuals(card.threatType);
    final answerRecorded = _answers.length > _currentIndex;
    final directionColor = _dragOffset > 20
        ? AppColors.colorFFFF7185
        : _dragOffset < -20
        ? AppColors.colorFF78D9A8
        : visuals.$2;

    return GestureDetector(
      onHorizontalDragUpdate: answerRecorded
          ? null
          : (details) => setState(() => _dragOffset += details.delta.dx),
      onHorizontalDragEnd: answerRecorded ? null : _handleDragEnd,
      child: AnimatedContainer(
        key: const ValueKey('swipe-scenario-card'),
        duration: const Duration(milliseconds: 180),
        transform: Matrix4.identity()
          ..translate(_dragOffset.clamp(-90, 90).toDouble())
          ..rotateZ(_dragOffset.clamp(-90, 90) * 0.0015),
        transformAlignment: Alignment.center,
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              directionColor.withValues(alpha: 0.2),
              AppColors.colorFF25243A,
            ],
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: directionColor.withValues(alpha: 0.8),
            width: 1.4,
          ),
          boxShadow: [
            BoxShadow(
              color: directionColor.withValues(alpha: 0.12),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    card.threatType.toUpperCase(),
                    style: TextStyle(
                      color: visuals.$2,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
                if (_dragOffset.abs() > 28)
                  Text(
                    _dragOffset > 0
                        ? S.of(context).suspicious
                        : S.of(context).safe,
                    style: TextStyle(
                      color: directionColor,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            Center(
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  color: visuals.$2.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Icon(visuals.$1, size: 52, color: visuals.$2),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              card.context,
              style: const TextStyle(
                color: Colors.white60,
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '“${card.message}”',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                height: 1.45,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.arrow_back_rounded, color: Colors.white38, size: 15),
                SizedBox(width: 4),
                Text(
                  S.of(context).safe,
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Spacer(),
                Text(
                  S.of(context).suspicious,
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white38,
                  size: 15,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeedback() {
    final card = _currentCard;
    final selectedSuspicious = _answers[_currentIndex];
    final isCorrect = selectedSuspicious == card.isSuspicious;
    final color = isCorrect ? AppColors.colorFF78D9A8 : AppColors.colorFFFFC857;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isCorrect
                    ? Icons.check_circle_rounded
                    : Icons.lightbulb_rounded,
                color: color,
                size: 19,
              ),
              const SizedBox(width: 8),
              Text(
                isCorrect
                    ? S.of(context).goodCall
                    : S.of(context).hereIsTheSaferRead,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Text(
            card.explanation,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            S.of(context).tryThis(card.recommendedAction),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              height: 1.4,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletionCard() => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [AppColors.colorFF34305A, AppColors.colorFF23243B],
      ),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: AppColors.colorFFB9A2FF.withValues(alpha: 0.45),
      ),
    ),
    child: Column(
      children: [
        const Icon(
          Icons.celebration_rounded,
          color: AppColors.colorFFFFC857,
          size: 42,
        ),
        const SizedBox(height: 12),
        Text(
          S.of(context).roundComplete,
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(
          S.of(context).correctAnswersSummary(_correctCount, _cards.length),
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        const SizedBox(height: 8),
        Text(
          S.of(context).rememberPauseCheckTheSource,
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white54, fontSize: 12, height: 1.4),
        ),
        const SizedBox(height: 18),
        _actionButton(
          label: S.of(context).playAgain,
          icon: Icons.replay_rounded,
          onPressed: _restart,
        ),
      ],
    ),
  );

  Widget _answerButton({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onPressed,
  }) => OutlinedButton.icon(
    onPressed: onPressed,
    icon: Icon(icon, size: 18),
    label: Text(label),
    style: OutlinedButton.styleFrom(
      foregroundColor: color,
      side: BorderSide(color: color.withValues(alpha: 0.7)),
      minimumSize: const Size.fromHeight(46),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
  );

  Widget _actionButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) => SizedBox(
    width: double.infinity,
    height: 48,
    child: ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.colorFF7863C8,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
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
          if (_dailyComplete) {
            try {
              await DailyTaskProgress.completeQuickSpotChallenge();
            } catch (error) {
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      S.of(context).dailyProgressSaveFailed(error.toString()),
                    ),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            }
          }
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
        _error = S.of(context).challengeLoadFailed(error.toString());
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
    final result = _experienceResultFor(
      _choicesAt(_dailyIndex)[answerIndex].level,
    );
    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.quickSpot,
        answerId: 'quickspot:daily:$_today:$_dailyIndex',
        result: result,
      );
      await ExperienceProgress.recordAnswer(
        answerId: 'quickspot:daily:$_today:$_dailyIndex',
        result: result,
      );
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
        _error = S.of(context).challengeAnswerSaveFailed(error.toString());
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
      if (completed) {
        await DailyTaskProgress.completeQuickSpotChallenge();
      }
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
        _error = S.of(context).challengeProgressSaveFailed(error.toString());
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

  Future<void> _selectReplayAnswer(int answerIndex) async {
    if (_isSaving || _replayAnswer != null) return;
    final completionId = _replayCompletionId;
    if (completionId == null) {
      setState(() {
        _error = S.of(context).challengeReviewIdentifyFailed;
      });
      return;
    }

    final result = _experienceResultFor(
      _choicesAt(_replayIndex)[answerIndex].level,
    );
    setState(() {
      _isSaving = true;
      _error = null;
    });
    try {
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.quickSpot,
        answerId: 'quickspot:review:$completionId:$_replayIndex',
        result: result,
      );
      await ExperienceProgress.recordAnswer(
        answerId: 'quickspot:review:$completionId:$_replayIndex',
        result: result,
      );
      if (!mounted) return;
      setState(() {
        _replayAnswer = answerIndex;
        _isSaving = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isSaving = false;
        _error = S.of(context).challengeAnswerSaveFailed(error.toString());
      });
    }
  }

  ExperienceAnswerResult _experienceResultFor(QuickSpotAnswerLevel level) =>
      switch (level) {
        QuickSpotAnswerLevel.correct => ExperienceAnswerResult.correct,
        QuickSpotAnswerLevel.partial => ExperienceAnswerResult.partial,
        QuickSpotAnswerLevel.incorrect => ExperienceAnswerResult.incorrect,
      };

  Future<void> _nextReplayQuestion() async {
    if (_isSaving || _replayAnswer == null) return;
    if (_replayIndex == _questionsPerDay - 1) {
      final completionId = _replayCompletionId;
      if (completionId == null) {
        setState(() {
          _error = S.of(context).challengeReviewIdentifyFailed;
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
          _error = S
              .of(context)
              .challengeReviewBadgeSaveFailed(error.toString());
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
    QuickSpotAnswerLevel.correct => AppColors.colorFF78D9A8,
    QuickSpotAnswerLevel.partial => AppColors.colorFFFFC857,
    QuickSpotAnswerLevel.incorrect => AppColors.colorFFFF7185,
  };

  IconData _levelIcon(QuickSpotAnswerLevel level) => switch (level) {
    QuickSpotAnswerLevel.correct => Icons.check_circle_rounded,
    QuickSpotAnswerLevel.partial => Icons.remove_circle_rounded,
    QuickSpotAnswerLevel.incorrect => Icons.cancel_rounded,
  };

  String _levelLabel(QuickSpotAnswerLevel level) => switch (level) {
    QuickSpotAnswerLevel.correct => S.of(context).correctAnswer,
    QuickSpotAnswerLevel.partial => S.of(context).partlyCorrect,
    QuickSpotAnswerLevel.incorrect => S.of(context).incorrectAnswer,
  };

  IconData _iconForThreat(String threatType) {
    if (threatType == S.current.textbasedScam2) {
      return Icons.sms_rounded;
    }
    if (threatType == S.current.phishingScamLink2) {
      return Icons.link_rounded;
    }
    if (threatType == S.current.passwordGuessingAttack2) {
      return Icons.lock_outline_rounded;
    }
    if (threatType == S.current.portScanning2) {
      return Icons.radar_rounded;
    }
    if (threatType == S.current.deviceScanning2) {
      return Icons.devices_rounded;
    }
    if (threatType == S.current.dosAttack2) {
      return Icons.warning_amber_rounded;
    }
    return Icons.visibility_rounded;
  }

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
              label: Text(S.of(context).tryAgain),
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
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppColors.colorFF171624.withValues(alpha: 0.3),
          AppColors.colorFF171624.withValues(alpha: 0.5),
        ],
      ),
      borderRadius: BorderRadius.circular(20),

      border: Border.all(color: AppColors.colorFFFF6B9C.withValues(alpha: 0.2)),
    ),
    child: child,
  );

  Widget _buildCompletionCard() => _challengeCard(
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              Icons.celebration_rounded,
              color: AppColors.colorFFFF6B9C,
              size: 24,
            ),
            SizedBox(width: 9),
            Expanded(
              child: Text(
                S.of(context).youDidIt,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          S.of(context).decisionSpotCompleteMessage,
          textAlign: TextAlign.justify,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 13,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 14),
        _QuickSpotActionButton(
          label: S.of(context).repeatTodaysQuestions,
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
    final progressText = S
        .of(context)
        .questionProgress(index + 1, _questionsPerDay);
    final tierColor =
        AppColors.tierColors[_tierForThreat(question.threatType) - 1];

    return _challengeCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /*Row(
            children: [
              const Icon(
                Icons.visibility_rounded,
                color: AppColors.colorFF9AA7FF,
                size: 19,
              ),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  S.of(context).decisionSpotChallenge,
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
              ),
            ],
          ),*/
          const SizedBox(height: 5),
          Row(
            children: [
              ...List.generate(_questionsPerDay, (segmentIndex) {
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
              const SizedBox(width: 8),
              Text(
                progressText,
                style: const TextStyle(
                  color: Colors.white60,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: tierColor.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: tierColor.withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: tierColor.withValues(alpha: 0.16),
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
                Padding(
                  padding: EdgeInsets.only(left: 2, right: 2),
                  child: Text(
                    question.message,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          Divider(height: 1, color: Colors.white24),
          const SizedBox(height: 15),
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
            const SizedBox(height: 15),
            Divider(height: 1, color: Colors.white24),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: _levelColor(selectedLevel!).withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _levelColor(selectedLevel).withValues(alpha: 0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          S.of(context).yourAnswerIs,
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
                  const SizedBox(height: 5),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      S
                          .of(context)
                          .xpEarned(
                            ExperienceProgress.pointsFor(
                              _experienceResultFor(selectedLevel),
                            ),
                          ),
                      style: const TextStyle(
                        color: AppColors.colorFFFFC857,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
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
                        ? S.of(context).finishReview
                        : S.of(context).nextQuestion
                  : index == _questionsPerDay - 1
                  ? S.of(context).finishTodaysChallenge
                  : S.of(context).nextQuestion,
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
    QuickSpotAnswerLevel.correct => AppColors.colorFF78D9A8,
    QuickSpotAnswerLevel.partial => AppColors.colorFFFFC857,
    QuickSpotAnswerLevel.incorrect => AppColors.colorFFFF7185,
  };

  @override
  Widget build(BuildContext context) {
    final color = showResult ? _resultColor : AppColors.colorFF8894B2;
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
          gradient: LinearGradient(
            colors: [
              AppColors.colorFFFF6B9C.withValues(alpha: 0.5),
              AppColors.colorFFFF6B9C.withValues(alpha: 0.2),
            ],
          ),
          borderRadius: BorderRadius.circular(14),

          border: Border.all(
            color: AppColors.colorFFFF6B9C.withValues(alpha: 0.5),
          ),
          /*boxShadow: [
            BoxShadow(
              color: AppColors.colorFF6079E8.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],*/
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

/*class _LearnSectionTitle extends StatelessWidget {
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
      color: AppColors.colorFF1F1E31,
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
          color: AppColors.colorFF78D9C0,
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
}*/
