import 'dart:math' as math;
import 'app_colors.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'alert_date_utils.dart';
import 'app_tooltip.dart';

class AnalyticsPage extends StatelessWidget {
  AnalyticsPage({super.key});

  final DatabaseReference _alertsRef = FirebaseDatabase.instance.ref('alerts');
  final DatabaseReference _swipeGameProgressRef = FirebaseDatabase.instance.ref(
    'app_stats/swipe_game',
  );

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DatabaseEvent>(
      stream: _alertsRef.onValue,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Unable to load analytics: ${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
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
                    'Unable to load swipe game analytics: ${progressSnapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.redAccent),
                  ),
                ),
              );
            }
            if (progressSnapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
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
                      content: Text('Unable to refresh analytics: $error'),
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
      'Device scanning': 0,
      'Port scanning': 0,
      'Phishing scam link': 0,
      'Text-based scam': 0,
      'DoS attack': 0,
      'Password guessing': 0,
      'Others': 0,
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
          const Text(
            'Threat Analytics',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 3),
          Text(
            'Live overview of ${alerts.length} recorded alerts and your skills.',
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 18),
          _ChartCard(
            title: 'Swipe Safety answers',
            subtitle: 'Correct and incorrect responses across all rounds',
            child: _SwipeGameAccuracy(
              correct: correctAnswers,
              incorrect: incorrectAnswers,
            ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: 'Weekday vs weekend',
            subtitle: 'Alerts grouped by the day they were recorded',
            child: _WeekdayWeekendSummary(
              weekdays: weekdayCount,
              weekends: weekendCount,
            ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: 'Threats by severity',
            subtitle: 'Each tier as a share of all recorded alerts',
            child: Column(
              children: List.generate(3, (index) {
                final count = tierCounts[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 54,
                        child: Text(
                          'Tier ${index + 1}',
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
                        width: 42,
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
          const SizedBox(height: 14),
          _ChartCard(
            title: 'Activity calendar',
            subtitle: 'Daily alerts over the past 12 weeks',
            child: _ActivityHeatmap(dailyCounts: dailyCounts),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: 'Threat distribution',
            subtitle: 'Share of alerts across six threats and others',
            child: _ThreatDistribution(
              threats: threatCounts.entries.toList(),
              total: alerts.length,
            ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: 'Alerts over time',
            subtitle: 'Daily activity across all recorded alerts',
            trailing: peakDate == null
                ? null
                : _PeakBadge(count: peakCount, date: peakDate),
            child: dailyAlertCounts.isEmpty
                ? const _EmptyChartMessage(
                    'No alerts with timestamps to display',
                  )
                : SizedBox(
                    height: 210,
                    child: _DailyChart(
                      counts: dailyAlertCounts,
                      peakIndex: peakIndex,
                      startDate: startDate!,
                    ),
                  ),
          ),
          const SizedBox(height: 18),
          _ChartCard(
            title: 'Alert outcomes',
            subtitle: 'Current block status of recorded alerts',
            child: _AlertOutcomeSummary(
              total: alerts.length,
              blocked: blockedCount,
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
    return 'Unknown threat';
  }

  static String _threatCategory(String threat) {
    final normalized = threat
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
        .trim();
    if (normalized.contains('device scan')) return 'Device scanning';
    if (normalized.contains('port scan')) return 'Port scanning';
    if (normalized.contains('text based scam') ||
        normalized.contains('text scam') ||
        normalized.contains('sms scam')) {
      return 'Text-based scam';
    }
    if (normalized == 'dos' ||
        normalized.contains('dos attack') ||
        normalized.contains('denial of service') ||
        normalized.contains('syn flood')) {
      return 'DoS attack';
    }
    if (normalized.contains('password guess') ||
        normalized.contains('brute force')) {
      return 'Password guessing';
    }
    if (normalized.contains('phishing') || normalized.contains('scam link')) {
      return 'Phishing scam link';
    }
    return 'Others';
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
        color: AppColors.colorFF1F1E31,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 20),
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
    return Column(
      children: [
        _OutcomeRow(
          label: 'Blocked',
          count: blocked,
          total: total,
          color: AppColors.tierColors[0],
        ),
        const SizedBox(height: 14),
        _OutcomeRow(
          label: 'Unblocked',
          count: unblocked,
          total: total,
          color: AppColors.tierColors[2],
        ),
      ],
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
    final accuracy = total == 0 ? null : correct / total * 100;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          accuracy == null
              ? 'No answers recorded yet'
              : '${accuracy.toStringAsFixed(1)}% correct ($correct of $total)',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              child: _SwipeOutcomeTile(
                label: 'Correct',
                count: correct,
                total: total,
                color: AppColors.tierColors[0],
                icon: Icons.check_circle_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _SwipeOutcomeTile(
                label: 'Incorrect',
                count: incorrect,
                total: total,
                color: AppColors.tierColors[2],
                icon: Icons.cancel_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: total == 0
              ? Container(height: 10, color: AppColors.colorFF34343A)
              : Row(
                  children: [
                    if (correct > 0)
                      Expanded(
                        flex: correct,
                        child: Container(
                          height: 10,
                          color: AppColors.tierColors[0],
                        ),
                      ),
                    if (incorrect > 0)
                      Expanded(
                        flex: incorrect,
                        child: Container(
                          height: 10,
                          color: AppColors.tierColors[2],
                        ),
                      ),
                  ],
                ),
        ),
      ],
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
            '${share.toStringAsFixed(0)}% of answers',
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
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _DayGroupTile(
                title: 'Weekdays',
                days: 'Mon - Fri',
                count: weekdays,
                total: total,
                color: AppColors.colorFFB388FF,
                icon: Icons.work_outline_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _DayGroupTile(
                title: 'Weekends',
                days: 'Sat - Sun',
                count: weekends,
                total: total,
                color: AppColors.colorFFFF80AB,
                icon: Icons.weekend_rounded,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: total == 0
              ? Container(height: 10, color: AppColors.colorFF34343A)
              : Row(
                  children: [
                    if (weekdays > 0)
                      Expanded(
                        flex: weekdays,
                        child: Container(
                          height: 10,
                          color: AppColors.colorFFB388FF,
                        ),
                      ),
                    if (weekends > 0)
                      Expanded(
                        flex: weekends,
                        child: Container(
                          height: 10,
                          color: AppColors.colorFFFF80AB,
                        ),
                      ),
                  ],
                ),
        ),
      ],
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
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
          Text(
            days,
            style: const TextStyle(color: Colors.white54, fontSize: 10),
          ),
          const SizedBox(height: 6),
          Text(
            '$count',
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            '${share.toStringAsFixed(0)}% of dated alerts',
            style: const TextStyle(color: Colors.white54, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _ThreatDistribution extends StatelessWidget {
  const _ThreatDistribution({required this.threats, required this.total});

  final List<MapEntry<String, int>> threats;
  final int total;

  @override
  Widget build(BuildContext context) {
    final sortedThreats = threats.toList()
      ..sort((first, second) => second.value.compareTo(first.value));

    final segmentColors = sortedThreats.asMap().entries.map((entry) {
      final index = entry.key;

      // If the index is within our main palette, use it.
      // Otherwise, fall back to the safe slate blue color.
      if (index < AppColors.chartColors.length) {
        return AppColors.chartColors[index];
      } else {
        return AppColors.colorFF577590;
      }
    }).toList();

    final segments = sortedThreats.map((threat) => threat.value).toList();

    return Column(
      children: [
        SizedBox(
          height: 170,
          child: Row(
            children: [
              Expanded(
                child: CustomPaint(
                  painter: _DonutPainter(
                    values: segments,
                    colors: segmentColors,
                    total: total,
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$total',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'alerts',
                          style: TextStyle(color: Colors.white54, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: threats.length,
                  separatorBuilder: (_, index) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final name = sortedThreats[index].key;
                    final count = sortedThreats[index].value;
                    final color = segmentColors[index];
                    final percent = total == 0 ? 0 : count / total * 100;
                    return Row(
                      children: [
                        Container(
                          width: 9,
                          height: 9,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                        ),
                        Text(
                          '${percent.toStringAsFixed(0)}%',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ],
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

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 22,
              child: Column(
                children: [
                  for (var weekday = 0; weekday < 7; weekday++) ...[
                    if (weekday > 0) const SizedBox(height: 4),
                    SizedBox(
                      height: 13,
                      child: Center(
                        child: weekday.isEven
                            ? Text(
                                const [
                                  'M',
                                  'T',
                                  'W',
                                  'T',
                                  'F',
                                  'S',
                                  'S',
                                ][weekday],
                                style: const TextStyle(
                                  color: Colors.white38,
                                  fontSize: 8,
                                ),
                              )
                            : null,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var week = 0; week < 12; week++)
                    Column(
                      children: [
                        for (var weekday = 0; weekday < 7; weekday++) ...[
                          if (weekday > 0) const SizedBox(height: 4),
                          _dayCell(
                            firstWeekMonday.add(
                              Duration(days: week * 7 + weekday),
                            ),
                            todayDate,
                            maxCount,
                          ),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            const Text(
              'Less',
              style: TextStyle(color: Colors.white54, fontSize: 10),
            ),
            const SizedBox(width: 8),
            for (var level = 0; level < 5; level++) ...[
              if (level > 0) const SizedBox(width: 4),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: AppColors.heatColor(level),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ],
            const SizedBox(width: 8),
            const Text(
              'More',
              style: TextStyle(color: Colors.white54, fontSize: 10),
            ),
          ],
        ),
      ],
    );
  }

  Widget _dayCell(DateTime date, DateTime today, int maxCount) {
    final count = dailyCounts[date] ?? 0;
    final isFuture = date.isAfter(today);
    final level = count == 0 || maxCount == 0
        ? 0
        : ((count / maxCount * 4).ceil()).clamp(1, 4);
    final dateLabel =
        '${date.month}/${date.day}/${date.year}: $count alert${count == 1 ? '' : 's'}';
    return AppTooltip(
      message: dateLabel,
      child: Container(
        width: 13,
        height: 13,
        decoration: BoxDecoration(
          color: isFuture ? Colors.transparent : AppColors.heatColor(level),
          borderRadius: BorderRadius.circular(3),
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
    return CustomPaint(
      painter: _DailyChartPainter(
        counts: counts,
        peakIndex: peakIndex,
        startDate: startDate,
      ),
      child: const SizedBox.expand(),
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
              AppColors.colorFFFF5D68.withValues(alpha: 0.3),
              AppColors.colorFFFF5D68.withValues(alpha: 0.01),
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
          ..color = AppColors.colorFFFF5D68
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
        ..color = AppColors.colorFFFF5D68
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      peak,
      8,
      Paint()
        ..color = AppColors.colorFFFF5D68.withValues(alpha: 0.25)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      peak,
      4,
      Paint()
        ..color = AppColors.colorFF1F1E31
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.colorFFFF5D68.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        'Peak ${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year} · $count',
        style: const TextStyle(
          color: AppColors.colorFFFF5D68,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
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
