import 'dart:async';
import 'dart:ui';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_modern_animated_loader/flutter_animated_loader.dart';
import 'package:net_aware/generated/l10n.dart';
import 'app_colors.dart';

class OfflineBanner extends StatefulWidget {
  final Widget child;

  const OfflineBanner({super.key, required this.child});

  @override
  State<OfflineBanner> createState() => _OfflineBannerState();
}

class OfflineStatusScope extends InheritedWidget {
  final bool isOffline;
  final bool isChecking;
  final int navigationRevision;
  final int connectionRevision;
  final Future<void> Function() retry;
  final VoidCallback navigationCallback;

  const OfflineStatusScope({
    super.key,
    required this.isOffline,
    required this.isChecking,
    required this.navigationRevision,
    required this.connectionRevision,
    required this.retry,
    required this.navigationCallback,
    required super.child,
  });

  static bool isOfflineOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<OfflineStatusScope>()
          ?.isOffline ??
      false;

  static Future<void> retryOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<OfflineStatusScope>()!.retry();

  static bool isCheckingOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<OfflineStatusScope>()
          ?.isChecking ??
      false;

  static int navigationRevisionOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<OfflineStatusScope>()
          ?.navigationRevision ??
      0;

  static int connectionRevisionOf(BuildContext context) =>
      context
          .dependOnInheritedWidgetOfExactType<OfflineStatusScope>()
          ?.connectionRevision ??
      0;

  static void notifyNavigation(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<OfflineStatusScope>()
      ?.navigationCallback();

  @override
  bool updateShouldNotify(OfflineStatusScope oldWidget) =>
      isOffline != oldWidget.isOffline ||
      isChecking != oldWidget.isChecking ||
      navigationRevision != oldWidget.navigationRevision ||
      connectionRevision != oldWidget.connectionRevision;
}

class OfflineStaggerLoader extends StatelessWidget {
  final double size;

  const OfflineStaggerLoader({super.key, this.size = 42});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FlutterAnimatedLoader.staggerWave(
        color: AppColors.tierColors[0],
        size: size,
      ),
    );
  }
}

class OfflinePageMessage extends StatefulWidget {
  const OfflinePageMessage({super.key});

  @override
  State<OfflinePageMessage> createState() => _OfflinePageMessageState();
}

