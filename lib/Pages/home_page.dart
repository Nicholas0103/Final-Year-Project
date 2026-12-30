import 'package:net_aware/generated/l10n.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:firebase_database/firebase_database.dart';
import '../System/app_locale.dart';
import 'learn_page.dart';
import 'analytics_page.dart';
import 'threat_logs.dart';
import 'dart:ui';
import '../System/app_colors.dart';
import '../System/alert_date_utils.dart';
import 'badge_page.dart';
import '../Subpages/settings_page.dart';
import '../System/daily_task_progress.dart';
import '../System/experience_progress.dart';
import '../System/app_tooltip.dart';
import '../System/offline_banner.dart';

class SecurityDashboardApp extends StatelessWidget {
  const SecurityDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLocaleController.locale,
      builder: (context, locale, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (context) => S.of(context).netaware,
        locale: locale,
        localizationsDelegates: const [
          S.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: S.delegate.supportedLocales,
        builder: (context, child) =>
            OfflineBanner(child: child ?? const SizedBox()),
        theme: ThemeData(
          brightness: Brightness.dark,
          primarySwatch: Colors.deepOrange,
          scaffoldBackgroundColor: AppColors.colorFF171624,
          cardColor: AppColors.colorFF1E1E1E,
        ),
        home: const DashboardScreen(),
      ),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DatabaseReference _alertsRef = FirebaseDatabase.instance.ref('alerts');
  late Stream<DatabaseEvent> _alertsStream;
  Timer? _securityScoreTimer;
  Timer? _homeLoadTimeout;
  int _selectedIndex = 0;
  bool _homeLoadTimedOut = false;
  int _lastConnectionRevision = -1;
  late final Future<void> _experienceProgressReady;
  late Future<void> _dailyTasksReady;
  late String _dailyTaskDateKey;

  @override
  void initState() {
    super.initState();
    _experienceProgressReady = ExperienceProgress.load();
    _dailyTaskDateKey = DailyTaskProgress.dateKey(DateTime.now());
    _dailyTasksReady = DailyTaskProgress.load();
    _alertsStream = _alertsRef.onValue.asBroadcastStream();
    _startHomeLoadTimeout();
    _securityScoreTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (!mounted || _selectedIndex != 0) return;
      final today = DailyTaskProgress.dateKey(DateTime.now());
      if (_dailyTaskDateKey != today) {
        setState(() {
          _dailyTaskDateKey = today;
          _dailyTasksReady = DailyTaskProgress.load();
        });
      } else {
        setState(() {});
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final connectionRevision =
        OfflineStatusScope.connectionRevisionOf(context);
    if (_lastConnectionRevision != connectionRevision) {
      _lastConnectionRevision = connectionRevision;
      if (connectionRevision > 0 &&
          !OfflineStatusScope.isOfflineOf(context) &&
          !OfflineStatusScope.isCheckingOf(context)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          setState(() {
            _homeLoadTimedOut = false;
            _alertsStream = _alertsRef.onValue.asBroadcastStream();
          });
          _startHomeLoadTimeout();
        });
      }
    }
  }

  @override
  void dispose() {
    _securityScoreTimer?.cancel();
    _homeLoadTimeout?.cancel();
    super.dispose();
  }

  void _startHomeLoadTimeout() {
    _homeLoadTimeout?.cancel();
    _homeLoadTimeout = Timer(const Duration(seconds: 12), () {
      if (mounted) setState(() => _homeLoadTimedOut = true);
    });
  }

  static DateTime? _alertDate(Map<String, dynamic> alert) {
    return parseAlertDate(alert);
  }

