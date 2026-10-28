import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'threat_questions.dart';
import 'alert_date_utils.dart';
import 'badge_progress.dart';

class BlockUnblockButton extends StatefulWidget {
  final String alertKey;
  final String sourceIp;
  final bool initialBlocked;
  final ValueChanged<bool>? onBlockedChanged;

  const BlockUnblockButton({
    super.key,
    required this.alertKey,
    required this.sourceIp,
    required this.initialBlocked,
    this.onBlockedChanged,
  });

  @override
  State<BlockUnblockButton> createState() => _BlockUnblockButtonState();
}

class _BlockUnblockButtonState extends State<BlockUnblockButton> {
  bool isLoading = false;
  bool? _lastReportedBlocked;

  static DateTime? _alertTimestamp(Map<String, dynamic> alert) {
    return parseAlertDate(alert);
  }

  Future<void> _handleIpBlockToggle(bool isBlocked) async {
    final shouldBlock = !isBlocked;
    final action = shouldBlock ? 'block' : 'unblock';
    setState(() => isLoading = true);

    try {
      final dbRef = FirebaseDatabase.instance.ref();
      final alertsSnapshot = await dbRef.child('alerts').get();
      final safeIpKey = widget.sourceIp.replaceAll('.', '_');

      final updates = <String, Object?>{
        'commands/$safeIpKey': {
          'action': action,
          'ip': widget.sourceIp,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
      };
      var matchedAlert = false;
      final alerts = alertsSnapshot.value;
      if (alerts is Map) {
        alerts.forEach((key, value) {
          if (value is! Map) return;
          final alert = Map<String, dynamic>.from(
            value.map(
              (field, fieldValue) => MapEntry(field.toString(), fieldValue),
            ),
          );
          if (_alertSourceIp(alert).toLowerCase() !=
              widget.sourceIp.trim().toLowerCase()) {
            return;
          }
          matchedAlert = true;
          updates['alerts/${key.toString()}/blocked'] = shouldBlock;
          updates['alerts/${key.toString()}/status_action'] = shouldBlock
              ? 'BLOCKED'
              : 'UNBLOCKED';
        });
      }
      if (!matchedAlert && widget.alertKey.isNotEmpty) {
        updates['alerts/${widget.alertKey}/blocked'] = shouldBlock;
        updates['alerts/${widget.alertKey}/status_action'] = shouldBlock
            ? 'BLOCKED'
            : 'UNBLOCKED';
      }
      await dbRef.update(updates);

      try {
        await BadgeProgress.recordIpAction(blocked: shouldBlock);
      } catch (error) {
        if (!mounted) return;
        setState(() => isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'IP ${widget.sourceIp} was updated, but badge progress could not be saved: $error',
            ),
            backgroundColor: const Color(0xFF303038),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      if (!mounted) return;
      setState(() {
        isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              shouldBlock
                  ? 'IP ${widget.sourceIp} has been blocked.'
                  : 'IP ${widget.sourceIp} has been unblocked.',
              style: const TextStyle(color: Colors.white),
            ),
            backgroundColor: const Color(0xFF303038),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
            ),
          ),
        );
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Failed to update status: $error',
            style: const TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF303038),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
          ),
        ),
      );
    }
  }

  static String _alertSourceIp(Map<String, dynamic> alert) {
    for (final field in ['src_ip', 'srcIp', 'source_ip']) {
      final value = alert[field]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return '';
  }

  void _showConfirmationDialog(bool isBlocked) {
    final actionText = isBlocked ? 'Unblock' : 'Block';
    final warningText = isBlocked
        ? 'This will remove the active firewall rule and allow traffic from ${widget.sourceIp}.'
        : 'This will add a firewall rule to drop incoming packets from ${widget.sourceIp}.';

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: const Color(0xFF25252D),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.14)),
        ),
        title: Text(
          '$actionText this IP address?',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          warningText,
          style: const TextStyle(color: Colors.white70, height: 1.4),
        ),
        actions: [
          OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white70,
              side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isBlocked
                  ? const Color(0xFF9E3948)
                  : const Color(0xFF286B50),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: isBlocked
                      ? const Color(0xFFD46A79)
                      : const Color(0xFF59A987),
                ),
              ),
            ),
            onPressed: () {
              Navigator.pop(dialogContext);
              _handleIpBlockToggle(isBlocked);
            },
            child: Text('Confirm $actionText'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DatabaseEvent>(
      stream: FirebaseDatabase.instance.ref('alerts').onValue,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return SizedBox(
            width: double.infinity,
            child: Text(
              'Unable to check IP block status: ${snapshot.error}',
              style: const TextStyle(color: Colors.redAccent),
            ),
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 52,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        Map<String, dynamic>? latestIpAlert;
        DateTime? latestAlertDate;
        final alerts = snapshot.data?.snapshot.value;
        if (alerts is Map) {
          alerts.forEach((_, value) {
            if (value is! Map) return;
            final alert = Map<String, dynamic>.from(
              value.map(
                (field, fieldValue) => MapEntry(field.toString(), fieldValue),
              ),
            );
            if (_alertSourceIp(alert).toLowerCase() !=
                widget.sourceIp.trim().toLowerCase()) {
              return;
            }
            final alertDate = _alertTimestamp(alert);
            if (latestIpAlert == null ||
                (alertDate != null &&
                    (latestAlertDate == null ||
                        !alertDate.isBefore(latestAlertDate!))) ||
                (alertDate == null && latestAlertDate == null)) {
              latestIpAlert = alert;
              latestAlertDate = alertDate;
            }
          });
        }
        final blockedValue = latestIpAlert?['blocked'];
        final isBlocked = blockedValue == null
            ? widget.initialBlocked
            : blockedValue == true ||
                  blockedValue.toString().toLowerCase() == 'true';

        if (_lastReportedBlocked != isBlocked) {
          _lastReportedBlocked = isBlocked;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) widget.onBlockedChanged?.call(isBlocked);
          });
        }

        return SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: isBlocked
                  ? const Color(0xFFB84053)
                  : const Color(0xFF237A58),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isBlocked
                      ? const Color(0xFFFF7185)
                      : const Color(0xFF62D6A8),
                  width: 1.2,
                ),
              ),
            ),
            onPressed: isLoading
                ? null
                : () => _showConfirmationDialog(isBlocked),
            icon: isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Icon(
                    isBlocked ? Icons.lock_open_rounded : Icons.shield_rounded,
                  ),
            label: Text(
              isBlocked ? 'UNBLOCK SOURCE IP' : 'BLOCK SOURCE IP',
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
          ),
        );
      },
    );
  }
}

