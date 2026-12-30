import 'package:net_aware/generated/l10n.dart';
import 'dart:math' as math;
import '../System/app_colors.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import '../System/alert_date_utils.dart';
import '../System/offline_banner.dart';
//import '../System/app_tooltip.dart';

String _localizedMonthShort(BuildContext context, int month) => switch (month) {
  1 => S.of(context).januaryShort,
  2 => S.of(context).februaryShort,
  3 => S.of(context).marchShort,
  4 => S.of(context).aprilShort,
  5 => S.of(context).mayShort,
  6 => S.of(context).juneShort,
  7 => S.of(context).julyShort,
  8 => S.of(context).augustShort,
  9 => S.of(context).septemberShort,
  10 => S.of(context).octoberShort,
  11 => S.of(context).novemberShort,
  12 => S.of(context).decemberShort,
  _ => '',
};

class AnalyticsPage extends StatelessWidget {
  AnalyticsPage({super.key});

  final DatabaseReference _alertsRef = FirebaseDatabase.instance.ref('alerts');
  final DatabaseReference _swipeGameProgressRef = FirebaseDatabase.instance.ref(
    'app_stats/swipe_game',
  );

  @override
  Widget build(BuildContext context) {
    if (OfflineStatusScope.isOfflineOf(context) ||
        OfflineStatusScope.isCheckingOf(context)) {
      return const OfflinePageMessage();
    }

    return StreamBuilder<DatabaseEvent>(
      stream: _alertsRef.onValue,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                S.of(context).unableToLoadAnalytics(snapshot.error.toString()),
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const OfflineStaggerLoader();
        }

        final alerts = _readAlerts(snapshot.data?.snapshot.value);
        return StreamBuilder<DatabaseEvent>(
          stream: _swipeGameProgressRef.onValue,
          builder: (context, progressSnapshot) {
            if (progressSnapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                    S
                        .of(context)
                        .unableToLoadSwipeAnalytics(
                          progressSnapshot.error.toString(),
                        ),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.redAccent),
                  ),
                ),
              );
            }
            if (progressSnapshot.connectionState == ConnectionState.waiting) {
              return const OfflineStaggerLoader();
            }

            final progress = progressSnapshot.data?.snapshot.value;
            final values = progress is Map
                ? progress
                : const <Object?, Object?>{};
            final correctAnswers = _readCount(values['correctAnswers']);
            final incorrectAnswers = _readCount(values['incorrectAnswers']);

            return RefreshIndicator(
              color: AppColors.refreshIndicatorColor,
              backgroundColor: AppColors.refreshIndicatorBackgroundColor,
              onRefresh: () async {
                try {
                  await Future.wait([
                    _alertsRef.get(),
                    _swipeGameProgressRef.get(),
                  ]);
                } catch (error) {
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        S
                            .of(context)
                            .unableToRefreshAnalytics(error.toString()),
                      ),
                    ),
                  );
                }
              },
              child: _AnalyticsContent(
                alerts: alerts,
                correctAnswers: correctAnswers,
                incorrectAnswers: incorrectAnswers,
              ),
            );
          },
        );
      },
    );
  }

  List<Map<String, dynamic>> _readAlerts(Object? value) {
    if (value is! Map) return [];
    return value.values
        .whereType<Map>()
        .map((alert) => Map<String, dynamic>.from(alert))
        .toList();
  }

  int _readCount(Object? value) {
    if (value is num) return value.toInt().clamp(0, 0x7fffffff);
    return int.tryParse(value?.toString() ?? '')?.clamp(0, 0x7fffffff) ?? 0;
  }
}

class _AnalyticsContent extends StatelessWidget {
  const _AnalyticsContent({
    required this.alerts,
    required this.correctAnswers,
    required this.incorrectAnswers,
  });

  final List<Map<String, dynamic>> alerts;
  final int correctAnswers;
  final int incorrectAnswers;

