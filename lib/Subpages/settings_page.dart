import 'package:net_aware/generated/l10n.dart';
import 'package:flutter/material.dart';
import '../System/app_colors.dart';

import '../System/app_locale.dart';
import '../Services/notification_preferences.dart';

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

  Future<void> _setLanguage(String? languageCode) async {
    if (languageCode == null) return;
    try {
      await AppLocaleController.setLanguage(languageCode);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(S.of(context).couldNotSaveLanguage)),
        );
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
              ? S.of(context).notificationsEnabled
              : S.of(context).notificationsDisabled
        : S.of(context).couldNotUpdateNotifications;
    final message = success
        ? enabled == true
              ? 'You\'ll receive alert notifications on this device.'
              : S.of(context).alertNotificationsAreTurnedOff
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
          tooltip: S.of(context).back,
          onPressed: () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.chevron_left_rounded, size: 25),
        ),
        title: Text(
          S.of(context).settings,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.colorFF1F1E31,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.lerp(
                    AppColors.colorFF242338,
                    AppColors.colorFFB8B8C2,
                    0.16,
                  )!,
                  AppColors.colorFF242338,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: AppColors.colorFFB8B8C2.withValues(alpha: 0.6),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.colorFFB8B8C2.withValues(alpha: 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row with glowing icon badge
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.colorFFB8B8C2.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.translate_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).appLanguage,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            S.of(context).chooseAppLanguage,
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 12,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                // Sleek custom-styled dropdown
                DropdownButtonFormField<String>(
                  value: AppLocaleController.locale.value.languageCode,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.colorFFB8B8C2,
                    size: 20,
                  ),
                  dropdownColor: AppColors.colorFF1F1E31,
                  borderRadius: BorderRadius.circular(16),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: AppColors.colorFF1F1E31.withValues(alpha: 0.85),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: AppColors.colorFFB8B8C2.withValues(alpha: 0.4),
                        width: 0.8,
                      ),
                    ),
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 'en',
                      child: Text(
                        S.of(context).english,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.white70,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'ms',
                      child: Text(
                        S.of(context).bahasaMelayu,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.white70,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    DropdownMenuItem(
                      value: 'zh',
                      child: Text(
                        S.of(context).chinese,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.white70,
                          fontSize: 14,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                  onChanged: _setLanguage,
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),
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
              boxShadow: [
                BoxShadow(
                  color: AppColors.colorFFB8B8C2.withValues(alpha: 0.1),
                  blurRadius: 20,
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
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.colorFFB8B8C2.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        notificationsEnabled == true
                            ? Icons.notifications_active_rounded
                            : Icons.notifications_off_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),

                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            S.of(context).notifications,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: Text(
                              S.of(context).chooseWhetherNetawareCanSend,
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.justify,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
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
                          child: Text(S.of(context).tryAgain),
                        ),
                      ],
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.only(
                      left: 16,
                      right: 16,
                      top: 0,
                      bottom: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.colorFF1F1E31.withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.colorFFB8B8C2.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        S.of(context).alertNotifications,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          _isSaving
                              ? 'Updating…'
                              : notificationsEnabled == true
                              ? S.of(context).youCanReceiveAlertNotifications
                              : S.of(context).alertNotificationsAreTurnedOff2,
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
                        alpha: 0.35,
                      ),
                      inactiveThumbColor: AppColors.colorFFB8B8C2,
                      inactiveTrackColor: AppColors.colorFFB8B8C2.withValues(
                        alpha: 0.2,
                      ),
                      // 1. Removes the extra outline border when turned off
                      trackOutlineColor: const WidgetStatePropertyAll(
                        Colors.transparent,
                      ),
                      // 2. Keeps the thumb circle the exact same full size when turned off
                      thumbIcon: const WidgetStatePropertyAll(
                        Icon(Icons.circle, color: Colors.transparent),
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