class ThreatDetailsSheet extends StatefulWidget {
  final String alertKey;
  final String attackType;
  final String srcIp;
  final String destinationIp;
  final String sourcePort;
  final String destinationPort;
  final String protocol;
  final String alertType;
  final String threatName;
  final String statusAction;
  final String sid;
  final int tier;
  final String timestamp;
  final bool initialBlocked;
  final int hitCount;
  final String firstSeen;
  final String lastSeen;
  final ScrollController? scrollController;

  const ThreatDetailsSheet({
    super.key,
    required this.alertKey,
    required this.attackType,
    required this.srcIp,
    this.destinationIp = 'Not recorded',
    this.sourcePort = 'Not recorded',
    this.destinationPort = 'Not recorded',
    required this.protocol,
    this.alertType = '',
    this.threatName = '',
    this.statusAction = '',
    this.sid = 'Not recorded',
    required this.tier,
    required this.timestamp,
    required this.initialBlocked,
    this.hitCount = 1,
    this.firstSeen = '',
    this.lastSeen = '',
    this.scrollController,
  });

  static void show(
    BuildContext context, {
    required String alertKey,
    required String attackType,
    required String srcIp,
    String destinationIp = 'Not recorded',
    String sourcePort = 'Not recorded',
    String destinationPort = 'Not recorded',
    required String protocol,
    String alertType = '',
    String threatName = '',
    String statusAction = '',
    String sid = 'Not recorded',
    required int tier,
    required String timestamp,
    required bool initialBlocked,
    int hitCount = 1,
    String firstSeen = '',
    String lastSeen = '',
  }) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.94,
        minChildSize: 0.55,
        maxChildSize: 0.96,
        builder: (context, scrollController) => ThreatDetailsSheet(
          alertKey: alertKey,
          attackType: attackType,
          srcIp: srcIp,
          destinationIp: destinationIp,
          sourcePort: sourcePort,
          destinationPort: destinationPort,
          protocol: protocol,
          alertType: alertType,
          threatName: threatName,
          statusAction: statusAction,
          sid: sid,
          tier: tier,
          timestamp: timestamp,
          initialBlocked: initialBlocked,
          hitCount: hitCount,
          firstSeen: firstSeen,
          lastSeen: lastSeen,
          scrollController: scrollController,
        ),
      ),
    );
  }

  @override
  State<ThreatDetailsSheet> createState() => _ThreatDetailsSheetState();
}

class _ThreatDetailsSheetState extends State<ThreatDetailsSheet> {
  late ThreatEducationData _eduData;
  late QuizQuestion _currentQuestion;
  late bool _isBlocked;
  bool _isQuizExpanded = false;
  int? _selectedOption;
  bool _hasAnswered = false;