class _OfflinePageMessageState extends State<OfflinePageMessage> {
  Timer? _loadingTimer;
  bool _showLoading = true;
  int _lastNavigationRevision = -1;
  bool _lastChecking = true;

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final navigationRevision = OfflineStatusScope.navigationRevisionOf(context);
    final isChecking = OfflineStatusScope.isCheckingOf(context);
    if (_lastNavigationRevision != navigationRevision ||
        _lastChecking != isChecking) {
      _lastNavigationRevision = navigationRevision;
      _lastChecking = isChecking;
      _startLoading();
    }
  }

  @override
  void dispose() {
    _loadingTimer?.cancel();
    super.dispose();
  }

  void _startLoading() {
    _loadingTimer?.cancel();
    _showLoading = true;
    _loadingTimer = Timer(const Duration(milliseconds: 650), () {
      if (mounted) setState(() => _showLoading = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isChecking = OfflineStatusScope.isCheckingOf(context);
    final showLoading = _showLoading || isChecking;

    if (showLoading) {
      return SizedBox.expand(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 110),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                FlutterAnimatedLoader.staggerWave(
                  color: AppColors.tierColors[0],
                  size: 42,
                ),
                const SizedBox(height: 14),
                Text(
                  S.of(context).checking,
                  style: TextStyle(
                    color: AppColors.tierColors[0],
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SizedBox.expand(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 110),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.cloud_off_rounded,
                color: AppColors.tierColors[2],
                size: 46,
              ),
              const SizedBox(height: 14),
              Text(
                S.of(context).noInternetConnection,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.tierColors[2],
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                S.of(context).offlineContentAvailable,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.tierColors[2].withValues(alpha: 0.6),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                onPressed: isChecking
                    ? null
                    : () => OfflineStatusScope.retryOf(context),
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.tierColors[2].withValues(
                    alpha: 0.15,
                  ),
                  foregroundColor: AppColors.tierColors[2],
                  side: BorderSide(color: AppColors.tierColors[2]),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.refresh_rounded),
                label: Text(
                  S.of(context).tryAgain,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OfflineNavigationNotice extends StatelessWidget {
  const OfflineNavigationNotice({super.key});

  @override
  Widget build(BuildContext context) {
    if (!OfflineStatusScope.isOfflineOf(context)) {
      return const SizedBox.shrink();
    }

    return Padding(
      // Keep outer margin outside ClipRRect so the blur doesn't expand into the margin
      padding: const EdgeInsets.fromLTRB(15, 0, 15, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            decoration: BoxDecoration(
              color: AppColors.tierColors[2].withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.tierColors[2], width: 1),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.cloud_off_rounded,
                  color: AppColors.tierColors[2],
                  size: 17,
                ),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    S.of(context).noInternetConnection,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.tierColors[2],
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OfflineBannerState extends State<OfflineBanner> {
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  StreamSubscription<DatabaseEvent>? _firebaseConnectionSubscription;
  Timer? _offlineTransitionTimer;
  bool _isOffline = false;
  bool _isChecking = true;
  int _navigationRevision = 0;
  int _connectionRevision = 0;

  @override
  void initState() {
    super.initState();
    _checkInitialConnectivity();
    _subscription = Connectivity().onConnectivityChanged.listen(
      _updateStatus,
      onError: (_) => _showOfflineAfterDelay(),
    );
    try {
      _firebaseConnectionSubscription = FirebaseDatabase.instance
          .ref('.info/connected')
          .onValue
          .listen(
            (event) {
              if (event.snapshot.value == true) {
                _showOnlineAfterDelay();
              } else {
                _showOfflineAfterDelay();
              }
            },
            onError: (_) => _showOfflineAfterDelay(),
          );
    } catch (_) {
      // Connectivity checks remain available if Firebase is unavailable.
    }
  }

  Future<void> _checkInitialConnectivity() async {
    if (!mounted) return;
    try {
      final results = await Connectivity().checkConnectivity().timeout(
        const Duration(seconds: 3),
      );
      _updateStatus(results);
    } catch (_) {
      _showOfflineAfterDelay();
    }
  }

  void _updateStatus(List<ConnectivityResult> results) {
    final isOffline = results.contains(ConnectivityResult.none);
    if (isOffline) {
      _showOfflineAfterDelay();
    } else {
      _showOnlineAfterDelay();
    }
  }

  void _showOfflineAfterDelay() {
    _offlineTransitionTimer?.cancel();
    if (mounted) setState(() => _isChecking = true);
    _offlineTransitionTimer = Timer(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      setState(() {
        _isOffline = true;
        _isChecking = false;
      });
    });
  }

  void _showOnlineAfterDelay() {
    _offlineTransitionTimer?.cancel();
    if (mounted) setState(() => _isChecking = true);
    _offlineTransitionTimer = Timer(const Duration(milliseconds: 650), () {
      if (!mounted) return;
      setState(() {
        _isOffline = false;
        _isChecking = false;
        _connectionRevision++;
      });
    });
  }

  void _notifyNavigation() {
    if (!mounted) return;
    setState(() => _navigationRevision++);
  }

  Future<void> _retry() async {
    if (!mounted || _isChecking) return;
    setState(() {
      _isChecking = true;
      _isOffline = true;
    });
    try {
      final results = await Connectivity().checkConnectivity().timeout(
        const Duration(seconds: 3),
      );
      _updateStatus(results);
    } catch (_) {
      _showOfflineAfterDelay();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _firebaseConnectionSubscription?.cancel();
    _offlineTransitionTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OfflineStatusScope(
      isOffline: _isOffline,
      isChecking: _isChecking,
      navigationRevision: _navigationRevision,
      connectionRevision: _connectionRevision,
      retry: _retry,
      navigationCallback: _notifyNavigation,
      child: widget.child,
    );
  }
}
