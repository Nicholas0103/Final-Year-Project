import 'package:fyp_testing/generated/l10n.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

import '../System/app_colors.dart';
import '../System/app_tooltip.dart';
import '../System/badge_progress.dart';
import '../System/experience_progress.dart';
import '../System/knowledge_progress.dart';
import '../System/threat_questions.dart';
import '../System/alert_date_utils.dart';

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
            backgroundColor: AppColors.colorFF303038,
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
            backgroundColor: AppColors.colorFF303038,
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
          backgroundColor: AppColors.colorFF303038,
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
        backgroundColor: AppColors.colorFF25252D,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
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
            child: Text(S.of(context).cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: isBlocked
                  ? AppColors.colorFF9E3948
                  : AppColors.colorFF286B50,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                  color: isBlocked
                      ? AppColors.colorFFD46A79
                      : AppColors.colorFF59A987,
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

        return AppTooltip(
          message: isBlocked
              ? 'Unblock ${widget.sourceIp} to allow its traffic again.'
              : 'Block ${widget.sourceIp} to stop its incoming traffic.',
          child: SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: isBlocked
                    ? AppColors.colorFFB84053
                    : AppColors.colorFF237A58,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: isBlocked
                        ? AppColors.colorFFFF7185
                        : AppColors.colorFF62D6A8,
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
                      isBlocked
                          ? Icons.lock_open_rounded
                          : Icons.shield_rounded,
                    ),
              label: Text(
                isBlocked
                    ? S.of(context).unblockSourceIp
                    : S.of(context).blockSourceIp,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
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
  final Map<String, dynamic> alertData;
  final int hitCount;
  final String firstSeen;
  final String lastSeen;
  final ScrollController? scrollController;

  const ThreatDetailsSheet({
    super.key,
    required this.alertKey,
    required this.attackType,
    required this.srcIp,
    this.destinationIp = '',
    this.sourcePort = '',
    this.destinationPort = '',
    required this.protocol,
    this.alertType = '',
    this.threatName = '',
    this.statusAction = '',
    this.sid = '',
    required this.tier,
    required this.timestamp,
    required this.initialBlocked,
    this.alertData = const {}, // <-- Keep 'const' here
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
    String destinationIp = '', // <-- Use '' here too
    String sourcePort = '',
    String destinationPort = '',
    required String protocol,
    String alertType = '',
    String threatName = '',
    String statusAction = '',
    String sid = '',
    required int tier,
    required String timestamp,
    required bool initialBlocked,
    Map<String, dynamic> alertData = const {},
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
          alertData: alertData,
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
  late ThreatGuidance _threatGuidance;
  late QuizQuestion _currentQuestion;
  late bool _isBlocked;
  late String _statusAction;
  late Map<String, dynamic> _alertData;
  StreamSubscription<DatabaseEvent>? _alertSubscription;
  final Set<String> _expandedSections = {};
  int? _selectedOption;
  bool _hasAnswered = false;
  late String _quickLearningAttemptId;
  bool _isSavingQuickLearningXp = false;
  bool _quickLearningXpSaved = false;
  Object? _quickLearningXpError;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _alertData = Map<String, dynamic>.from(widget.alertData);
    _isBlocked = _readBlocked(
      _alertData['blocked'],
      fallback: widget.initialBlocked,
    );
    _statusAction = _readStatusAction(
      _alertData['status_action'] ?? widget.statusAction,
      blocked: _isBlocked,
    );
    _quickLearningAttemptId =
        '${DateTime.now().microsecondsSinceEpoch}_${math.Random().nextInt(1 << 32)}';
    if (widget.alertKey.isNotEmpty) {
      _alertSubscription = FirebaseDatabase.instance
          .ref('alerts')
          .child(widget.alertKey)
          .onValue
          .listen(
            _handleAlertUpdate,
            onError: (Object error, StackTrace stackTrace) {
              debugPrint(
                'Failed to refresh alert ${widget.alertKey}: $error\n$stackTrace',
              );
            },
          );
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInitialized) return;

    _eduData = _educationForThreat();
    _threatGuidance = ThreatGuidance.forThreat(
      '${widget.attackType} ${widget.alertType} ${widget.threatName}',
    );
    _currentQuestion = _eduData.getRandomQuestion();
    _isInitialized = true;
  }

  @override
  void dispose() {
    unawaited(_alertSubscription?.cancel());
    super.dispose();
  }

  void _handleAlertUpdate(DatabaseEvent event) {
    final value = event.snapshot.value;
    if (value is! Map) return;

    final updatedData = <String, dynamic>{
      for (final entry in value.entries) entry.key.toString(): entry.value,
    };
    final isBlocked = _readBlocked(
      updatedData['blocked'],
      fallback: _isBlocked,
    );
    final statusAction = _readStatusAction(
      updatedData['status_action'],
      blocked: isBlocked,
    );

    if (!mounted) return;
    setState(() {
      _alertData = updatedData;
      _isBlocked = isBlocked;
      _statusAction = statusAction;
    });
  }

  bool _readBlocked(Object? value, {required bool fallback}) {
    if (value is bool) return value;
    return switch (value?.toString().toLowerCase()) {
      'true' => true,
      'false' => false,
      _ => fallback,
    };
  }

  String _readStatusAction(Object? value, {required bool blocked}) {
    final status = value?.toString().trim().toUpperCase();
    if (status == 'BLOCKED' || status == 'UNBLOCKED') return status!;
    return blocked ? 'BLOCKED' : 'UNBLOCKED';
  }

  String _currentText(
    String field,
    String fallback, {
    List<String> aliases = const [],
  }) {
    for (final key in [field, ...aliases]) {
      final value = _alertData[key]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return fallback;
  }

  int get _currentHitCount =>
      int.tryParse(_alertData['hit_count']?.toString() ?? '') ??
      widget.hitCount;

  String get _currentTimestamp => _currentText('timestamp', widget.timestamp);

  String get _currentFirstSeen => _currentText('first_seen', widget.firstSeen);

  String get _currentLastSeen => _currentText(
    'last_seen',
    widget.lastSeen.isEmpty ? _currentTimestamp : widget.lastSeen,
  );

  bool get _hasCompleteAlertData {
    final values = _alertData.isNotEmpty
        ? _alertData.values
        : <Object?>[
            widget.sid,
            widget.threatName,
            widget.alertType,
            widget.tier,
            widget.srcIp,
            widget.destinationIp,
            widget.protocol,
            widget.sourcePort,
            widget.destinationPort,
            widget.timestamp,
            widget.firstSeen,
            widget.lastSeen,
          ];
    return !values.any(
      (value) => value?.toString().trim().toUpperCase() == 'N/A',
    );
  }

  Color get _tierColor => AppColors.tierColors[widget.tier - 1];

  String get _tierTooltip => switch (widget.tier) {
    1 => S.of(context).tier1LessDangerousActivity,
    2 => S.of(context).tier2SuspiciousActivityThat,
    _ => S.of(context).tier3HighriskAttackActivity,
  };

  String _sectionTooltip(String title) {
    final s = S.of(context);
    if (title == s.repeatedAttack) return s.aSummaryOfAlertsFrom;
    if (title == s.whatHappened) return s.anExplanationOfTheDetected;
    if (title == s.whatShouldIDo) return s.recommendedStepsToRespondSafely;
    if (title == s.networkJourney) return s.theRecordedPathAndConnection;
    if (title == s.threatDetails) return s.theRawFieldsRecordedWith;
    if (title == s.quickTest) return s.answerAShortQuestionTo;
    return title;
  }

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
      return _educationForCategory('Device & Port Scanning');
    }
    if (threatDescription.contains('phish') ||
        threatDescription.contains('scam') ||
        threatDescription.contains('smish')) {
      return _educationForCategory('Phishing Links & Text Scams');
    }
    if (threatDescription.contains('syn flood') ||
        threatDescription.contains('dos')) {
      return _educationForCategory('DoS & Password Guessing Attacks');
    }
    return QuizBank.getFallbackData();
  }

  ThreatEducationData _educationForCategory(String categoryTitle) {
    for (final education in QuizBank.bank.values) {
      if (education.categoryTitle == categoryTitle) return education;
    }
    return QuizBank.getFallbackData();
  }

  @override
  Widget build(BuildContext context) {
    final displayThreatName = _currentText(
      'threat_name',
      widget.threatName.isNotEmpty ? widget.threatName : widget.attackType,
    );
    final displayAlertType = _currentText('alert_type', switch (widget.tier) {
      1 => 'Scanning',
      2 => 'Scam',
      _ => 'Attack',
    });
    final detectedAt = parseAlertDate({'timestamp': _currentTimestamp});

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.96,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.colorFF1F1E31,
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
                        color: AppColors.colorFF253A54,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        color: AppColors.colorFF78D9C0,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).netawareSystem,
                            style: TextStyle(
                              color: AppColors.colorFF78D9C0,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.3,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            S.of(context).threatTrainingCard,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppTooltip(
                      message: S.of(context).closeThreatDetails,
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close_rounded),
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                _buildThreatBanner(
                  displayThreatName,
                  displayAlertType,
                  _currentText('sid', widget.sid),
                ),
                const SizedBox(height: 12),
                _buildMetadataCard(detectedAt, _tierColor),
                const SizedBox(height: 12),
                _buildStatusCard(_tierColor),
                const SizedBox(height: 12),
                BlockUnblockButton(
                  alertKey: widget.alertKey,
                  sourceIp: _currentText('source_ip', widget.srcIp),
                  initialBlocked: _isBlocked,
                  onBlockedChanged: (blocked) {
                    setState(() {
                      _isBlocked = blocked;
                      _statusAction = blocked ? 'BLOCKED' : 'UNBLOCKED';
                      _alertData = {
                        ..._alertData,
                        'blocked': blocked,
                        'status_action': _statusAction,
                      };
                    });
                  },
                ),
                const SizedBox(height: 9),
                Divider(
                  color: Colors.white.withValues(alpha: 0.2),
                  thickness: 1.5,
                  height: 30,
                ),
                const SizedBox(height: 9),
                if (_currentHitCount > 1) ...[
                  _buildExpandableSection(
                    title: S.of(context).repeatedAttack,
                    icon: Icons.stacked_bar_chart_rounded,
                    //color: AppColors.colorFFB8B8C2,
                    color: AppColors.colorFFFF7185,
                    child: _buildAggregatedAttackBanner(
                      AppColors.colorFFFF7185,
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
                _buildExpandableSection(
                  title: S.of(context).whatHappened,
                  icon: Icons.lightbulb_outline_rounded,
                  color: AppColors.colorFFB8B8C2,
                  child: _buildEducationCard(AppColors.colorFFB8B8C2),
                ),
                const SizedBox(height: 10),
                _buildExpandableSection(
                  title: S.of(context).whatShouldIDo,
                  icon: Icons.checklist_rounded,
                  color: AppColors.colorFFB8B8C2,
                  child: _buildResponseGuidance(AppColors.colorFFB8B8C2),
                ),
                const SizedBox(height: 10),
                _buildExpandableSection(
                  title: S.of(context).networkJourney,
                  icon: Icons.route_rounded,
                  //color: AppColors.colorFFB8B8C2,
                  color: AppColors.colorFF8AEFFF,
                  child: _buildNetworkCard(AppColors.colorFF8AEFFF),
                ),
                const SizedBox(height: 10),
                _buildExpandableSection(
                  title: S.of(context).threatDetails,
                  icon: Icons.receipt_long_rounded,
                  //color: AppColors.colorFFB8B8C2,
                  color: AppColors.colorFF35C98A,
                  child: _buildEventDetails(AppColors.colorFF35C98A),
                ),
                const SizedBox(height: 10),
                _buildExpandableSection(
                  title: S.of(context).quickTest,
                  icon: Icons.extension_rounded,
                  // color: AppColors.colorFFB8B8C2,
                  color: AppColors.colorFFFFE269,
                  child: _buildQuizCard(AppColors.colorFFFFE269),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMetadataCard(DateTime? detectedAt, Color color) {
    final diff = detectedAt == null
        ? Duration.zero
        : DateTime.now().difference(detectedAt);
    final ago = diff.inDays > 0
        ? '${diff.inDays}d ago'
        : diff.inHours > 0
        ? '${diff.inHours}h ago'
        : diff.inMinutes > 0
        ? '${diff.inMinutes}m ago'
        : '${diff.inSeconds.clamp(0, 59)}s ago';

    final timestamp = detectedAt == null
        ? (_currentTimestamp.trim().isEmpty
              ? S.of(context).notRecorded
              : _currentTimestamp)
        : '${detectedAt.day.toString().padLeft(2, '0')}/'
              '${detectedAt.month.toString().padLeft(2, '0')}/'
              '${detectedAt.year} - '
              '${detectedAt.hour.toString().padLeft(2, '0')}:'
              '${detectedAt.minute.toString().padLeft(2, '0')}:'
              '${detectedAt.second.toString().padLeft(2, '0')} ($ago)';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: _cardDecoration(color: color),
      child: Row(
        children: [
          AppTooltip(
            message: _tierTooltip,
            child: _buildPill(
              icon: Icons.shield_rounded,
              label: 'TIER ${widget.tier}',
              color: _tierColor,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: AppTooltip(
              message: detectedAt == null
                  ? 'Detection time: $timestamp'
                  : 'This threat was detected at $timestamp.',
              child: Text(
                timestamp,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: AppColors.colorFFC5C4CE,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExpandableSection({
    required String title,
    required IconData icon,
    required Color color,
    required Widget child,
  }) {
    final isExpanded = _expandedSections.contains(title);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.lerp(AppColors.colorFF242338, color, 0.14)!,
            AppColors.colorFF242338,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 0.7),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                setState(() {
                  if (isExpanded) {
                    _expandedSections.remove(title);
                  } else {
                    _expandedSections.add(title);
                  }
                });
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 25,
                          height: 25,
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(icon, size: 15, color: color),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppTooltip(
                            message: _sectionTooltip(title),
                            child: Text(
                              title,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 15.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        AnimatedRotation(
                          turns: isExpanded ? -0.25 : 0,
                          duration: const Duration(milliseconds: 180),
                          child: AppTooltip(
                            message: S.of(context).tapToExpandOrCollapse,
                            child: Icon(
                              Icons.chevron_left_rounded,
                              color: AppColors.colorFFB8B8C2,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeInOut,
              alignment: Alignment.topCenter,
              child: isExpanded
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                      child: child,
                    )
                  : const SizedBox(width: double.infinity),
            ),
            // SizedBox(height: 3),
          ],
        ),
      ),
    );
  }

  Widget _buildResponseGuidance(Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(color: color),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTooltip(
            message: S.of(context).stepsThatCanHelpReduce,
            child: Text(
              S.of(context).recommendedActions2,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final action in _threatGuidance.recommendedActions)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.colorFF78D9A8.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.colorFF78D9A8.withValues(alpha: 0.38),
                    ),
                  ),
                  child: AppTooltip(
                    message: 'Recommended action: $action',
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.check_rounded,
                          color: AppColors.colorFF78D9A8,
                          size: 15,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            action,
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
                ),
            ],
          ),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline_rounded,
                  color: Colors.white54,
                  size: 18,
                ),
                SizedBox(width: 9),
                Expanded(
                  child: Text(
                    S.of(context).onlyBlockASourceWhen,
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
        ],
      ),
    );
  }

  Widget _buildAggregatedAttackBanner(Color color) {
    final firstSeen = _formatAggregationTimestamp(_currentFirstSeen);
    final lastSeenRaw = _currentLastSeen;
    final lastSeen = _formatAggregationTimestamp(lastSeenRaw);
    final startedAt = _parseAggregationTimestamp(_currentFirstSeen);
    final endedAt = _parseAggregationTimestamp(lastSeenRaw);
    final duration = startedAt == null || endedAt == null
        ? S.of(context).notRecorded
        : _formatDuration(endedAt.difference(startedAt));

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(color: color),
      /*decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.7),
            AppColors.colorFF1F1E31.withValues(alpha: 0.9),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFFFF7185.withValues(alpha: 0.15),
          width: 0.7,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.colorFFFF7185.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),*/
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /*Row(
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
                  S.of(context).repeatedAttackActivity,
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
                  S.of(context).aggregated,
                  style: TextStyle(
                    color: Colors.redAccent,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),*/
          _buildAggregationTimeRow(
            icon: Icons.play_circle_outline_rounded,
            label: 'STARTED',
            value: firstSeen,
            color: AppColors.colorFFFF8A8A,
          ),
          Padding(
            padding: const EdgeInsets.only(left: 17),
            child: Row(
              children: [
                Container(width: 2, height: 30, color: Colors.white24),
              ],
            ),
          ),
          /*Padding(
            padding: const EdgeInsets.only(left: 9),
            child: Container(
              width: 1,
              height: 15,
              color: Colors.white.withValues(alpha: 0.16),
            ),
          ),*/
          _buildAggregationTimeRow(
            icon: Icons.stop_circle_outlined,
            label: 'ENDED',
            value: lastSeen,
            color: AppColors.colorFFFFC66D,
          ),
          const SizedBox(height: 15),
          Container(height: 1, color: Colors.white.withValues(alpha: 0.10)),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: _buildAggregationStat(
                  label: 'DURATION',
                  value: duration,
                  tooltip: S.of(context).howLongTheRepeatedAttack,
                ),
              ),
              Container(
                width: 1,
                height: 45,
                margin: const EdgeInsets.symmetric(horizontal: 12),
                color: Colors.white.withValues(alpha: 0.14),
              ),
              Expanded(
                child: _buildAggregationStat(
                  label: S.of(context).totalHitCount,
                  value: '$_currentHitCount hits',
                  alignEnd: true,
                  tooltip: S.of(context).theTotalNumberOfAlerts,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAggregationStat({
    required String label,
    required String value,
    required String tooltip,
    bool alignEnd = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTooltip(
          message: tooltip,
          child: Text(
            label,
            textAlign: TextAlign.start,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.7,
            ),
          ),
        ),
        const SizedBox(height: 5),
        AppTooltip(
          message: '$label: $value. $tooltip',
          child: Text(
            value,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.colorFFFF8A8A,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ],
    );
  }

  String _formatDuration(Duration duration) {
    if (duration.isNegative) return S.of(context).notRecorded;
    final days = duration.inDays;
    final hours = duration.inHours % 24;
    final minutes = duration.inMinutes % 60;
    final seconds = duration.inSeconds % 60;

    if (days > 0) return '${days}d ${hours}h';
    if (hours > 0) return '${hours}h ${minutes}m';
    if (minutes > 0) {
      return seconds == 0 ? '${minutes}m' : '${minutes}m ${seconds}s';
    }
    return '${seconds}s';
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
        AppTooltip(
          message: label == 'STARTED'
              ? S.of(context).whenTheFirstAlertIn
              : S.of(context).whenTheMostRecentAlert,
          child: Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 19),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTooltip(
                message: label == 'STARTED'
                    ? S.of(context).startTimeOfThisGrouped
                    : S.of(context).endTimeOfTheLatest,
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              AppTooltip(
                message: '$label: $value',
                child: Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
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
    if (value.isEmpty) return S.of(context).notRecorded;

    final date = _parseAggregationTimestamp(value);
    if (date == null) return value;
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final hour = date.hour.toString().padLeft(2, '0');
    final minute = date.minute.toString().padLeft(2, '0');
    final second = date.second.toString().padLeft(2, '0');
    return '$day/$month/${date.year} - $hour:$minute:$second';
  }

  DateTime? _parseAggregationTimestamp(String raw) {
    final value = raw.trim();
    if (value.isEmpty) return null;

    final numeric = num.tryParse(value);
    if (numeric != null) {
      final milliseconds = numeric.abs() < 100000000000
          ? numeric * 1000
          : numeric;
      return DateTime.fromMillisecondsSinceEpoch(milliseconds.round());
    }

    final dayFirst = RegExp(
      r'^(\d{2})/(\d{2})/(\d{4})(?:\s*(?:-\s*)?(\d{2}):(\d{2})(?::(\d{2}))?)?',
    ).firstMatch(value);
    if (dayFirst != null) {
      return DateTime(
        int.parse(dayFirst.group(3)!),
        int.parse(dayFirst.group(2)!),
        int.parse(dayFirst.group(1)!),
        int.tryParse(dayFirst.group(4) ?? '') ?? 0,
        int.tryParse(dayFirst.group(5) ?? '') ?? 0,
        int.tryParse(dayFirst.group(6) ?? '') ?? 0,
      );
    }

    return DateTime.tryParse(value)?.toLocal();
  }

  Widget _buildThreatBanner(String threatName, String alertType, String sid) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.tierSecondaryColors[widget.tier - 1],
            AppColors.colorFF202033,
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
                child: AppTooltip(
                  message: 'Threat signature identifier: $sid.',
                  child: Text(
                    sid.trim().isEmpty || sid == S.of(context).notRecorded
                        ? '#0000000'
                        : '#$sid',
                    style: TextStyle(
                      color: _tierColor,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.45,
                    ),
                  ),
                ),
              ),
              _buildPill(
                icon: _threatTypeIcon(threatName, alertType),
                label: alertType.toUpperCase(),
                color: _tierColor,
                tooltip: 'Threat category: $alertType.',
              ),
            ],
          ),
          const SizedBox(height: 22),
          AppTooltip(
            message: 'Detected threat: $threatName.',
            child: Text(
              threatName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 25,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
          ),
          SizedBox(height: 5),
          AppTooltip(
            message: _tierTooltip,
            child: Text(
              'TIER ${widget.tier} THREAT',
              style: const TextStyle(
                color: Colors.white54,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  IconData _threatTypeIcon(String threatName, String alertType) {
    final type = '$threatName $alertType'.toLowerCase();
    if (type.contains('scan') ||
        type.contains('probe') ||
        type.contains('recon')) {
      return Icons.radar_rounded;
    }
    if (type.contains('scam') ||
        type.contains('phish') ||
        type.contains('smish')) {
      return Icons.phishing_rounded;
    }
    if (type.contains('attack') ||
        type.contains('flood') ||
        type.contains('brute') ||
        type.contains('guess') ||
        type.contains('dos')) {
      return Icons.warning_amber_rounded;
    }
    return Icons.category_rounded;
  }

  Widget _buildStatusCard(Color color) {
    final statusArray = <String>[
      'MONITORED',
      _statusAction,
      _hasCompleteAlertData
          ? S.of(context).dataComplete
          : S.of(context).dataIncomplete,
    ];
    final statuses = <(String, Color, IconData)>[
      for (final status in statusArray)
        (
          status,
          () {
            if (status == 'MONITORED') return AppColors.colorFFFFC857;
            if (status == 'BLOCKED') return AppColors.colorFF78D9A8;
            if (status == 'UNBLOCKED') return AppColors.colorFFFF7185;
            if (status == S.of(context).dataComplete)
              return AppColors.colorFF79C8FF;
            return AppColors.colorFFC68CFF;
          }(),
          () {
            if (status == 'MONITORED') return Icons.visibility_rounded;
            if (status == 'BLOCKED') return Icons.shield_rounded;
            if (status == 'UNBLOCKED') return Icons.lock_open_rounded;
            if (status == S.of(context).dataComplete) {
              return Icons.check_circle_outline_rounded;
            }
            return Icons.warning_amber_rounded;
          }(),
        ),
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),

      decoration: _cardDecoration(color: color),
      /*decoration: BoxDecoration(
        color: AppColors.colorFF1F1E31.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(18),
        border: Border.fromBorderSide(
          BorderSide(color: Colors.white.withValues(alpha: 0.3)),
        ) 
      ),*/
      child: Row(
        children: [
          AppTooltip(
            message: S.of(context).currentLoggingAndSourceipBlocking,
            child: Text(
              S.of(context).status2,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (var index = 0; index < statuses.length; index++) ...[
                    if (index > 0) const SizedBox(width: 8),
                    _buildPill(
                      icon: statuses[index].$3,
                      label: statuses[index].$1,
                      color: statuses[index].$2,
                      tooltip: () {
                        final statusLabel = statuses[index].$1;
                        final s = S.of(context);
                        if (statusLabel == 'MONITORED')
                          return s.thisThreatWasDetectedAnd;
                        if (statusLabel == 'BLOCKED')
                          return s.trafficFromThisSourceIp;
                        if (statusLabel == 'UNBLOCKED')
                          return s.trafficFromThisSourceIp2;
                        if (statusLabel == s.dataComplete)
                          return s.allAlertFieldsHaveRecorded;
                        if (statusLabel == s.dataIncomplete) {
                          return 'At least one alert field is recorded as N/A.';
                        }
                        return statusLabel;
                      }(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEducationCard(Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(color: color),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppTooltip(
            message: 'Threat category: ${_threatGuidance.title}.',
            child: Text(
              _threatGuidance.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(height: 8),
          AppTooltip(
            message: 'Explanation: ${_threatGuidance.explanation}',
            child: Text(
              _threatGuidance.explanation,
              textAlign: TextAlign.justify,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkCard(Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(color: color),
      child: Column(
        children: [
          _buildEndpoint(
            icon: Icons.dns_rounded,
            label: 'SOURCE',
            address: _currentText('source_ip', widget.srcIp),
            port: _currentText('source_port', widget.sourcePort),
            color: AppColors.colorFFFFC66D,
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 17),
                child: Row(
                  children: [
                    Container(width: 2, height: 50, color: Colors.white24),
                  ],
                ),
              ),
              const SizedBox(width: 28),
              const Icon(
                Icons.arrow_circle_down_rounded,
                color: AppColors.colorFF8AEFFF,
                size: 18,
              ),
              const SizedBox(width: 5),
              AppTooltip(
                message:
                    '${S.of(context).protocolUsedForThisNetwork} ${_currentText('protocol', widget.protocol).toUpperCase()}.',
                child: Text(
                  _currentText('protocol', widget.protocol).toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.colorFF8AEFFF,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ),
          _buildEndpoint(
            icon: Icons.computer_rounded,
            label: 'DESTINATION',
            address: _currentText(
              'dest_ip',
              widget.destinationIp,
              aliases: const ['destination_ip', 'dst_ip'],
            ),
            port: _currentText(
              'dest_port',
              widget.destinationPort,
              aliases: const ['destination_port', 'dst_port'],
            ),
            color: AppColors.colorFF78D9C0,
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
    final endpointName = label == 'SOURCE' ? 'Source' : 'Destination';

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
              AppTooltip(
                message: label == 'SOURCE'
                    ? S.of(context).theIpAddressThatInitiated
                    : S.of(context).theLocalIpAddressThat,
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              AppTooltip(
                message: '$endpointName IP address: $address.',
                child: Text(
                  address,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                  softWrap: true,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            AppTooltip(
              message: S.of(context).portNumberUsedByThis,
              child: Text(
                S.of(context).port,
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const SizedBox(height: 3),
            AppTooltip(
              message: '$endpointName port: $port.',
              child: Text(
                port,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildEventDetails(Color color) {
    final eventTime = parseAlertDate({'timestamp': _currentTimestamp});
    String twoDigits(int value) => value.toString().padLeft(2, '0');

    final fields = _alertData.isNotEmpty
        ? _alertData
        : <String, dynamic>{
            'sid': widget.sid,
            'threat_name': widget.threatName,
            'alert_type': widget.alertType,
            'tier': widget.tier,
            'status_action': _statusAction,
            'blocked': _isBlocked,
            'date_local': eventTime == null
                ? ''
                : '${eventTime.year.toString().padLeft(4, '0')}-'
                      '${twoDigits(eventTime.month)}-'
                      '${twoDigits(eventTime.day)}',
            'time_local': eventTime == null
                ? ''
                : '${twoDigits(eventTime.hour)}:'
                      '${twoDigits(eventTime.minute)}:'
                      '${twoDigits(eventTime.second)}.'
                      '${eventTime.millisecond.toString().padLeft(3, '0')}',
            'hit_count': _currentHitCount,
            'source_ip': widget.srcIp,
            'dest_ip': widget.destinationIp,
            'protocol': widget.protocol,
            'source_port': widget.sourcePort,
            'dest_port': widget.destinationPort,
            'timestamp': _currentTimestamp,
            'first_seen': _currentFirstSeen,
            'last_seen': _currentLastSeen,
          };
    const fieldOrder = [
      'sid',
      'threat_name',
      'alert_type',
      'tier',
      'status_action',
      'blocked',
      'date_local',
      'time_local',
      'hit_count',
      'source_ip',
      'dest_ip',
      'protocol',
      'source_port',
      'dest_port',
      'timestamp',
      'first_seen',
      'last_seen',
    ];
    const legacyAliases = {
      'dest_ip': ['destination_ip', 'dst_ip'],
      'dest_port': ['destination_port', 'dst_port'],
    };
    final entries = <MapEntry<String, dynamic>>[];
    for (final field in fieldOrder) {
      if (fields.containsKey(field)) {
        entries.add(MapEntry(field, fields[field]));
        continue;
      }

      for (final alias in legacyAliases[field] ?? const <String>[]) {
        if (fields.containsKey(alias)) {
          entries.add(MapEntry(field, fields[alias]));
          break;
        }
      }
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _cardDecoration(color: color),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(
          entries.length,
          (index) => _buildDetailRow(
            icon: _detailIcon(entries[index].key),
            label: _formatFieldName(entries[index].key),
            tooltipLabel: _formatTooltipFieldName(entries[index].key),
            value: _formatFieldValue(entries[index].key, entries[index].value),
            isLast: index == entries.length - 1,
          ),
        ),
      ),
    );
  }

  IconData _detailIcon(String field) => switch (field) {
    'sid' => Icons.fingerprint_rounded,
    'threat_name' => Icons.warning_amber_rounded,
    'alert_type' => Icons.category_rounded,
    'tier' => Icons.layers_rounded,
    'status_action' => Icons.rule_rounded,
    'blocked' => Icons.shield_rounded,
    'date_local' || 'date_utc' => Icons.calendar_month_rounded,
    'time_local' || 'time_utc' => Icons.access_time_rounded,
    'timestamp' => Icons.event_rounded,
    'first_seen' => Icons.play_circle_outline_rounded,
    'last_seen' => Icons.stop_circle_outlined,
    'hit_count' => Icons.repeat_rounded,
    'source_ip' => Icons.call_made_rounded,
    'dest_ip' => Icons.call_received_rounded,
    'protocol' => Icons.hub_rounded,
    'source_port' => Icons.output_rounded,
    'dest_port' => Icons.input_rounded,
    _ => Icons.data_object_rounded,
  };

  String _formatFieldName(String field) {
    final spaced = field
        .replaceAllMapped(
          RegExp(r'([a-z0-9])([A-Z])'),
          (match) => '${match[1]} ${match[2]}',
        )
        .replaceAll(RegExp(r'[_-]+'), ' ')
        .trim();
    return spaced
        .split(RegExp(r'\s+'))
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1)}',
        )
        .join(' ');
  }

  String _formatTooltipFieldName(String field) => switch (field) {
    'source_ip' => S.of(context).sourceIp,
    'dest_ip' => S.of(context).destinationIp,
    'source_port' => S.of(context).sourcePort,
    'dest_port' => S.of(context).destinationPort,
    _ => _formatFieldName(field),
  };

  String _formatFieldValue(String field, dynamic value) {
    if (const {'timestamp', 'first_seen', 'last_seen'}.contains(field)) {
      return formatAlertDateTime(value) ?? value?.toString() ?? 'null';
    }
    if (value is Map || value is List) {
      return const JsonEncoder.withIndent('  ').convert(value);
    }
    return value?.toString() ?? 'null';
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String tooltipLabel,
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
      child: AppTooltip(
        message: '$tooltipLabel: $value',
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: AppColors.colorFF78D9C0.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(9),
              ),
              child: Icon(icon, color: AppColors.colorFF78D9C0, size: 17),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Text(
                textAlign: TextAlign.left,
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
                textAlign: TextAlign.left,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizCard(Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(color: color),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTooltip(
            message: S.of(context).readTheQuestionThenTap,
            child: Text(
              textAlign: TextAlign.justify,
              _currentQuestion.question,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(
            _currentQuestion.options.length,
            (index) => _buildQuizOption(index),
          ),
          if (_hasAnswered) ...[
            Divider(
              color: Colors.white.withValues(alpha: 0.2),
              thickness: 1.5,
              height: 30,
            ),
            const SizedBox(height: 7),
            Align(
              alignment: Alignment.centerLeft,
              child: _buildQuizExperienceStatus(),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.colorFF78D9C0.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.colorFF78D9C0.withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.tips_and_updates_rounded,
                    color: AppColors.colorFFFFC66D,
                    size: 19,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      _currentQuestion.explanation,
                      textAlign: TextAlign.justify,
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
      ),
    );
  }

  ExperienceAnswerResult get _quickLearningXpResult =>
      _selectedOption == _currentQuestion.correctIndex
      ? ExperienceAnswerResult.correct
      : ExperienceAnswerResult.incorrect;

  Future<void> _saveQuickLearningExperience() async {
    if (_selectedOption == null || _isSavingQuickLearningXp) return;
    setState(() {
      _isSavingQuickLearningXp = true;
      _quickLearningXpError = null;
    });
    try {
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.quickLearning,
        answerId: 'threat-quick-learning:$_quickLearningAttemptId',
        result: _quickLearningXpResult,
      );
      await ExperienceProgress.recordAnswer(
        answerId: 'threat-quick-learning:$_quickLearningAttemptId',
        result: _quickLearningXpResult,
      );
      if (!mounted) return;
      setState(() => _quickLearningXpSaved = true);
    } catch (error) {
      if (!mounted) return;
      setState(() => _quickLearningXpError = error);
    } finally {
      if (mounted) setState(() => _isSavingQuickLearningXp = false);
    }
  }

  Widget _buildQuizExperienceStatus() {
    if (_isSavingQuickLearningXp) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 13,
            height: 13,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          SizedBox(width: 7),
          Text(
            S.of(context).savingXp,
            style: TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      );
    }
    if (_quickLearningXpSaved) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.colorFFFFC857.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: AppColors.colorFFFFC857.withValues(alpha: 0.48),
          ),
        ),
        child: Text(
          '+${ExperienceProgress.pointsFor(_quickLearningXpResult)} XP earned',
          style: const TextStyle(
            color: AppColors.colorFFFFC857,
            fontSize: 10,
            fontWeight: FontWeight.w800,
          ),
        ),
      );
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_quickLearningXpError != null)
          Flexible(
            child: Text(
              'XP not saved: $_quickLearningXpError',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: Colors.orangeAccent, fontSize: 10),
            ),
          ),
        TextButton(
          onPressed: _saveQuickLearningExperience,
          child: Text(S.of(context).retryXp),
        ),
      ],
    );
  }

  Widget _buildQuizOption(int index) {
    final isSelected = _selectedOption == index;
    final isCorrect = index == _currentQuestion.correctIndex;
    var borderColor = Colors.white12;
    var backgroundColor = Colors.white.withValues(alpha: 0.035);

    if (_hasAnswered && isCorrect) {
      borderColor = AppColors.colorFF62D6A8;
      backgroundColor = AppColors.colorFF62D6A8.withValues(alpha: 0.12);
    } else if (_hasAnswered && isSelected) {
      borderColor = AppColors.colorFFFF7885;
      backgroundColor = AppColors.colorFFFF7885.withValues(alpha: 0.12);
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
                  await _saveQuickLearningExperience();
                  try {
                    await BadgeProgress.recordQuizAnswer();
                  } catch (error) {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Your answer was recorded, but badge progress could not be saved: $error',
                        ),
                        backgroundColor: AppColors.colorFF303038,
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
                  child: AppTooltip(
                    message: S.of(context).tapToChooseThisAnswer,
                    child: Text(
                      _currentQuestion.options[index],
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        height: 1.35,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 10),
                if (_hasAnswered && isCorrect)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: AppColors.colorFF62D6A8,
                    size: 19,
                  )
                else if (_hasAnswered && isSelected)
                  const Icon(
                    Icons.cancel_rounded,
                    color: AppColors.colorFFFF7885,
                    size: 19,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPill({
    required IconData icon,
    required String label,
    required Color color,
    String? tooltip,
  }) {
    final pill = Container(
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
    return tooltip == null ? pill : AppTooltip(message: tooltip, child: pill);
  }

  BoxDecoration _cardDecoration({required Color color}) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: [
          AppColors.colorFF1F1E31.withValues(alpha: 0.6),
          AppColors.colorFF1F1E31.withValues(alpha: 0.9),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withValues(alpha: 0.3), width: 0.7),
      boxShadow: [
        BoxShadow(
          color: color.withValues(alpha: 0.08),
          blurRadius: 18,
          offset: const Offset(0, 8),
        ),
      ],
    );
  }
}
