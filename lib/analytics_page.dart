import 'dart:math' as math;
import 'app_colors.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class AnalyticsPage extends StatelessWidget {
  AnalyticsPage({super.key});

  final DatabaseReference _alertsRef = FirebaseDatabase.instance.ref('alerts');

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
        return _AnalyticsContent(alerts: alerts);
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
}

class _AnalyticsContent extends StatelessWidget {
  const _AnalyticsContent({required this.alerts});

  final List<Map<String, dynamic>> alerts;

  

  @override
  Widget build(BuildContext context) {
    final tierCounts = List<int>.filled(3, 0);
    final threatCounts = <String, int>{};
    final now = DateTime.now();
    final hourlyCounts = List<int>.filled(24, 0);

    for (final alert in alerts) {
      final tier = _tierNumber(alert['tier']);
      tierCounts[tier - 1]++;

      final threat = _threatName(alert);
      threatCounts[threat] = (threatCounts[threat] ?? 0) + 1;

      final occurredAt = _alertDate(alert);
      if (occurredAt != null &&
          !occurredAt.isAfter(now) &&
          now.difference(occurredAt) < const Duration(hours: 24)) {
        final hoursAgo = now.difference(occurredAt).inHours;
        hourlyCounts[23 - hoursAgo]++;
      }
    }

    final peakCount = hourlyCounts.reduce(math.max);
    final peakIndex = hourlyCounts.indexOf(peakCount);
    final peakTime = now.subtract(Duration(hours: 23 - peakIndex));
    final sortedThreats = threatCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 112),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Threat analytics',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(
            'Live overview of ${alerts.length} recorded alerts',
            style: const TextStyle(color: Colors.white60, fontSize: 13),
          ),
          const SizedBox(height: 18),
          _ChartCard(
            title: 'Threats by severity',
            subtitle: 'Alert count for each threat tier',
            child: Column(
              children: List.generate(3, (index) {
                final count = tierCounts[index];
                final maxCount = tierCounts.fold<int>(
                  1,
                  (maxValue, count) => math.max(maxValue, count),
                );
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
                            value: count / maxCount,
                            minHeight: 13,
                            backgroundColor: const Color(0xFF34343A),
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
            title: 'Threat distribution',
            subtitle: 'Share of alerts by attack type',
            child: sortedThreats.isEmpty
                ? const _EmptyChartMessage('No threat data to display yet')
                : _ThreatDistribution(
                    threats: sortedThreats,
                    colors: AppColors.chartColors,
                    total: alerts.length,
                  ),
          ),
          const SizedBox(height: 14),
          _ChartCard(
            title: 'Alerts over time',
            subtitle: 'Hourly activity over the last 24 hours',
            trailing: _PeakBadge(count: peakCount, time: peakTime),
            child: hourlyCounts.every((count) => count == 0)
                ? const _EmptyChartMessage(
                    'No alerts with timestamps in the last 24 hours',
                  )
                : SizedBox(
                    height: 210,
                    child: _HourlyChart(
                      counts: hourlyCounts,
                      peakIndex: peakIndex,
                      now: now,
                    ),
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
    for (final key in ['attack_type', 'category', 'title', 'message']) {
      final value = alert[key]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return 'Unknown threat';
  }

  static DateTime? _alertDate(Map<String, dynamic> alert) {
    final createdAt = alert['created_at'];
    if (createdAt is num) {
      final timestamp = createdAt.abs() < 100000000000
          ? createdAt * 1000
          : createdAt;
      return DateTime.fromMillisecondsSinceEpoch(timestamp.round());
    }
    if (createdAt is String) {
      final numeric = num.tryParse(createdAt);
      if (numeric != null) {
        final timestamp = numeric.abs() < 100000000000
            ? numeric * 1000
            : numeric;
        return DateTime.fromMillisecondsSinceEpoch(timestamp.round());
      }
      final parsed = DateTime.tryParse(createdAt);
      if (parsed != null) return parsed;
    }
    final timestamp = alert['timestamp']?.toString();
    return timestamp == null ? null : DateTime.tryParse(timestamp);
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
        color: const Color(0xFF1E1E24),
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

class _ThreatDistribution extends StatelessWidget {
  const _ThreatDistribution({
    required this.threats,
    required this.colors,
    required this.total,
  });

  final List<MapEntry<String, int>> threats;
  final List<Color> colors;
  final int total;

  @override
  Widget build(BuildContext context) {
    final shownThreats = threats.take(colors.length).toList();
    final otherCount = threats
        .skip(colors.length)
        .fold<int>(0, (sum, threat) => sum + threat.value);
    final segments = [
      ...shownThreats.map((threat) => threat.value),
      if (otherCount > 0) otherCount,
    ];
    final segmentColors = [
      ...List.generate(shownThreats.length, (index) => colors[index]),
      if (otherCount > 0) Colors.blueGrey,
    ];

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
                  itemCount: shownThreats.length + (otherCount > 0 ? 1 : 0),
                  separatorBuilder: (_, index) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final isOther = index == shownThreats.length;
                    final name = isOther ? 'Other' : shownThreats[index].key;
                    final count = isOther
                        ? otherCount
                        : shownThreats[index].value;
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

class _HourlyChart extends StatelessWidget {
  const _HourlyChart({
    required this.counts,
    required this.peakIndex,
    required this.now,
  });

  final List<int> counts;
  final int peakIndex;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _HourlyChartPainter(
        counts: counts,
        peakIndex: peakIndex,
        now: now,
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _HourlyChartPainter extends CustomPainter {
  const _HourlyChartPainter({
    required this.counts,
    required this.peakIndex,
    required this.now,
  });

  final List<int> counts;
  final int peakIndex;
  final DateTime now;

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
      final x = left + chartWidth * index / (counts.length - 1);
      final y = top + chartHeight * (1 - counts[index] / maxCount);
      points.add(Offset(x, y));
    }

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
            const Color(0xFFFF7043).withValues(alpha: 0.3),
            const Color(0xFFFF7043).withValues(alpha: 0.01),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTWH(left, top, chartWidth, chartHeight)),
    );

    final linePath = Path()..moveTo(points.first.dx, points.first.dy);
    for (var index = 1; index < points.length; index++) {
      linePath.lineTo(points[index].dx, points[index].dy);
    }
    canvas.drawPath(
      linePath,
      Paint()
        ..color = const Color(0xFFFF7043)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round,
    );

    final peak = points[peakIndex];
    canvas.drawCircle(
      peak,
      5,
      Paint()
        ..color = const Color(0xFFFF7043)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      peak,
      8,
      Paint()
        ..color = const Color(0xFFFF7043).withValues(alpha: 0.25)
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      peak,
      4,
      Paint()
        ..color = const Color(0xFF1E1E24)
        ..style = PaintingStyle.fill,
    );

    for (var tick = 0; tick <= 4; tick++) {
      final hourOffset = 23 - tick * 6;
      final time = now.subtract(Duration(hours: hourOffset));
      final x = left + chartWidth * tick / 4;
      _drawText(
        canvas,
        '${time.hour.toString().padLeft(2, '0')}:00',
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
  bool shouldRepaint(covariant _HourlyChartPainter oldDelegate) =>
      oldDelegate.counts != counts ||
      oldDelegate.peakIndex != peakIndex ||
      oldDelegate.now != now;
}

class _PeakBadge extends StatelessWidget {
  const _PeakBadge({required this.count, required this.time});

  final int count;
  final DateTime time;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFF7043).withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        'Peak ${time.hour.toString().padLeft(2, '0')}:00 · $count',
        style: const TextStyle(
          color: Color(0xFFFF9A76),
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