  static String _alertText(
    Map<String, dynamic> alert,
    List<String> keys, {
    String fallback = '',
  }) {
    for (final key in keys) {
      final value = alert[key]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return fallback;
  }

  static bool _isBlocked(Map<String, dynamic> alert) {
    final value = alert['blocked'];
    return value == true || value?.toString().toLowerCase() == 'true';
  }

  static bool _latestIpBlocked(
    Iterable<Map<String, dynamic>> alerts,
    String sourceIp, {
    required bool fallback,
  }) {
    Map<String, dynamic>? latestIpAlert;
    DateTime? latestAlertDate;
    for (final alert in alerts) {
      final alertIp = _alertText(alert, ['source_ip', 'src_ip', 'srcIp']);
      if (alertIp.toLowerCase() != sourceIp.toLowerCase()) continue;

      final alertDate = _alertDate(alert);
      if (latestIpAlert == null ||
          (alertDate != null &&
              (latestAlertDate == null ||
                  !alertDate.isBefore(latestAlertDate))) ||
          (alertDate == null && latestAlertDate == null)) {
        latestIpAlert = alert;
        latestAlertDate = alertDate;
      }
    }

    final statusValue = latestIpAlert?['blocked'];
    return statusValue == null
        ? fallback
        : statusValue == true || statusValue.toString().toLowerCase() == 'true';
  }

  void _onBottomNavTapped(int index) {
    OfflineStatusScope.notifyNavigation(context);
    setState(() {
      _selectedIndex = index;
      final today = DailyTaskProgress.dateKey(DateTime.now());
      if (index == 0 && _dailyTaskDateKey != today) {
        _dailyTaskDateKey = today;
        _dailyTasksReady = DailyTaskProgress.load();
      }
    });
  }

  Future<void> _refreshAlerts() async {
    if (!mounted) return;
    setState(() {
      _homeLoadTimedOut = false;
      _alertsStream = _alertsRef.onValue.asBroadcastStream();
    });
    _startHomeLoadTimeout();
    try {
      await _alertsRef.get().timeout(const Duration(seconds: 12));
    } catch (error) {
      _homeLoadTimeout?.cancel();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Unable to refresh alerts: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.colorFF171624,
        elevation: 2,
        leadingWidth: 156,
        flexibleSpace: SafeArea(
          child: Center(
            child: Text(
              S.of(context).netaware,
              style:
                  Theme.of(context).appBarTheme.titleTextStyle ??
                  const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ),
        leading: FutureBuilder<void>(
          future: _experienceProgressReady,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return AppTooltip(
                message: 'Unable to load experience: ${snapshot.error}',
                child: const Icon(
                  Icons.error_outline_rounded,
                  color: Colors.redAccent,
                ),
              );
            }
            if (snapshot.connectionState != ConnectionState.done) {
              return const Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              );
            }
            return ValueListenableBuilder<int>(
              valueListenable: ExperienceProgress.totalXp,
              builder: (context, xp, child) {
                final level = ExperienceProgress.levelForXp(xp);
                final xpIntoLevel = xp % ExperienceProgress.xpPerLevel;
                final remainingXp = ExperienceProgress.xpPerLevel - xpIntoLevel;
                final progress = (xpIntoLevel / ExperienceProgress.xpPerLevel)
                    .clamp(0.0, 1.0);
                final accentColor = AppColors.tierColors[0];

                return Transform.translate(
                  offset: const Offset(0, -2),
                  child: AppTooltip(
                    message:
                        'Level $level · $xp total XP · $remainingXp XP to next level',
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 16),
                        child: Container(
                          width: 100,
                          height: 35,
                          decoration: BoxDecoration(
                            color: AppColors.colorFF171624,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: accentColor.withValues(alpha: 0.55),
                              width: 1,
                            ),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            alignment: Alignment.centerLeft,
                            children: [
                              // 1. XP Text + Progress Bar (Right side)
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 38,
                                  right: 12,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        '$xpIntoLevel/${ExperienceProgress.xpPerLevel}',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 8.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(4),
                                      child: LinearProgressIndicator(
                                        value: progress,
                                        minHeight: 5,
                                        backgroundColor: accentColor.withValues(
                                          alpha: 0.18,
                                        ),
                                        valueColor: AlwaysStoppedAnimation(
                                          accentColor,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                  ],
                                ),
                              ),

                              // 2. Level Badge Circle (Pinned flush left)
                              Positioned(
                                left: -1,
                                top: -1,
                                bottom: -1,
                                child: Container(
                                  width: 35,
                                  height: 35,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.colorFF171624,
                                    border: Border.all(
                                      color: accentColor.withValues(alpha: 0.6),
                                      width: 1,
                                    ),
                                  ),
                                  foregroundDecoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: accentColor.withValues(alpha: 0.15),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        S.of(context).lvl,
                                        style: TextStyle(
                                          color: accentColor,
                                          fontSize: 6.5,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 0.4,
                                          height: 1,
                                        ),
                                      ),
                                      const SizedBox(height: 1),
                                      Text(
                                        '$level',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          height: 1.05,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
        actions: [
          IconButton(
            tooltip: S.of(context).settings,
            padding: const EdgeInsets.only(left: 2, right: 10),
            icon: const Icon(Icons.settings_rounded, color: Colors.white),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsPage()),
            ),
          ),
        ],
      ),

      extendBody: true,
      body: _getBody(),

      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const OfflineNavigationNotice(),
          SizedBox(height: 5),
          Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  height: 90,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(25),
                    child: Stack(
                      children: [
                        BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.colorFF1F1E31.withValues(
                                alpha: 0.1,
                              ),
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                width: 1,
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: CustomNavButton(
                                  icon: Icons.home_rounded,
                                  label: S.of(context).navHome,
                                  index: 0,
                                  isSelected: _selectedIndex == 0,
                                  onTap: () => _onBottomNavTapped(0),
                                ),
                              ),
                              Expanded(
                                child: CustomNavButton(
                                  icon: Icons.list_alt_rounded,
                                  label: S.of(context).logs,
                                  index: 1,
                                  isSelected: _selectedIndex == 1,
                                  onTap: () => _onBottomNavTapped(1),
                                ),
                              ),
                              Expanded(
                                child: CustomNavButton(
                                  icon: Icons.insert_chart_rounded,
                                  label: S.of(context).navAnalytics,
                                  index: 2,
                                  isSelected: _selectedIndex == 2,
                                  onTap: () => _onBottomNavTapped(2),
                                ),
                              ),
                              Expanded(
                                child: CustomNavButton(
                                  icon: Icons.category_rounded,
                                  label: S.of(context).navLearn,
                                  index: 3,
                                  isSelected: _selectedIndex == 3,
                                  onTap: () => _onBottomNavTapped(3),
                                ),
                              ),
                              Expanded(
                                child: CustomNavButton(
                                  icon: Icons.workspace_premium_rounded,
                                  label: S.of(context).navBadge,
                                  index: 4,
                                  isSelected: _selectedIndex == 4,
                                  onTap: () => _onBottomNavTapped(4),
                                ),
                              ),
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
        ],
      ),
    );
  }

  Widget _homeCard() {
    if (OfflineStatusScope.isOfflineOf(context) ||
        OfflineStatusScope.isCheckingOf(context)) {
      return const OfflinePageMessage();
    }

    return RefreshIndicator(
      color: AppColors.refreshIndicatorColor,
      backgroundColor: AppColors.refreshIndicatorBackgroundColor,
      onRefresh: _refreshAlerts,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 14),
            StreamBuilder<DatabaseEvent>(
              stream: _alertsStream,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  _homeLoadTimeout?.cancel();
                  return SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.6,
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.error_outline_rounded,
                            color: Colors.orangeAccent,
                            size: 32,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Unable to load alerts: ${snapshot.error}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.white70),
                          ),
                          const SizedBox(height: 10),
                          TextButton.icon(
                            onPressed: _refreshAlerts,
                            icon: const Icon(Icons.refresh_rounded),
                            label: Text(S.of(context).retry),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  if (_homeLoadTimedOut) {
                    return SizedBox(
                      height: (MediaQuery.sizeOf(context).height - 180).clamp(
                        320.0,
                        720.0,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const OfflineStaggerLoader(size: 42),
                            const SizedBox(height: 10),
                            Text(
                              S.of(context).stillWaitingForAlertData,
                              style: TextStyle(
                                color: Colors.white70,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              S.of(context).checkYourConnectionThenTry,
                              style: TextStyle(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 10),
                            TextButton.icon(
                              onPressed: _refreshAlerts,
                              icon: const Icon(Icons.refresh_rounded),
                              label: Text(S.of(context).retry),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                  return SizedBox(
                    height: (MediaQuery.sizeOf(context).height - 180).clamp(
                      320.0,
                      720.0,
                    ),
                    child: const OfflineStaggerLoader(),
                  );
                }

                _homeLoadTimeout?.cancel();
                final data = snapshot.data?.snapshot.value;
                final alertList = <Map<String, dynamic>>[];
                int blockedCount = 0;

                if (data != null && data is Map) {
                  data.forEach((_, value) {
                    if (value is Map) {
                      final item = Map<String, dynamic>.from(
                        value.map(
                          (key, fieldValue) =>
                              MapEntry(key.toString(), fieldValue),
                        ),
                      );
                      alertList.add(item);
                      if (_isBlocked(item)) blockedCount++;
                    }
                  });
                }

                final now = DateTime.now();
                final sortedAlerts = alertList.toList()
                  ..sort((first, second) {
                    final firstDate = _alertDate(first);
                    final secondDate = _alertDate(second);
                    if (firstDate == null) return secondDate == null ? 0 : 1;
                    if (secondDate == null) return -1;
                    return secondDate.compareTo(firstDate);
                  });
                final recentAlerts = sortedAlerts.where((alert) {
                  final date = _alertDate(alert);
                  if (date == null) return false;
                  final age = now.difference(date);
                  return !age.isNegative && age <= const Duration(minutes: 10);
                }).toList();

                var riskPenalty = 0.0;
                for (final alert in recentAlerts) {
                  final tier =
                      int.tryParse(alert['tier']?.toString() ?? '') ?? 1;
                  final blocked =
                      _isBlocked(alert) || (alert['blocked'] == true);

                  if (tier == 1) {
                    if (blocked) {
                      riskPenalty += 2.0;
                    } else {
                      riskPenalty += 4.0;
                    }
                  } else if (tier == 2) {
                    if (blocked) {
                      riskPenalty += 5.0;
                    } else {
                      riskPenalty += 10.0;
                    }
                  } else if (tier >= 3) {
                    if (blocked) {
                      riskPenalty += 10.0;
                    } else {
                      riskPenalty += 21.0;
                    }
                  }
                }
                final securityScore = (100 - riskPenalty).clamp(0, 100).toInt();
                final recentThreats = sortedAlerts.take(3).toList();

                return Padding(
                  padding: const EdgeInsets.fromLTRB(5, 0, 5, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        S.of(context).niceToSeeYouUser,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                        textHeightBehavior: TextHeightBehavior(
                          applyHeightToFirstAscent: false,
                          applyHeightToLastDescent: false,
                        ),
                      ),

                      const SizedBox(height: 3),
                      Text(
                        S.of(context).yourNetworkSecurityAtA,
                        style: TextStyle(color: Colors.white60, fontSize: 13),
                      ),
                      const SizedBox(height: 18),
                      _buildSecurityScoreCard(
                        securityScore,
                        recentAlerts.length,
                      ),
                      const SizedBox(height: 16),
                      _buildMetricsRow(alertList.length, blockedCount),
                      const SizedBox(height: 9),
                      Divider(
                        color: Colors.white.withValues(alpha: 0.2),
                        thickness: 1.5,
                        height: 30,
                      ),
                      const SizedBox(height: 9),
                      _buildLatestThreatCard(recentThreats),
                      const SizedBox(height: 20),
                      _buildDailyTaskCard(),

                      const SizedBox(height: 100),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyTaskCard() {
    return ValueListenableBuilder<DailyTaskStatus>(
      valueListenable: DailyTaskProgress.status,
      builder: (context, status, child) {
        return FutureBuilder<void>(
          future: _dailyTasksReady,
          builder: (context, snapshot) {
            final now = DateTime.now();
            final timeLeft = DateTime(
              now.year,
              now.month,
              now.day + 1,
            ).difference(now);
            final timeLabel = timeLeft.inHours == 0
                ? S.of(context).minutesLeft(timeLeft.inMinutes)
                : S
                      .of(context)
                      .hoursMinutesLeft(
                        timeLeft.inHours,
                        timeLeft.inMinutes.remainder(60),
                      );
            final summary = status.bonusAwarded
                ? S.of(context).bothTasksDoneXpEarned
                : status.allTasksCompleted
                ? S.of(context).bothTasksDoneBonusReady
                : S
                      .of(context)
                      .completedTasksFinishBoth(status.completedTaskCount);
            final progress = status.completedTaskCount / 2;

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.colorFF79C8FF.withValues(alpha: 0.15),
                    AppColors.colorFF79C8FF.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColors.colorFF79C8FF.withValues(alpha: 0.4),
                  width: 1,
                ),
                /*boxShadow: [
                  BoxShadow(
                    color: AppColors.colorFF79C8FF.withValues(alpha: 0.08),
                    blurRadius: 22,
                    offset: const Offset(0, 9),
                  ),
                ],*/
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.colorFF79C8FF.withValues(
                            alpha: 0.14,
                          ),

                          borderRadius: BorderRadius.circular(15),
                        ),

                        child: Icon(
                          status.allTasksCompleted
                              ? Icons.task_alt_rounded
                              : Icons.today_rounded,
                          color: AppColors.colorFF79C8FF,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              S.of(context).earn500xp,
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.3,
                              ),
                            ),
                            SizedBox(height: 0),
                            Text(
                              S.of(context).dailyTasks,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.colorFF79C8FF,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: AppColors.colorFF79C8FF.withValues(
                            alpha: 0.12,
                          ),
                          border: Border.all(
                            color: AppColors.colorFF79C8FF.withValues(
                              alpha: 0.3,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              color: AppColors.colorFF79C8FF.withValues(
                                alpha: 0.9,
                              ),
                              size: 13,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              timeLabel,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      backgroundColor: Colors.white12,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        AppColors.colorFF79C8FF,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final swipeTile = _buildDailyTaskTile(
                        S.of(context).swipeCardGame,
                        status.swipeGameCompleted,
                      );
                      final quickSpotTile = _buildDailyTaskTile(
                        S.of(context).decisionSpotChallenge,
                        status.quickSpotCompleted,
                      );
                      if (constraints.maxWidth < 370) {
                        return Column(
                          children: [
                            swipeTile,
                            const SizedBox(height: 13),
                            quickSpotTile,
                          ],
                        );
                      }
                      return Row(
                        children: [
                          Expanded(child: swipeTile),
                          const SizedBox(width: 8),
                          Expanded(child: quickSpotTile),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 11),
                  Padding(
                    padding: const EdgeInsets.only(left: 5),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            summary,
                            style: TextStyle(
                              color: status.bonusAwarded
                                  ? AppColors.colorFF79C8FF
                                  : Colors.white60,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (status.allTasksCompleted && !status.bonusAwarded)
                          TextButton(
                            onPressed: _retryDailyBonus,
                            child: Text(S.of(context).retryBonus),
                          ),
                      ],
                    ),
                  ),

                  if (snapshot.hasError) ...[
                    const SizedBox(height: 5),
                    Text(
                      S
                          .of(context)
                          .couldNotLoadDailyProgress(snapshot.error.toString()),
                      style: const TextStyle(
                        color: Colors.orangeAccent,
                        fontSize: 10,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _dailyTasksReady = DailyTaskProgress.load();
                          });
                        },
                        child: Text(S.of(context).retryLoading),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildDailyTaskTile(String title, bool completed) {
    final isSwipeTask = title == S.of(context).swipeCardGame;
    final icon = isSwipeTask ? Icons.swipe_rounded : Icons.visibility_rounded;
    final accent = isSwipeTask
        ? AppColors.tierColors[1]
        : AppColors.colorFFFF6B9C;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => _onBottomNavTapped(3),
        child: Ink(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 11),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              /*colors: [
                Color.lerp(
                  accent.withValues(alpha: 0.1),
                  Colors.transparent,
                  //AppColors.colorFF171A24.withValues(alpha: 0.92),
                  0.9,
                )!,

                Colors.transparent,
              ],*/
              colors: [
                accent.withValues(alpha: 0.2),
                accent.withValues(alpha: 0.01),
              ],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: accent.withValues(alpha: 0.3)),
          ),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: accent, size: 19),
              ),
              const SizedBox(width: 9),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: accent.withValues(alpha: 0.7),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      completed
                          ? S.of(context).completedToday
                          : S.of(context).navigateToPlay,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 5),
              Icon(
                completed
                    ? Icons.check_circle_rounded
                    : Icons.arrow_forward_ios_rounded,
                color: completed ? accent : Colors.white54,
                size: completed ? 20 : 12,
              ),
              const SizedBox(width: 5),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _retryDailyBonus() async {
    try {
      await DailyTaskProgress.retryBonus();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not claim the daily bonus: $error'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildSecurityScoreCard(int score, int recentAlertCount) {
    final scoreColor = score >= 80
        ? AppColors.tierColors[0]
        : score >= 50
        ? AppColors.tierColors[1]
        : AppColors.tierColors[2];
    final String scoreDescription = score >= 80
        ? S.of(context).strongProtection
        : score >= 50
        ? S.of(context).stayAlert
        : S.of(context).threatLevelElevated;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            (score >= 80
                    ? AppColors.tierSecondaryColors[0]
                    : score >= 50
                    ? AppColors.tierSecondaryColors[1]
                    : AppColors.tierSecondaryColors[2])
                .withValues(alpha: 0.8),
            AppColors.colorFF171624.withValues(alpha: 0.2),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scoreColor.withValues(alpha: 0.75), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 10),
          Text(
            '$score%',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 72,
              fontWeight: FontWeight.w600,
              height: 0.98,
              letterSpacing: -2,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            score >= 80
                ? S.of(context).yourNetworkIsCurrentlySafe
                : score >= 50
                ? S.of(context).yourNetworkNeedsAttention
                : S.of(context).yourNetworkIsAtElevated,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 15),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: score / 100,
              minHeight: 16,
              backgroundColor: AppColors.colorFF171725,
              valueColor: AlwaysStoppedAnimation<Color>(scoreColor),
            ),
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: Text(
                  recentAlertCount == 0
                      ? S.of(context).noThreatsInTheLast
                      : '$recentAlertCount recent alert${recentAlertCount == 1 ? '' : 's'} · last 10 min',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                scoreDescription,
                style: TextStyle(
                  color: scoreColor,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          /*Text(S.of(context).blockedTier3ThreatsDo,
            style: TextStyle(color: Colors.white54, fontSize: 10),
          ),*/
        ],
      ),
    );
  }

  Widget _buildMetricsRow(int total, int blocked) {
    return Row(
      children: [
        Expanded(
          child: _buildMetricTile(
            S.of(context).alertsCaptured,
            "$total",
            AppColors.colorFFFFC66D,
            Icons.warning_amber_rounded,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildMetricTile(
            S.of(context).ipsBlocked,
            "$blocked",
            AppColors.colorFF78D9A8,
            Icons.shield_outlined,
          ),
        ),
      ],
    );
  }

  Widget _buildMetricTile(
    String title,
    String count,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topLeft,
          child: SizedBox(
            width: constraints.maxWidth,
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned(
                  top: -5,
                  right: -20,
                  child: IgnorePointer(
                    child: Icon(
                      icon,
                      size: 80,
                      color: Colors.white.withValues(alpha: 0.07),
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 20,
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    Text(
                      count,
                      style: TextStyle(
                        color: color,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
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

  /* old code
  Widget _buildLatestThreatCard(Map<String, dynamic>? alert) {
    final hasAlert = alert != null;
    final tier = int.tryParse(alert?['tier']?.toString() ?? '') ?? 1;
    final sourceIp = alert == null
        ? ''
        : _alertText(alert, [
            'source_ip',
            'src_ip',
            'srcIp',
          ], fallback: S.of(context).unknownSource);
    final blocked =
        alert != null &&
        _latestIpBlocked(alerts, sourceIp, fallback: _isBlocked(alert));
    final title = alert == null
        ? S.of(context).noRecentThreats
        : _alertText(alert, [
            'threat_name',
            'message',
            'alert_type',
          ], fallback: S.of(context).threatDetected);
    final protocol = alert == null
        ? ''
        : _alertText(alert, ['protocol'], fallback: 'IP').toUpperCase();
    final date = alert == null ? null : _alertDate(alert);
    final tierColor = AppColors.tierColors[tier.clamp(1, 3).toInt() - 1];
    final statusColor = blocked ? AppColors.colorFF78D9A8 : Colors.orangeAccent;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.colorFF222633, AppColors.colorFF191B24],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: hasAlert
              ? tierColor.withValues(alpha: 0.32)
              : Colors.white.withValues(alpha: 0.08),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: AppColors.colorFF78D9C0.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Icon(
                  Icons.radar_rounded,
                  color: AppColors.colorFF78D9C0,
                  size: 19,
                ),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).latestActivity,
                      style: TextStyle(
                        color: Colors.white54,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      S.of(context).mostRecentThreat,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton.icon(
                onPressed: () => _onBottomNavTapped(1),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.colorFF8DE0CB,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 8,
                  ),
                  backgroundColor: const Color(
                    AppColors.colorFF78D9C0,
                  ).withValues(alpha: 0.1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(
                      color: AppColors.colorFF78D9C0.withValues(alpha: 0.2),
                    ),
                  ),
                ),
                icon: const Icon(Icons.list_alt_rounded, size: 15),
                label: Text(S.of(context).logs,
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          if (!hasAlert)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.035),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: AppColors.colorFF78D9C0,
                    size: 19,
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      S.of(context).allQuietNewAlertsWill,
                      style: TextStyle(color: Colors.white60, fontSize: 12),
                    ),
                  ),
                ],
              ),
            )
          else ...[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                            height: 1.25,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _threatBadge(
                        'TIER ${tier.clamp(1, 3)}',
                        tierColor,
                        Icons.bolt_rounded,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: [
                      _threatBadge(
                        blocked ? S.of(context).ipsBlocked2 : S.of(context).notBlocked,
                        statusColor,
                        blocked
                            ? Icons.verified_user_rounded
                            : Icons.warning_amber_rounded,
                      ),
                      _threatBadge(
                        sourceIp,
                        AppColors.colorFFB8C2D8,
                        Icons.lan_rounded,
                      ),
                      if (protocol.isNotEmpty)
                        _threatBadge(
                          protocol,
                          AppColors.colorFFB8C2D8,
                          Icons.swap_vert_rounded,
                        ),
                      _threatBadge(
                        _relativeTime(date),
                        AppColors.colorFFB8C2D8,
                        Icons.schedule_rounded,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  */

  Widget _buildLatestThreatCard(List<Map<String, dynamic>> alerts) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.colorFFA47FFF.withValues(alpha: 0.15),
            AppColors.colorFFA47FFF.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.colorFFA47FFF.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppColors.colorFFA47FFF.withValues(alpha: 0.14),

                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(
                  Icons.shield_rounded,
                  color: AppColors.colorFFA47FFF,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).latestActivity,
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.3,
                      ),
                    ),
                    Text(
                      S.of(context).recentThreats,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.colorFFA47FFF,
                      ),
                    ),
                  ],
                ),
              ),
              Material(
                color: AppColors.colorFFA47FFF.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(18),
                child: InkWell(
                  onTap: () => _onBottomNavTapped(1),
                  borderRadius: BorderRadius.circular(18),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: AppColors.colorFFA47FFF.withValues(alpha: 0.01),
                      border: Border.all(
                        color: AppColors.colorFFA47FFF.withValues(alpha: 0.4),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          S.of(context).viewLogs,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: AppColors.colorFFA47FFF,
                          size: 10,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          if (alerts.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
              decoration: BoxDecoration(
                color: AppColors.colorFF171624.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: AppColors.colorFF78D9C0,
                    size: 19,
                  ),
                  SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      S.of(context).allQuietNewAlertsWill,
                      style: TextStyle(color: Colors.white60, fontSize: 12),
                    ),
                  ),
                ],
              ),
            )
          else
            Column(
              children: [
                for (final entry in alerts.take(3).toList().asMap().entries)
                  _buildRecentThreatTile(
                    entry.value,
                    entry.key == alerts.length - 1,
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildRecentThreatTile(Map<String, dynamic> alert, bool isLast) {
    final parsedTier = int.tryParse(alert['tier']?.toString() ?? '') ?? 1;
    final tier = parsedTier.clamp(1, 3).toInt();
    //final tierColor = AppColors.tierColors[tier - 1];
    final sourceIp = _alertText(alert, [
      'source_ip',
      'src_ip',
      'srcIp',
    ], fallback: S.of(context).unknownSource);
    final title = _alertText(alert, [
      'threat_name',
      'title',
      'alert_type',
      'message',
    ], fallback: S.of(context).threatDetected);

    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: isLast ? 3 : 12),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      /*decoration: BoxDecoration(
        color: AppColors.colorFF171A24.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: tierColor.withValues(alpha: 0.4)),
      ),*/
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            //AppColors.tierSecondaryColors[tier - 1].withValues(alpha: 0.7),
            //AppColors.tierSecondaryColors[tier - 1].withValues(alpha: 0.0),
            AppColors.colorFFDFDFDF.withValues(alpha: 0.1),
            AppColors.colorFFDFDFDF.withValues(alpha: 0.05),
          ],
        ),

        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.colorFFDFDFDF.withValues(alpha: 0.4),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'IP: $sourceIp',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              /*badge('Tier $tier', tierColor, Icons.bolt_rounded),*/
              /*Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  //color: AppColors.colorFF171624.withValues(alpha: 0.5),
                  color: Colors.transparent,s
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: AppColors.tierColors[tier - 1].withValues(
                      alpha: 0.6,
                    ),
                    width: 1,
                  ),
                ),
                child: Text(
                  'Tier $tier',
                  style: TextStyle(
                    color: AppColors.tierColors[tier - 1].withValues(
                      alpha: 0.8,
                    ),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),*/
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: AppColors.colorFFDFDFDF.withValues(alpha: 0.4),
                    width: 1,
                  ),
                ),
                child: Text(
                  'TIER $tier',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              /*badge(
                isBlocked ? 'Blocked' : 'Unblocked',
                statusColor,
                isBlocked ? Icons.block_rounded : Icons.check_rounded,
              ),*/
            ],
          ),
        ],
      ),
    );
  }

  Widget _getBody() {
    return IndexedStack(
      index: _selectedIndex,
      children: [
        _homeCard(),
        ThreatLogsPage(),
        AnalyticsPage(),
        const LearnPage(),
        BadgePage(),
      ],
    );
  }
}

class ScamTrainingModal extends StatefulWidget {
  final Map<String, dynamic> alert;
  const ScamTrainingModal({super.key, required this.alert});

  @override
  State<ScamTrainingModal> createState() => _ScamTrainingModalState();
}

class _ScamTrainingModalState extends State<ScamTrainingModal> {
  int? selectedOption;
  bool isSubmitted = false;

  Widget _buildTrainingBlockStatus(String sourceIp, bool fallbackStatus) {
    return StreamBuilder<DatabaseEvent>(
      stream: FirebaseDatabase.instance.ref('alerts').onValue,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text(
            S.of(context).blockingStatusUnavailable,
            style: TextStyle(color: Colors.orangeAccent),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text(
            S.of(context).checkingFirewallStatus,
            style: TextStyle(color: Colors.white70),
          );
        }

        final alertList = <Map<String, dynamic>>[];
        final alerts = snapshot.data?.snapshot.value;
        if (alerts is Map) {
          alerts.forEach((_, value) {
            if (value is! Map) return;
            alertList.add(
              Map<String, dynamic>.from(
                value.map(
                  (key, fieldValue) => MapEntry(key.toString(), fieldValue),
                ),
              ),
            );
          });
        }

        final isBlocked = _DashboardScreenState._latestIpBlocked(
          alertList,
          sourceIp,
          fallback: fallbackStatus,
        );
        return Text(
          'Blocking status: ${isBlocked ? S.of(context).blockedByFirewall : S.of(context).notBlocked2}',
          style: TextStyle(
            color: isBlocked ? Colors.greenAccent : Colors.orangeAccent,
            fontWeight: FontWeight.bold,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final msg = _DashboardScreenState._alertText(widget.alert, [
      'threat_name',
      'message',
    ], fallback: S.of(context).threatDetected2);
    final srcIp = _DashboardScreenState._alertText(widget.alert, [
      'source_ip',
      'src_ip',
      'srcIp',
    ], fallback: 'Unknown');
    final proto = _DashboardScreenState._alertText(widget.alert, [
      'protocol',
    ], fallback: 'ICMP');
    final fallbackStatus = _DashboardScreenState._isBlocked(widget.alert);

    return Padding(
      padding: EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.school, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                    S.of(context).cybersecurityAntiscamKnowledgeCard,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.amber,
                    ),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(color: Colors.grey),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.deepOrange.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.deepOrange),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.warning, color: Colors.deepOrange),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        msg,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(color: Colors.white24, height: 20),
                Text(
                  "Malicious source IP: $srcIp",
                  style: const TextStyle(color: Colors.white70),
                ),
                Text(
                  "Protocol type: $proto",
                  style: const TextStyle(color: Colors.white70),
                ),
                _buildTrainingBlockStatus(srcIp, fallbackStatus),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 2. Threat analysis
          const Text(
            "📖 Attack mechanism analysis (Security Insights)",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 46, 46, 46),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              'ICMP ping scan (ping probing) is often the first step attackers take in a network attack.\n\n ${S.of(context).attackersSendALargeNumber}',
              style: TextStyle(
                color: Colors.white70,
                height: 1.5,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.colorFF2C2C2C,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "🧠 In-class micro-quiz (Micro-Quiz):",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  S.of(context).ifYourPersonalComputerOr,
                  style: TextStyle(fontSize: 13, height: 1.3),
                ),
                const SizedBox(height: 12),

                // Option 1
                _buildQuizOption(
                  index: 0,
                  text: S.of(context).aThisWillDirectlyDamage,
                  isCorrect: false,
                ),
                const SizedBox(height: 8),

                // Option 2
                _buildQuizOption(
                  index: 1,
                  text: S.of(context).bItExposesTheHost,
                  isCorrect: true,
                ),
                const SizedBox(height: 8),

                // Option 3
                _buildQuizOption(
                  index: 2,
                  text: S.of(context).cItWillAutomaticallyLeak,
                  isCorrect: false,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Submit button / result message
          if (isSubmitted) ...[
            Container(
              padding: const EdgeInsets.all(12),
              width: double.infinity,
              decoration: BoxDecoration(
                color: selectedOption == 1
                    ? Colors.green.shade900.withValues(alpha: 0.5)
                    : Colors.red.shade900.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                selectedOption == 1
                    ? "🎉 Correct! Your IPS firewall automatically blocked this IP, effectively cutting off the attacker's further probing."
                    : "❌ Incorrect. ICMP ping is mainly reconnaissance; exposing your online status makes devices highly vulnerable to attack.",
                style: const TextStyle(fontSize: 12, color: Colors.white),
              ),
            ),
            const SizedBox(height: 12),
          ],

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber,
                foregroundColor: Colors.black,
              ),
              onPressed: selectedOption == null
                  ? null
                  : () {
                      setState(() {
                        isSubmitted = true;
                      });
                    },
              child: Text(
                isSubmitted
                    ? S.of(context).finishLearning
                    : S.of(context).submitAnswer,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizOption({
    required int index,
    required String text,
    required bool isCorrect,
  }) {
    final bool isSelected = selectedOption == index;
    Color borderColor = Colors.grey.shade700;

    if (isSubmitted) {
      if (isCorrect) borderColor = Colors.greenAccent;
      if (isSelected && !isCorrect) borderColor = Colors.redAccent;
    } else if (isSelected) {
      borderColor = Colors.amber;
    }

    return InkWell(
      onTap: isSubmitted
          ? null
          : () {
              setState(() {
                selectedOption = index;
              });
            },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.amber.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor, width: isSelected ? 1.5 : 1.0),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: isSelected ? Colors.amber : Colors.grey,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 12))),
          ],
        ),
      ),
    );
  }
}

class CustomNavButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final bool isSelected;
  final VoidCallback onTap;

  const CustomNavButton({
    super.key,
    required this.icon,
    required this.label,
    required this.index,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = Colors.white;
    final defaultColor = Colors.white54;
    final color = isSelected ? activeColor : defaultColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: double.infinity,
        height: 65,
        padding: const EdgeInsets.only(top: 5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: isSelected ? Colors.transparent : Colors.transparent,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 4),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(fontSize: 11, color: color),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
