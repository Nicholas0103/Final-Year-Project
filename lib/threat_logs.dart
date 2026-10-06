import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'threat_details.dart';

class ThreatLogsPage extends StatelessWidget {
  const ThreatLogsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final alertsRef = FirebaseDatabase.instance.ref('alerts');
    return StreamBuilder<DatabaseEvent>(
      stream: alertsRef.onValue,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Unable to load threat logs: ${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.redAccent),
              ),
            ),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final alerts = _readAlerts(snapshot.data?.snapshot.value)
          ..sort(_compareAlertsNewestFirst);

        if (alerts.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'No alerts yet. The system is running safely.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 112),
          itemCount: alerts.length,
          itemBuilder: (context, index) => _ThreatLogTile(alert: alerts[index]),
        );
      },
    );
  }

  static List<Map<String, dynamic>> _readAlerts(Object? value) {
    final entries = switch (value) {
      Map() => value.values,
      List() => value,
      _ => const <Object?>[],
    };

    return entries
        .whereType<Map>()
        .map(
          (alert) => <String, dynamic>{
            for (final entry in alert.entries)
              entry.key.toString(): entry.value,
          },
        )
        .toList();
  }

  static int _compareAlertsNewestFirst(
    Map<String, dynamic> first,
    Map<String, dynamic> second,
  ) {
    final firstDate = _alertDate(first);
    final secondDate = _alertDate(second);
    if (firstDate == null) return secondDate == null ? 0 : 1;
    if (secondDate == null) return -1;
    return secondDate.compareTo(firstDate);
  }

  static DateTime? _alertDate(Map<String, dynamic> alert) {
    final createdAt = alert['created_at'];
    if (createdAt is num) {
      final milliseconds = createdAt.abs() < 100000000000
          ? createdAt * 1000
          : createdAt;
      return DateTime.fromMillisecondsSinceEpoch(milliseconds.round());
    }
    if (createdAt is String) {
      final numeric = num.tryParse(createdAt);
      if (numeric != null) {
        final milliseconds = numeric.abs() < 100000000000
            ? numeric * 1000
            : numeric;
        return DateTime.fromMillisecondsSinceEpoch(milliseconds.round());
      }
      final parsed = DateTime.tryParse(createdAt);
      if (parsed != null) return parsed;
    }

    final timestamp = alert['timestamp']?.toString();
    return timestamp == null ? null : DateTime.tryParse(timestamp);
  }
}

class _ThreatLogTile extends StatelessWidget {
  const _ThreatLogTile({required this.alert});

  final Map<String, dynamic> alert;

  String _formatTimestamp(String raw) {
    if (raw == 'Unknown time') return raw;

    try {
      // Matches "MM/DD-HH:mm:ss.microseconds"
      final regex = RegExp(r'^(\d{2})/(\d{2})-(\d{2}):(\d{2}):(\d{2})\.(\d+)');
      final match = regex.firstMatch(raw);

      if (match != null) {
        final now = DateTime.now();
        final month = int.parse(match.group(1)!);
        final day = int.parse(match.group(2)!);
        final hour = int.parse(match.group(3)!);
        final minute = int.parse(match.group(4)!);
        final second = int.parse(match.group(5)!);

        // Assume current year
        final date = DateTime(now.year, month, day, hour, minute, second);
        final diff = now.difference(date);

        // Relative time calculation
        String relativeTime;
        if (diff.inDays > 0) {
          final hoursLeft = diff.inHours % 24;
          relativeTime = hoursLeft > 0
              ? '${diff.inDays}d ${hoursLeft}h ago'
              : '${diff.inDays}d ago';
        } else if (diff.inHours > 0) {
          relativeTime = '${diff.inHours}h ago';
        } else if (diff.inMinutes > 0) {
          relativeTime = '${diff.inMinutes} mins ago';
        } else {
          relativeTime = 'Just now';
        }

        final formattedDate =
            "${day.toString().padLeft(2, '0')}/${month.toString().padLeft(2, '0')}/${now.year} - "
            "${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}:${second.toString().padLeft(2, '0')}";

        return "$formattedDate ($relativeTime)";
      }
    } catch (_) {
      // Fallback to original string if regex fails
    }
    return raw;
  }

  @override
  Widget build(BuildContext context) {
    final isBlocked = alert['blocked'] == true;
    final sourceIp = _alertText(alert, ['src_ip', 'srcIp'], 'Unknown');
    final message = _alertText(alert, ['message', 'title'], 'No description');
    final protocol = _alertText(alert, ['protocol'], 'IP');
    final attackType = _alertText(alert, [
      'attack_type',
      'category',
    ], 'Text-Based Scam Detected');
    final timestamp = _alertText(alert, [
      'timestamp',
      'created_at',
    ], 'Unknown time');
    final formattedTime = _formatTimestamp(timestamp);
    final parsedTier = int.tryParse(alert['tier']?.toString() ?? '') ?? 1;
    final tier = parsedTier.clamp(1, 3).toInt();

    return Card(
      color: AppColors.tierSecondaryColors[tier - 1],
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
        side: BorderSide(
          color: AppColors.tierColors[tier - 1].withValues(alpha: 0.6),
          width: 1.5,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => ThreatDetailsSheet.show(
          context,
          attackType: attackType,
          title: message,
          srcIp: sourceIp,
          protocol: protocol,
          tier: tier,
          timestamp: timestamp,
        ),
        /* contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: isBlocked
              ? Colors.red.shade900
              : Colors.orange.shade900,
          child: Icon(
            isBlocked ? Icons.block : Icons.notifications_active,
            color: Colors.white,
          ),
        ),*/
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1F1F1F),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: AppColors.tierColors[tier - 1].withValues(
                                alpha: 0.6,
                              ),
                              width: 1.5,
                            ),
                          ),
                          child: Text(
                            'Tier $tier',
                            style: TextStyle(
                              color: AppColors.tierColors[tier - 1].withValues(
                                alpha: 0.8,
                              ),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            message,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.white,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        const SizedBox(width: 10),
                        const Icon(
                          Icons.contact_phone_rounded,
                          size: 14,
                          color: Colors.white70,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '$sourceIp ($protocol)',
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const SizedBox(width: 10),
                        const Icon(
                          Icons.watch_later_rounded,
                          size: 14,
                          color: Colors.white70,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            formattedTime,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 18),
            ],

            /*title: Text(
              message,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tier $tier · $sourceIp · $protocol',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Time: $timestamp · Tap for security analysis',
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
            trailing: const Icon(Icons.chevron_right, color: Colors.grey),*/
          ),
        ),
      ),
    );
  }

  static String _alertText(
    Map<String, dynamic> alert,
    List<String> keys,
    String fallback,
  ) {
    for (final key in keys) {
      final value = alert[key]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return fallback;
  }
}