  @override
  Widget build(BuildContext context) {
    final tierCounts = List<int>.filled(3, 0);
    final threatCounts = <String, int>{
      S.of(context).deviceScanning2: 0,
      S.of(context).portScanning2: 0,
      S.of(context).phishingScamLink2: 0,
      S.of(context).textbasedScam2: 0,
      S.of(context).dosAttack2: 0,
      S.of(context).passwordGuessing: 0,
      S.of(context).others: 0,
    };
    final dailyCounts = <DateTime, int>{};
    var blockedCount = 0;
    var weekdayCount = 0;
    var weekendCount = 0;

    for (final alert in alerts) {
      final tier = _tierNumber(alert['tier']);
      tierCounts[tier - 1]++;

      final threat = _threatCategory(_threatName(alert));
      threatCounts[threat] = (threatCounts[threat] ?? 0) + 1;

      final occurredAt = _alertDate(alert);
      if (occurredAt != null) {
        final day = DateTime(occurredAt.year, occurredAt.month, occurredAt.day);
        dailyCounts[day] = (dailyCounts[day] ?? 0) + 1;
        if (occurredAt.weekday == DateTime.saturday ||
            occurredAt.weekday == DateTime.sunday) {
          weekendCount++;
        } else {
          weekdayCount++;
        }
      }
      if (_isBlocked(alert)) blockedCount++;
    }

    final dates = dailyCounts.keys.toList()..sort();
    final startDate = dates.isEmpty ? null : dates.first;
    final dailyAlertCounts = <int>[];
    if (dates.isNotEmpty) {
      final dayCount = dates.last.difference(dates.first).inDays + 1;
      for (var day = 0; day < dayCount; day++) {
        final date = dates.first.add(Duration(days: day));
        dailyAlertCounts.add(dailyCounts[date] ?? 0);
      }
    }
    final peakCount = dailyAlertCounts.isEmpty
        ? 0
        : dailyAlertCounts.reduce(math.max);
    final peakIndex = dailyAlertCounts.indexOf(peakCount);
    final peakDate = startDate?.add(Duration(days: peakIndex));

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
      physics: const AlwaysScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            S.of(context).threatAnalytics,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            S.of(context).liveAnalyticsOverview(alerts.length),
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: S.of(context).alertOutcomes,
            subtitle: S.of(context).currentBlockStatusOfRecorded,
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.colorFFB8B8C2.withValues(alpha: 0.3),
                ),
              ),
              child: Text(
                S.of(context).totalAlerts(alerts.length),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            child: _AlertOutcomeSummary(
              total: alerts.length,
              blocked: blockedCount,
            ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: S.of(context).threatDistribution,
            subtitle: S.of(context).shareOfAlertsAcrossSix,
            child: _ThreatDistribution(
              threats: threatCounts.entries.toList(),
              total: alerts.length,
            ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: S.of(context).weekdayVsWeekend,
            subtitle: S.of(context).alertsGroupedByTheDay,
            child: _WeekdayWeekendSummary(
              weekdays: weekdayCount,
              weekends: weekendCount,
            ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: S.of(context).threatsBySeverity,
            subtitle: S.of(context).eachTierAsAShare,
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.colorFFB8B8C2.withValues(alpha: 0.3),
                ),
              ),
              child: Text(
                S.of(context).totalAlerts(alerts.length),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                //color: AppColors.colorFF171624.withValues(alpha: 0.5),
                gradient: LinearGradient(
                  colors: [
                    AppColors.colorFF1F1E31.withValues(alpha: 0.6),
                    AppColors.colorFF1F1E31.withValues(alpha: 0.9),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                children: List.generate(3, (index) {
                  final count = tierCounts[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: index < 2 ? 15 : 0),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 54,
                          child: Text(
                            S.of(context).tierLabel(index + 1),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: alerts.isEmpty ? 0 : count / alerts.length,
                              minHeight: 13,
                              backgroundColor: AppColors.colorFF171624,
                              color: AppColors.tierColors[index],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 35,
                          child: Text(
                            '$count',
                            textAlign: TextAlign.end,
                            style: TextStyle(
                              color: AppColors.tierColors[index],
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: S.of(context).activityCalendar,
            subtitle: S.of(context).dailyAlertsOverThePast,
            child: _ActivityHeatmap(dailyCounts: dailyCounts),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: S.of(context).alertsOverTime,
            subtitle: S.of(context).dailyActivityAcrossAllRecorded,
            trailing: peakDate == null
                ? null
                : _PeakBadge(count: peakCount, date: peakDate),
            child: dailyAlertCounts.isEmpty
                ? _EmptyChartMessage(S.of(context).noAlertsWithTimestampsTo)
                : SizedBox(
                    height: 210,
                    child: _DailyChart(
                      counts: dailyAlertCounts,
                      peakIndex: peakIndex,
                      startDate: startDate!,
                    ),
                  ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: S.of(context).swipeCardAnswers,
            subtitle: S.of(context).correctAndIncorrectResponsesAcross,
            child: _SwipeGameAccuracy(
              correct: correctAnswers,
              incorrect: incorrectAnswers,
            ),
          ),
        ],
      ),
    );
  }

  static int _tierNumber(Object? rawTier) {
    final value = int.tryParse(rawTier?.toString() ?? '');
    if (value == null) return 1;
    return value.clamp(1, 3).toInt();
  }

  static String _threatName(Map<String, dynamic> alert) {
    for (final key in [
      'threat_name',
      'attack_type',
      'category',
      'title',
      'message',
    ]) {
      final value = alert[key]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return S.current.unknownThreat;
  }

  static String _threatCategory(String threat) {
    final normalized = threat
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
        .trim();
    if (normalized.contains('device scan')) return S.current.deviceScanning2;
    if (normalized.contains('port scan')) return S.current.portScanning2;
    if (normalized.contains('text based scam') ||
        normalized.contains('text scam') ||
        normalized.contains('sms scam')) {
      return S.current.textbasedScam2;
    }
    if (normalized == 'dos' ||
        normalized.contains('dos attack') ||
        normalized.contains('denial of service') ||
        normalized.contains('syn flood')) {
      return S.current.dosAttack2;
    }
    if (normalized.contains('password guess') ||
        normalized.contains('brute force')) {
      return S.current.passwordGuessing;
    }
    if (normalized.contains('phishing') || normalized.contains('scam link')) {
      return S.current.phishingScamLink2;
    }
    return S.current.others;
  }

  static DateTime? _alertDate(Map<String, dynamic> alert) {
    return parseAlertDate(alert);
  }

  static bool _isBlocked(Map<String, dynamic> alert) {
    final blocked = alert['blocked'];
    if (blocked is bool) return blocked;
    final normalizedBlocked = blocked?.toString().trim().toLowerCase();
    if (normalizedBlocked == 'true') return true;
    if (normalizedBlocked == 'false') return false;

    final status =
        alert['status_action']?.toString().trim().toLowerCase() ?? '';
    if (status.contains('unblocked') ||
        status.contains('whitelisted') ||
        status.contains('logged') ||
        status.contains('monitored')) {
      return false;
    }
    return status.contains('blocked');
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.title,
    required this.subtitle,
    required this.child,
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.lerp(AppColors.colorFF242338, AppColors.colorFFB8B8C2, 0.2)!,
            AppColors.colorFF242338,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: AppColors.colorFFB8B8C2.withValues(alpha: 0.7),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                if (trailing != null) ...[const SizedBox(width: 12), trailing!],
              ],
            ),
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _AlertOutcomeSummary extends StatelessWidget {
  const _AlertOutcomeSummary({required this.total, required this.blocked});

  final int total;
  final int blocked;

  @override
  Widget build(BuildContext context) {
    final unblocked = total - blocked;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        //color: AppColors.colorFF171624.withValues(alpha: 0.5),
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.6),
            AppColors.colorFF1F1E31.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        children: [
          _OutcomeRow(
            label: S.of(context).blocked,
            count: blocked,
            total: total,
            color: AppColors.tierColors[0],
          ),
          const SizedBox(height: 14),
          _OutcomeRow(
            label: S.of(context).unblocked,
            count: unblocked,
            total: total,
            color: AppColors.tierColors[2],
          ),
        ],
      ),
    );
  }
}

class _SwipeGameAccuracy extends StatelessWidget {
  const _SwipeGameAccuracy({required this.correct, required this.incorrect});

  final int correct;
  final int incorrect;

  @override
  Widget build(BuildContext context) {
    final total = correct + incorrect;
    final accuracy = total == 0 ? null : (correct / total) * 100;
    final goodColor = AppColors.tierColors[0];
    final badColor = AppColors.tierColors[2];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        //color: AppColors.colorFF171624.withValues(alpha: 0.5),
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.6),
            AppColors.colorFF1F1E31.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                accuracy == null ? '--%' : '${accuracy.toStringAsFixed(1)}%',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                total == 0
                    ? S.of(context).noSwipesYet
                    : S.of(context).swipeCount(correct, total),
                style: const TextStyle(color: Colors.white54, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 14),

          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              height: 8,
              child: total == 0
                  ? Container(color: AppColors.colorFF34343A)
                  : Row(
                      children: [
                        if (correct > 0)
                          Expanded(
                            flex: correct,
                            child: Container(color: goodColor),
                          ),
                        if (correct > 0 && incorrect > 0)
                          const SizedBox(width: 2),
                        if (incorrect > 0)
                          Expanded(
                            flex: incorrect,
                            child: Container(color: badColor),
                          ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _SwipeOutcomeTile(
                  label: S.of(context).correct,
                  count: correct,
                  total: total,
                  color: goodColor,
                  icon: Icons.check_circle_rounded,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SwipeOutcomeTile(
                  label: S.of(context).incorrect,
                  count: incorrect,
                  total: total,
                  color: badColor,
                  icon: Icons.cancel_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SwipeOutcomeTile extends StatelessWidget {
  const _SwipeOutcomeTile({
    required this.label,
    required this.count,
    required this.total,
    required this.color,
    required this.icon,
  });

  final String label;
  final int count;
  final int total;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final share = total == 0 ? 0 : count / total * 100;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.22)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$count',
                style: TextStyle(
                  color: color,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              SizedBox(width: 7),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),

          Text(
            S.of(context).shareOfAnswers(share.toStringAsFixed(0)),
            style: const TextStyle(color: Colors.white54, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _OutcomeRow extends StatelessWidget {
  const _OutcomeRow({
    required this.label,
    required this.count,
    required this.total,
    required this.color,
  });

  final String label;
  final int count;
  final int total;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : count / total;
    return Row(
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 12,
              backgroundColor: AppColors.colorFF171624,
              color: color,
            ),
          ),
        ),
        SizedBox(
          width: 48,
          child: Text(
            '$count',
            textAlign: TextAlign.end,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

class _WeekdayWeekendSummary extends StatelessWidget {
  const _WeekdayWeekendSummary({
    required this.weekdays,
    required this.weekends,
  });

  final int weekdays;
  final int weekends;

  @override
  Widget build(BuildContext context) {
    final total = weekdays + weekends;
    final weekdayPct = total == 0 ? 0 : ((weekdays / total) * 100).round();
    final weekendPct = total == 0 ? 0 : 100 - weekdayPct;

    final weekdayColor = AppColors.colorFFB388FF;
    final weekendColor = AppColors.colorFFFF80AB;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.6),
            AppColors.colorFF1F1E31.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    total == 0 ? '--%' : '$weekdayPct%',
                    style: TextStyle(
                      color: total == 0 ? Colors.white : Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    S.of(context).weekdays,
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Spacer(),
              const Text(
                ' | ',
                style: TextStyle(
                  color: Colors.white38,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    total == 0 ? '--%' : '$weekendPct%',
                    style: TextStyle(
                      color: total == 0 ? Colors.white : Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    S.of(context).weekends,
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              //const SizedBox(width: 8),
              /*Expanded(
                child: Text(
                  total == 0
                      ? S.of(context).noActivityYet
                      : S.of(context).totalEvents(total),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ),*/
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: SizedBox(
              height: 8,
              child: total == 0
                  ? Container(color: AppColors.colorFF34343A)
                  : Row(
                      children: [
                        if (weekdays > 0)
                          Expanded(
                            flex: weekdays,
                            child: Container(color: weekdayColor),
                          ),
                        if (weekdays > 0 && weekends > 0)
                          const SizedBox(width: 2),
                        if (weekends > 0)
                          Expanded(
                            flex: weekends,
                            child: Container(color: weekendColor),
                          ),
                      ],
                    ),
            ),
          ),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _DayGroupTile(
                  title: S.of(context).weekdays,
                  days: S.of(context).monFri,
                  count: weekdays,
                  total: total,
                  color: weekdayColor,
                  icon: Icons.work_outline_rounded,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _DayGroupTile(
                  title: S.of(context).weekends,
                  days: S.of(context).satSun,
                  count: weekends,
                  total: total,
                  color: weekendColor,
                  icon: Icons.weekend_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayGroupTile extends StatelessWidget {
  const _DayGroupTile({
    required this.title,
    required this.days,
    required this.count,
    required this.total,
    required this.color,
    required this.icon,
  });

  final String title;
  final String days;
  final int count;
  final int total;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    //final share = total == 0 ? 0 : ((count / total) * 100).round();

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 16),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: color,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      days,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$count',
                style: TextStyle(
                  color: color,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white54,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          //const SizedBox(height: 8),

          /*Text(
            '${share.toStringAsFixed(0)}% of dated alerts',
            style: const TextStyle(color: Colors.white54, fontSize: 10),
          ),*/
        ],
      ),
    );
  }
}

enum _ThreatDistributionView { pie, breakdown }

class _ThreatDistribution extends StatefulWidget {
  const _ThreatDistribution({required this.threats, required this.total});

  final List<MapEntry<String, int>> threats;
  final int total;

  @override
  State<_ThreatDistribution> createState() => _ThreatDistributionState();
}

class _ThreatDistributionState extends State<_ThreatDistribution> {
  var _selectedView = _ThreatDistributionView.pie;

  @override
  Widget build(BuildContext context) {
    final sortedThreats = widget.threats.toList()
      ..sort((first, second) => second.value.compareTo(first.value));
    final segmentColors = sortedThreats.asMap().entries.map((entry) {
      return _colorForIndex(entry.key);
    }).toList();
    final segments = sortedThreats.map((threat) => threat.value).toList();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        //color: AppColors.colorFF171624.withValues(alpha: 0.5),
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.6),
            AppColors.colorFF1F1E31.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              padding: EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: AppColors.colorFFB8B8C2.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
                ),
              ),
              child: SegmentedButton<_ThreatDistributionView>(
                segments: [
                  ButtonSegment(
                    value: _ThreatDistributionView.pie,
                    label: Text(S.of(context).pie),
                    icon: Icon(Icons.pie_chart_outline_rounded, size: 16),
                  ),
                  ButtonSegment(
                    value: _ThreatDistributionView.breakdown,
                    label: Text(S.of(context).breakdown),
                    icon: Icon(Icons.sort_rounded, size: 16),
                  ),
                ],
                selected: {_selectedView},
                showSelectedIcon: false,
                onSelectionChanged: (selection) {
                  setState(() => _selectedView = selection.first);
                },
                style: ButtonStyle(
                  visualDensity: const VisualDensity(
                    horizontal: -2,
                    vertical: -2,
                  ),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: WidgetStateProperty.all(
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  ),
                  textStyle: WidgetStateProperty.resolveWith((states) {
                    final isSelected = states.contains(WidgetState.selected);
                    return TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.w500,
                      letterSpacing: 0.2,
                    );
                  }),
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return AppColors.colorFFB8B8C2.withValues(alpha: 0.2);
                    }
                    return Colors.transparent;
                  }),
                  foregroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return Colors.white;
                    }
                    return Colors.white60;
                  }),
                  side: WidgetStateProperty.all(BorderSide.none),
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        17,
                      ), // Slightly smaller than outer 20
                    ),
                  ),
                  overlayColor: WidgetStateProperty.all(
                    Colors.white.withValues(alpha: 0.08),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
          if (_selectedView == _ThreatDistributionView.pie)
            _buildPieChart(sortedThreats, segments, segmentColors)
          else
            _buildBreakdown(sortedThreats),
        ],
      ),
    );
  }

  Widget _buildPieChart(
    List<MapEntry<String, int>> sortedThreats,
    List<int> segments,
    List<Color> segmentColors,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 125,
          height: 125,
          child: CustomPaint(
            painter: _DonutPainter(
              values: segments,
              colors: segmentColors,
              total: widget.total,
            ),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${widget.total}',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    S.of(context).alerts,
                    style: TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var index = 0; index < sortedThreats.length; index++) ...[
                if (index > 0) const SizedBox(height: 10),
                Row(
                  children: [
                    Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: segmentColors[index],
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        sortedThreats[index].key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '${(widget.total == 0 ? 0 : sortedThreats[index].value / widget.total * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBreakdown(List<MapEntry<String, int>> sortedThreats) {
    final displayThreats = <MapEntry<String, int>>[];
    if (sortedThreats.length > 5) {
      displayThreats.addAll(sortedThreats.take(4));
      final otherCount = sortedThreats
          .skip(4)
          .fold<int>(0, (sum, item) => sum + item.value);
      displayThreats.add(MapEntry('Other', otherCount));
    } else {
      displayThreats.addAll(sortedThreats);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            height: 8,
            child: widget.total == 0 || displayThreats.isEmpty
                ? Container(color: Colors.white.withValues(alpha: 0.1))
                : Row(
                    children: [
                      for (
                        var index = 0;
                        index < displayThreats.length;
                        index++
                      ) ...[
                        if (index > 0) const SizedBox(width: 2),
                        Expanded(
                          flex: displayThreats[index].value
                              .clamp(1, widget.total)
                              .toInt(),
                          child: Container(color: _colorForIndex(index)),
                        ),
                      ],
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 18),
        for (var index = 0; index < displayThreats.length; index++) ...[
          if (index > 0) const SizedBox(height: 10),
          _ThreatRow(
            name: displayThreats[index].key,
            count: displayThreats[index].value,
            total: widget.total,
            color: _colorForIndex(index),
            isTopThreat: index == 0 && widget.total > 0,
          ),
        ],
      ],
    );
  }

  Color _colorForIndex(int index) {
    if (index < AppColors.chartColors.length) {
      return AppColors.chartColors[index];
    }
    return AppColors.colorFF577590;
  }
}

class _ThreatRow extends StatelessWidget {
  const _ThreatRow({
    required this.name,
    required this.count,
    required this.total,
    required this.color,
    required this.isTopThreat,
  });

  final String name;
  final int count;
  final int total;
  final Color color;
  final bool isTopThreat;

  @override
  Widget build(BuildContext context) {
    final ratio = total == 0 ? 0.0 : (count / total).clamp(0.0, 1.0).toDouble();
    final percentage = (ratio * 100).toStringAsFixed(0);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isTopThreat ? 10 : 11,
        vertical: isTopThreat ? 8 : 2,
      ),
      decoration: isTopThreat
          ? BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: color.withValues(alpha: 0.25)),
            )
          : null,
      child: Column(
        children: [
          Row(
            children: [
              /*Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: color, shape: BoxShape.circle),
              ),*/
              //const SizedBox(width: 8),
              Expanded(
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isTopThreat ? Colors.white : Colors.white70,
                          fontSize: 12,
                          fontWeight: isTopThreat
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                    if (isTopThreat) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          S.of(context).top,
                          style: TextStyle(
                            color: color,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '($count)',
                style: const TextStyle(color: Colors.white54, fontSize: 11),
              ),
              const SizedBox(width: 6),
              SizedBox(
                width: 34,
                child: Text(
                  '$percentage%',
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 4,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActivityHeatmap extends StatelessWidget {
  const _ActivityHeatmap({required this.dailyCounts});

  final Map<DateTime, int> dailyCounts;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final todayDate = DateTime(today.year, today.month, today.day);
    final currentWeekMonday = todayDate.subtract(
      Duration(days: todayDate.weekday - DateTime.monday),
    );
    final firstWeekMonday = currentWeekMonday.subtract(
      const Duration(days: 11 * 7),
    );

    final maxCount = dailyCounts.values.fold<int>(
      0,
      (maximum, count) => math.max(maximum, count),
    );

    // Sum total activity inside this 12-week window
    var windowTotal = 0;
    for (var dayOffset = 0; dayOffset < 12 * 7; dayOffset++) {
      final date = firstWeekMonday.add(Duration(days: dayOffset));
      windowTotal += dailyCounts[date] ?? 0;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.6),
            AppColors.colorFF1F1E31.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Header Row: Total Count + Compact Legend
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$windowTotal',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                S.of(context).in12Weeks,
                style: TextStyle(color: Colors.white54, fontSize: 12),
              ),
              const Spacer(),
              Row(
                children: [
                  Text(
                    S.of(context).less,
                    style: TextStyle(color: Colors.white38, fontSize: 10),
                  ),
                  const SizedBox(width: 6),
                  for (var level = 0; level < 5; level++) ...[
                    if (level > 0) const SizedBox(width: 3),
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppColors.heatColor(level),
                        borderRadius: BorderRadius.circular(2.5),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.08),
                          width: 0.5,
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(width: 6),
                  Text(
                    S.of(context).more,
                    style: TextStyle(color: Colors.white38, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
          Divider(
            color: Colors.white.withValues(alpha: 0.2),
            thickness: 1.5,
            height: 30,
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              const Expanded(child: SizedBox()), // Matches weekday label column
              const SizedBox(width: 4),
              for (var week = 0; week < 12; week++) ...[
                if (week > 0) const SizedBox(width: 4),
                Expanded(
                  child: Builder(
                    builder: (_) {
                      final weekStart = firstWeekMonday.add(
                        Duration(days: week * 7),
                      );
                      final prevWeekStart = firstWeekMonday.add(
                        Duration(days: (week - 1) * 7),
                      );
                      final showMonth =
                          week == 0 || weekStart.month != prevWeekStart.month;

                      return Text(
                        showMonth
                            ? _localizedMonthShort(context, weekStart.month)
                            : '',
                        maxLines: 1,
                        overflow: TextOverflow.visible,
                        softWrap: false,
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 6),

          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    for (var weekday = 0; weekday < 7; weekday++) ...[
                      if (weekday > 0) const SizedBox(height: 4),
                      AspectRatio(
                        aspectRatio: 1,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: weekday.isEven
                              ? FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    [
                                      S.of(context).mondayShort,
                                      '',
                                      S.of(context).wednesdayShort,
                                      '',
                                      S.of(context).fridayShort,
                                      '',
                                      S.of(context).sundayShort,
                                    ][weekday],
                                    style: const TextStyle(
                                      color: Colors.white38,
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                )
                              : null,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 4),

              for (var week = 0; week < 12; week++) ...[
                if (week > 0) const SizedBox(width: 4),
                Expanded(
                  child: Column(
                    children: [
                      for (var weekday = 0; weekday < 7; weekday++) ...[
                        if (weekday > 0) const SizedBox(height: 4),
                        AspectRatio(
                          aspectRatio: 1,
                          child: _dayCell(
                            context,
                            firstWeekMonday.add(
                              Duration(days: week * 7 + weekday),
                            ),
                            todayDate,
                            maxCount,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 5),
        ],
      ),
    );
  }

  Widget _dayCell(
    BuildContext context,
    DateTime date,
    DateTime todayDate,
    int maxCount,
  ) {
    final isFuture = date.isAfter(todayDate);
    final isToday = date == todayDate;
    final count = dailyCounts[date] ?? 0;

    final level = isFuture || count == 0 || maxCount == 0
        ? 0
        : ((count / maxCount) * 4).ceil().clamp(1, 4);

    final fillColor = isFuture
        ? Colors.white.withValues(alpha: 0.02)
        : AppColors.heatColor(level);

    // Custom border per state
    final Border cellBorder;
    if (isToday) {
      cellBorder = Border.all(color: Colors.white, width: 1.5);
    } else if (isFuture) {
      cellBorder = Border.all(
        color: Colors.white.withValues(alpha: 0.04),
        width: 0.6,
      );
    } else if (level == 0) {
      cellBorder = Border.all(
        color: AppColors.colorFFB8B8C2.withValues(alpha: 0.14),
        width: 0.7,
      );
    } else {
      // Slightly brighter version of the cell's own color for a crisp glass edge
      final highlightBorder = Color.lerp(fillColor, Colors.white, 0.28)!;
      cellBorder = Border.all(
        color: highlightBorder.withValues(alpha: 0.65),
        width: 0.9,
      );
    }

    return Tooltip(
      message: isFuture
          ? ''
          : S
                .of(context)
                .activityOnDate(
                  _localizedMonthShort(context, date.month),
                  date.day,
                  count,
                ),
      child: Container(
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(4),
          border: cellBorder,
          // Subtle glow on high-threat days (level 3 & 4)
          boxShadow: (!isFuture && level >= 3)
              ? [
                  BoxShadow(
                    color: fillColor.withValues(alpha: 0.35),
                    blurRadius: 4,
                    spreadRadius: 0,
                  ),
                ]
              : null,
        ),
      ),
    );
  }
}

class _DonutPainter extends CustomPainter {
  const _DonutPainter({
    required this.values,
    required this.colors,
    required this.total,
  });

  final List<int> values;
  final List<Color> colors;
  final int total;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 8;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.butt;

    var startAngle = -math.pi / 2;
    for (var index = 0; index < values.length; index++) {
      final sweep = total == 0 ? 0.0 : values[index] / total * math.pi * 2;
      paint.color = colors[index];
      canvas.drawArc(rect, startAngle, sweep, false, paint);
      startAngle += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) =>
      oldDelegate.values != values || oldDelegate.total != total;
}

class _DailyChart extends StatelessWidget {
  const _DailyChart({
    required this.counts,
    required this.peakIndex,
    required this.startDate,
  });

  final List<int> counts;
  final int peakIndex;
  final DateTime startDate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        //color: AppColors.colorFF171624.withValues(alpha: 0.5),
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.6),
            AppColors.colorFF1F1E31.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
        ),
      ),
      child: CustomPaint(
        painter: _DailyChartPainter(
          counts: counts,
          peakIndex: peakIndex,
          startDate: startDate,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _DailyChartPainter extends CustomPainter {
  const _DailyChartPainter({
    required this.counts,
    required this.peakIndex,
    required this.startDate,
  });

  final List<int> counts;
  final int peakIndex;
  final DateTime startDate;

  @override
  void paint(Canvas canvas, Size size) {
    const left = 30.0;
    const right = 8.0;
    const top = 12.0;
    const bottom = 26.0;
    final chartWidth = size.width - left - right;
    final chartHeight = size.height - top - bottom;
    final maxCount = counts.fold<int>(
      1,
      (maxValue, count) => math.max(maxValue, count),
    );
    final gridPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.09)
      ..strokeWidth = 1;

    for (var line = 0; line <= 3; line++) {
      final y = top + chartHeight * line / 3;
      canvas.drawLine(
        Offset(left, y),
        Offset(size.width - right, y),
        gridPaint,
      );
      final label = (maxCount * (3 - line) / 3).round().toString();
      _drawText(
        canvas,
        label,
        Offset(0, y - 6),
        const TextStyle(color: Colors.white38, fontSize: 9),
      );
    }

    final points = <Offset>[];
    for (var index = 0; index < counts.length; index++) {
      final x = counts.length == 1
          ? left + chartWidth / 2
          : left + chartWidth * index / (counts.length - 1);
      final y = top + chartHeight * (1 - counts[index] / maxCount);
      points.add(Offset(x, y));
    }

    if (points.length > 1) {
      final fillPath = Path()..moveTo(points.first.dx, top + chartHeight);
      for (final point in points) {
        fillPath.lineTo(point.dx, point.dy);
      }
      fillPath
        ..lineTo(points.last.dx, top + chartHeight)
        ..close();
      canvas.drawPath(
        fillPath,
        Paint()
          ..shader = LinearGradient(
            colors: [
              AppColors.tierColors[2].withValues(alpha: 0.3),
              AppColors.tierColors[2].withValues(alpha: 0.01),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(Rect.fromLTWH(left, top, chartWidth, chartHeight)),
      );
    }

    if (points.length > 1) {
      final linePath = Path()..moveTo(points.first.dx, points.first.dy);
      for (var index = 1; index < points.length; index++) {
        linePath.lineTo(points[index].dx, points[index].dy);
      }
      canvas.drawPath(
        linePath,
        Paint()
          ..color = AppColors.tierColors[2]
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeJoin = StrokeJoin.round,
      );
    }

    final peak = points[peakIndex];
    canvas.drawCircle(
      peak,
      5,
      Paint()
        ..color = AppColors.tierColors[2]
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      peak,
      8,
      Paint()
        ..color = AppColors.tierColors[2].withValues(alpha: 0.25)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      peak,
      4,
      Paint()
        ..color = AppColors.colorFF9E3948
        ..style = PaintingStyle.fill,
    );

    for (var tick = 0; tick <= 4; tick++) {
      final index = counts.length == 1
          ? 0
          : ((counts.length - 1) * tick / 4).round();
      final date = startDate.add(Duration(days: index));
      final x = counts.length == 1
          ? left + chartWidth / 2
          : left + chartWidth * tick / 4;
      final label = counts.length > 365
          ? '${(date.year % 100).toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}'
          : '${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
      _drawText(
        canvas,
        label,
        Offset(x - 15, size.height - 15),
        const TextStyle(color: Colors.white38, fontSize: 9),
      );
    }
  }

  void _drawText(Canvas canvas, String text, Offset offset, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant _DailyChartPainter oldDelegate) =>
      oldDelegate.counts != counts ||
      oldDelegate.peakIndex != peakIndex ||
      oldDelegate.startDate != startDate;
}

class _PeakBadge extends StatelessWidget {
  const _PeakBadge({required this.count, required this.date});

  final int count;
  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final peakColor = AppColors.colorFFFF5D68;
    final dateText = S
        .of(context)
        .peakOnDate(
          _localizedMonthShort(context, date.month),
          date.day,
          date.year,
        );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: peakColor.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: peakColor.withValues(alpha: 0.35)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: peakColor.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.local_fire_department_rounded,
              color: peakColor,
              size: 14,
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).peakCount(count),
                style: TextStyle(
                  color: peakColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.2,
                ),
              ),
              const SizedBox(height: 1),
              Text(
                dateText,
                style: TextStyle(
                  color: peakColor.withValues(alpha: 0.75),
                  fontSize: 9.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyChartMessage extends StatelessWidget {
  const _EmptyChartMessage(this.message);

  final String message;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 72,
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white38, fontSize: 12),
        ),
      ),
    );
  }
}