  @override
  void initState() {
    super.initState();
    _eduData = _educationForThreat();
    _currentQuestion = _eduData.getRandomQuestion();
    _isBlocked = widget.initialBlocked;
  }

  Color get _tierColor => AppColors.tierColors[widget.tier - 1];

  ThreatEducationData _educationForThreat() {
    final exactMatch = QuizBank.bank[widget.attackType];
    if (exactMatch != null) return exactMatch;

    final threatDescription =
        '${widget.attackType} ${widget.alertType} ${widget.threatName}'
            .toLowerCase();
    if (threatDescription.contains('scan') ||
        threatDescription.contains('probe') ||
        threatDescription.contains('recon') ||
        threatDescription.contains('upnp')) {
      return QuizBank.bank['Reconnaissance Scan']!;
    }
    if (threatDescription.contains('phish') ||
        threatDescription.contains('scam') ||
        threatDescription.contains('smish')) {
      return QuizBank.bank['Text-Based Scam Detected']!;
    }
    if (threatDescription.contains('syn flood') ||
        threatDescription.contains('dos')) {
      return QuizBank.bank['Critical Attack (SYN Flood)']!;
    }
    return QuizBank.getFallbackData();
  }

  @override
  Widget build(BuildContext context) {
    final displayThreatName = widget.threatName.isNotEmpty
        ? widget.threatName
        : widget.attackType;
    final displayAlertType = switch (widget.tier) {
      1 => 'Scanning',
      2 => 'Scam',
      _ => 'Attack',
    };

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.96,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Color(0xFF101B2D),
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: SafeArea(
          top: false,
          child: SingleChildScrollView(
            controller: widget.scrollController,
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFF253A54),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        color: Color(0xFF78D9C0),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'NET-AWARE SYSTEM',
                            style: TextStyle(
                              color: Color(0xFF78D9C0),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.3,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Threat Training Card',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Close',
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                      color: Colors.white70,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildThreatBanner(
                  displayThreatName,
                  displayAlertType,
                  widget.sid,
                ),
                const SizedBox(height: 14),
                _buildStatusCard(),
                if (widget.hitCount > 1) ...[
                  const SizedBox(height: 14),
                  _buildAggregatedAttackBanner(),
                ],
                const SizedBox(height: 14),
                BlockUnblockButton(
                  alertKey: widget.alertKey,
                  sourceIp: widget.srcIp,
                  initialBlocked: widget.initialBlocked,
                  onBlockedChanged: (blocked) {
                    setState(() => _isBlocked = blocked);
                  },
                ),
                const SizedBox(height: 8),
                const Center(
                  child: Text(
                    'Only block an address when you understand the impact.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ),
                const SizedBox(height: 18),
                _buildSectionTitle(
                  icon: Icons.lightbulb_outline_rounded,
                  title: 'What happened?',
                ),
                const SizedBox(height: 10),
                _buildEducationCard(),
                const SizedBox(height: 20),
                _buildSectionTitle(
                  icon: Icons.route_rounded,
                  title: 'Network journey',
                ),
                const SizedBox(height: 10),
                _buildNetworkCard(),
                const SizedBox(height: 20),
                _buildSectionTitle(
                  icon: Icons.receipt_long_rounded,
                  title: 'Event details',
                ),
                const SizedBox(height: 10),
                _buildEventDetails(),
                const SizedBox(height: 20),
                _buildQuizCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAggregatedAttackBanner() {
    final firstSeen = _formatAggregationTimestamp(widget.firstSeen);
    final lastSeen = _formatAggregationTimestamp(
      widget.lastSeen.isNotEmpty ? widget.lastSeen : widget.timestamp,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF34222D), Color(0xFF241F2B)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.redAccent.withValues(alpha: 0.42),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.redAccent.withValues(alpha: 0.08),
            blurRadius: 18,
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
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.local_fire_department_rounded,
                  color: Colors.redAccent,
                  size: 21,
                ),
              ),
              const SizedBox(width: 11),
              const Expanded(
                child: Text(
                  'Repeated attack activity',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'AGGREGATED',
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildAggregationTimeRow(
            icon: Icons.play_circle_outline_rounded,
            label: 'STARTED',
            value: firstSeen,
            color: const Color(0xFFFFC66D),
          ),
          /*Padding(
            padding: const EdgeInsets.only(left: 9),
            child: Container(
              width: 1,
              height: 15,
              color: Colors.white.withValues(alpha: 0.16),
            ),
          ),*/
          const SizedBox(height: 10),
          _buildAggregationTimeRow(
            icon: Icons.stop_circle_outlined,
            label: 'ENDED',
            value: lastSeen,
            color: const Color(0xFFFF8A8A),
          ),
          const SizedBox(height: 15),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.10)),
          const SizedBox(height: 13),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                child: Text(
                  'TOTAL HIT COUNT',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
              Text(
                '${widget.hitCount}',
                style: const TextStyle(
                  color: Color(0xFFFF8A8A),
                  fontSize: 27,
                  height: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 6),
              const Padding(
                padding: EdgeInsets.only(bottom: 2),
                child: Text(
                  'hits',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAggregationTimeRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatAggregationTimestamp(String raw) {
    final value = raw.trim();
    if (value.isEmpty) return 'Not recorded';

    final dayFirstTimestamp = RegExp(
      r'^(\d{2}/\d{2}/\d{4})\s*-?\s*(\d{2}:\d{2}:\d{2})$',
    ).firstMatch(value);
    if (dayFirstTimestamp != null) {
      return '${dayFirstTimestamp.group(1)} - ${dayFirstTimestamp.group(2)}';
    }

    DateTime? date;
    final numeric = num.tryParse(value);
    if (numeric != null) {
      final milliseconds = numeric.abs() < 100000000000
          ? numeric * 1000
          : numeric;
      date = DateTime.fromMillisecondsSinceEpoch(milliseconds.round());
    } else {
      final dayFirst = RegExp(
        r'^(\d{2})/(\d{2})/(\d{4})(?:\s*(?:-\s*)?(\d{2}):(\d{2})(?::(\d{2}))?)?',
      ).firstMatch(value);
      if (dayFirst != null) {
        date = DateTime(
          int.parse(dayFirst.group(3)!),
          int.parse(dayFirst.group(2)!),
          int.parse(dayFirst.group(1)!),
          int.tryParse(dayFirst.group(4) ?? '') ?? 0,
          int.tryParse(dayFirst.group(5) ?? '') ?? 0,
          int.tryParse(dayFirst.group(6) ?? '') ?? 0,
        );
      } else {
        date = DateTime.tryParse(value)?.toLocal();
      }
    }

    if (date == null) return value;
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    final second = date.second.toString().padLeft(2, '0');
    return '$day/$month/${date.year} - $hour:$minute:$second';
  }

  Widget _buildThreatBanner(String threatName, String alertType, String sid) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.tierSecondaryColors[widget.tier - 1],
            const Color(0xFF202033),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(
          color: _tierColor.withValues(alpha: 0.72),
          width: 1.3,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  sid.trim().isEmpty || sid == 'Not recorded'
                      ? 'SIGNATURE ID NOT RECORDED'
                      : '#$sid',
                  style: TextStyle(
                    color: _tierColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.45,
                  ),
                ),
              ),
              _buildPill(
                icon: Icons.category_rounded,
                label: alertType.toUpperCase(),
                color: _tierColor,
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            threatName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.w800,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'TIER ${widget.tier} THREAT',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    final statuses = <(String, Color, IconData)>[
      ('LOGGED', const Color(0xFFFFC857), Icons.receipt_long_rounded),
      (
        _isBlocked ? 'BLOCKED' : 'UNBLOCKED',
        _isBlocked ? const Color(0xFF78D9A8) : const Color(0xFFFF7185),
        _isBlocked ? Icons.shield_rounded : Icons.lock_open_rounded,
      ),
    ];
    if (widget.statusAction.toLowerCase().contains('whitelist')) {
      statuses.add((
        'WHITELISTED',
        const Color(0xFF79C8FF),
        Icons.verified_user_rounded,
      ));
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: _cardDecoration(),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.only(right: 2),
            child: Text(
              'STATUS',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
              ),
            ),
          ),
          for (final (label, color, icon) in statuses)
            _buildPill(icon: icon, label: label, color: color),
        ],
      ),
    );
  }

  Widget _buildEducationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _eduData.categoryTitle,
            style: const TextStyle(
              color: Color(0xFF9CE5D2),
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _eduData.overview,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildEndpoint(
            icon: Icons.dns_rounded,
            label: 'SOURCE',
            address: widget.srcIp,
            port: widget.sourcePort,
            color: const Color(0xFFFFC66D),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 17),
            child: Row(
              children: [
                Container(width: 2, height: 20, color: Colors.white24),
              ],
            ),
          ),
          Row(
            children: [
              const Icon(
                Icons.arrow_downward_rounded,
                color: Color(0xFF78D9C0),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                widget.protocol.toUpperCase(),
                style: const TextStyle(
                  color: Color(0xFF9CE5D2),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 17),
            child: Row(
              children: [
                Container(width: 2, height: 20, color: Colors.white24),
              ],
            ),
          ),
          _buildEndpoint(
            icon: Icons.computer_rounded,
            label: 'DESTINATION',
            address: widget.destinationIp,
            port: widget.destinationPort,
            color: const Color(0xFF78D9C0),
          ),
        ],
      ),
    );
  }

  Widget _buildEndpoint({
    required IconData icon,
    required String label,
    required String address,
    required String port,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 19),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.9,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                address,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
                softWrap: true,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text(
              'PORT',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              port,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEventDetails() {
    final detectedAt = parseAlertDate({'timestamp': widget.timestamp});
    final date = detectedAt == null
        ? 'Not recorded'
        : '${detectedAt.day.toString().padLeft(2, '0')}/'
              '${detectedAt.month.toString().padLeft(2, '0')}/'
              '${detectedAt.year}';
    final time = detectedAt == null
        ? widget.timestamp
        : '${detectedAt.hour.toString().padLeft(2, '0')}:'
              '${detectedAt.minute.toString().padLeft(2, '0')}:'
              '${detectedAt.second.toString().padLeft(2, '0')}';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _buildDetailRow(
            icon: Icons.calendar_month_rounded,
            label: 'Date',
            value: date,
          ),
          _buildDetailRow(
            icon: Icons.access_time_rounded,
            label: 'Time',
            value: time,
          ),
          _buildDetailRow(
            icon: Icons.swap_vert_rounded,
            label: 'Protocol',
            value: widget.protocol.toUpperCase(),
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: Colors.white10)),
      ),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: const Color(0xFF78D9C0).withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(icon, color: const Color(0xFF78D9C0), size: 17),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF202E46),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFC66D).withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => setState(() => _isQuizExpanded = !_isQuizExpanded),
              borderRadius: BorderRadius.circular(14),
              highlightColor: const Color(0xFFFFC66D).withValues(alpha: 0.08),
              splashColor: const Color(0xFFFFC66D).withValues(alpha: 0.12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFFFFC66D,
                          ).withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.extension_rounded,
                          color: Color(0xFFFFC66D),
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          'Quick knowledge check',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Text(
                        _isQuizExpanded ? 'Hide' : 'Try it',
                        style: const TextStyle(
                          color: Color(0xFFFFD27A),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      AnimatedRotation(
                        turns: _isQuizExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 180),
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFFFFD27A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: _isQuizExpanded
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 14),
                      Text(
                        _currentQuestion.question,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...List.generate(
                        _currentQuestion.options.length,
                        (index) => _buildQuizOption(index),
                      ),
                      if (_hasAnswered) ...[
                        const SizedBox(height: 6),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(
                              0xFF78D9C0,
                            ).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(
                                0xFF78D9C0,
                              ).withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.tips_and_updates_rounded,
                                color: Color(0xFFFFC66D),
                                size: 19,
                              ),
                              const SizedBox(width: 9),
                              Expanded(
                                child: Text(
                                  _currentQuestion.explanation,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizOption(int index) {
    final isSelected = _selectedOption == index;
    final isCorrect = index == _currentQuestion.correctIndex;
    var borderColor = Colors.white12;
    var backgroundColor = Colors.white.withValues(alpha: 0.035);

    if (_hasAnswered && isCorrect) {
      borderColor = const Color(0xFF62D6A8);
      backgroundColor = const Color(0xFF62D6A8).withValues(alpha: 0.12);
    } else if (_hasAnswered && isSelected) {
      borderColor = const Color(0xFFFF7885);
      backgroundColor = const Color(0xFFFF7885).withValues(alpha: 0.12);
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: _hasAnswered
              ? null
              : () async {
                  setState(() {
                    _selectedOption = index;
                    _hasAnswered = true;
                  });
                  try {
                    await BadgeProgress.recordQuizAnswer();
                  } catch (error) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Your answer was recorded, but badge progress could not be saved: $error',
                        ),
                        backgroundColor: const Color(0xFF303038),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  }
                },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: backgroundColor,
              border: Border.all(color: borderColor),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _currentQuestion.options[index],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      height: 1.35,
                    ),
                  ),
                ),
                if (_hasAnswered && isCorrect)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Color(0xFF62D6A8),
                    size: 19,
                  )
                else if (_hasAnswered && isSelected)
                  const Icon(
                    Icons.cancel_rounded,
                    color: Color(0xFFFF7885),
                    size: 19,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle({required IconData icon, required String title}) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF78D9C0), size: 19),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _buildPill({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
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

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: const Color(0xFF19283E),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
    );
  }
}
