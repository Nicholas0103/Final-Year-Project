import 'package:flutter/material.dart';
import '../System/app_colors.dart';

import '../System/notification_preferences.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool? _notificationsEnabled;
  bool _isSaving = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _loadPreference();
  }

  Future<void> _loadPreference() async {
    try {
      final enabled = await NotificationPreferences.loadEnabled();
      if (!mounted) return;
      setState(() {
        _notificationsEnabled = enabled;
        _loadError = null;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() => _loadError = 'Unable to load settings: $error');
    }
  }

  Future<void> _setNotificationsEnabled(bool enabled) async {
    setState(() => _isSaving = true);
    try {
      await NotificationPreferences.setEnabled(enabled);
      if (!mounted) return;
      setState(() {
        _notificationsEnabled = enabled;
        _isSaving = false;
      });
      _showNotificationFeedback(enabled: enabled);
    } catch (error) {
      if (!mounted) return;
      setState(() => _isSaving = false);
      _showNotificationFeedback(error: error);
    }
  }

  void _showNotificationFeedback({bool? enabled, Object? error}) {
    final success = error == null;
    final color = success
        ? enabled == true
              ? AppColors.colorFF78D9A8
              : AppColors.colorFF9AA7FF
        : AppColors.colorFFFF7885;
    final icon = success
        ? enabled == true
              ? Icons.notifications_active_rounded
              : Icons.notifications_off_rounded
        : Icons.error_outline_rounded;
    final title = success
        ? enabled == true
              ? 'Notifications enabled'
              : 'Notifications disabled'
        : 'Could not update notifications';
    final message = success
        ? enabled == true
              ? 'You\'ll receive alert notifications on this device.'
              : 'Alert notifications are turned off on this device.'
        : error.toString();

    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          padding: EdgeInsets.zero,
          duration: Duration(seconds: success ? 3 : 5),
          content: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withValues(alpha: 0.55)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.2),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(icon, color: color, size: 23),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        message,
                        maxLines: success ? 2 : 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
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

  @override
  Widget build(BuildContext context) {
    final notificationsEnabled = _notificationsEnabled;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.chevron_left_rounded, size: 25),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.colorFF1F1E31,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.lerp(
                    AppColors.colorFF242338,
                    AppColors.colorFFB8B8C2,
                    0.2,
                  )!,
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
                  padding: EdgeInsets.only(left: 5, right: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Notifications',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Choose whether NetAware can send alert notifications to this device.',
                        textAlign: TextAlign.justify,
                        style: TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                if (notificationsEnabled == null && _loadError == null)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: CircularProgressIndicator(),
                    ),
                  )
                else if (_loadError != null)
                  Container(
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
                        Text(
                          _loadError!,
                          style: const TextStyle(color: Colors.redAccent),
                        ),
                        TextButton(
                          onPressed: _loadPreference,
                          child: const Text('Try again'),
                        ),
                      ],
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 5,
                      bottom: 7,
                    ),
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
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      secondary: Icon(
                        notificationsEnabled == true
                            ? Icons.notifications_active_rounded
                            : Icons.notifications_off_rounded,
                        color: notificationsEnabled == true
                            ? AppColors.colorFF78D9A8
                            : AppColors.colorFF9AA7FF,
                      ),
                      title: const Text(
                        'Alert notifications',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Padding(
                        padding: EdgeInsets.only(right: 10),
                        child: Text(
                          _isSaving
                              ? 'Updating…'
                              : notificationsEnabled == true
                              ? 'You can receive alert notifications.'
                              : 'Alert notifications are turned off.',
                          textAlign: TextAlign.justify,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      value: notificationsEnabled == true,
                      activeColor: AppColors.tierColors[0],
                      activeTrackColor: AppColors.tierColors[0].withValues(
                        alpha: 0.4,
                      ),
                      inactiveThumbColor: AppColors.colorFF9AA7FF,
                      inactiveTrackColor: AppColors.colorFF9AA7FF.withValues(
                        alpha: 0.2,
                      ),
                      onChanged: _isSaving ? null : _setNotificationsEnabled,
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
