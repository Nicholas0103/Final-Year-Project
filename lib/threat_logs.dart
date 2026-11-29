import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'threat_details.dart';
import 'threat_log_filter.dart';
import 'app_tooltip.dart';

import 'package:flutter_modern_animated_loader/flutter_animated_loader.dart';
import 'alert_date_utils.dart';

enum _LogDateMode { all, month, day }

class _LogDateSelection {
  const _LogDateSelection(this.mode, this.date);

  final _LogDateMode mode;
  final DateTime date;
}

class _ThreatLogFilter {
  const _ThreatLogFilter({
    required this.tiers,
    required this.types,
    required this.blockedStates,
    required this.dateMode,
    required this.date,
  });

  final Set<int> tiers;
  final Set<String> types;
  final Set<bool> blockedStates;
  final _LogDateMode dateMode;
  final DateTime date;
}

class ThreatLogsPage extends StatefulWidget {
  const ThreatLogsPage({super.key});

  @override
  State<ThreatLogsPage> createState() => _ThreatLogsPageState();
}

class _ThreatLogsPageState extends State<ThreatLogsPage> {
  _LogDateMode _dateMode = _LogDateMode.all;
  DateTime _selectedDate = _dateOnly(DateTime.now());
  Set<int> _selectedTiers = {1, 2, 3};
  Set<String> _selectedTypes = {};
  Set<bool> _selectedBlockedStates = {};
  final ValueNotifier<int> _selectionRevision = ValueNotifier<int>(0);
  final GlobalKey _filterButtonKey = GlobalKey();
  final GlobalKey _dateButtonKey = GlobalKey();
  late Stream<DatabaseEvent> _alertsStream;

  static const _surfaceColor = AppColors.colorFF1F1E31;
  static const _accentColor = AppColors.refreshIndicatorColor;
  static const _borderColor = AppColors.colorFF3D3D61;
  static const _threatTypes = [
    'Device scanning',
    'Port scanning',
    'Phishing scam link',
    'Text-based scam',
    'DoS attack',
    'Password guessing attack',
    'Others',
  ];

  @override
  void initState() {
    super.initState();
    _alertsStream = FirebaseDatabase.instance
        .ref('alerts')
        .onValue
        .asBroadcastStream();
  }

  @override
  void dispose() {
    _selectionRevision.dispose();
    super.dispose();
  }

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool _sameDay(DateTime first, DateTime second) =>
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;

  bool _isCurrentMonth(DateTime today) =>
      _selectedDate.year == today.year && _selectedDate.month == today.month;

  void _movePeriod(int amount) {
    if (_dateMode == _LogDateMode.all) return;
    final date = _selectedDate;
    final nextMonth = DateTime(date.year, date.month + amount, 1);
    final today = _dateOnly(DateTime.now());
    if (nextMonth.isAfter(DateTime(today.year, today.month))) return;
    final lastDay = DateTime(nextMonth.year, nextMonth.month + 1, 0).day;
    _selectedDate = _dateMode == _LogDateMode.month
        ? nextMonth
        : DateTime(nextMonth.year, nextMonth.month, date.day.clamp(1, lastDay));
    _selectionRevision.value++;
  }

  String _periodLabel() => _dateMode == _LogDateMode.all
      ? 'All dates'
      : '${_monthName(_selectedDate.month)} ${_selectedDate.year}';

  DateTime _monthAtIndex(int index) =>
      DateTime(1970 + index ~/ 12, index % 12 + 1);

  int _monthIndex(DateTime date) => (date.year - 1970) * 12 + date.month - 1;

  int _daysInMonth(DateTime date) => DateTime(date.year, date.month + 1, 0).day;

  static String _monthName(int month) => const [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ][month - 1];

  Widget _buildControls(
    BuildContext context,
    List<Map<String, dynamic>> allAlerts,
  ) {
    final today = _dateOnly(DateTime.now());
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
      child: Row(
        children: [
          _roundControl(
            key: _filterButtonKey,
            tooltip: 'Filter threat logs',
            icon: Icons.filter_list_rounded,
            onPressed: _showFilterPopover,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: _surfaceColor,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
              ),
              child: Row(
                children: [
                  _periodArrow(
                    tooltip: 'Previous month',
                    icon: Icons.chevron_left_rounded,
                    enabled:
                        _dateMode != _LogDateMode.all &&
                        _monthIndex(_selectedDate) > 0,
                    onPressed: () => _movePeriod(-1),
                  ),
                  Expanded(
                    child: Text(
                      _periodLabel(),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.colorFFF1F2FF,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  _periodArrow(
                    tooltip: 'Next month',
                    icon: Icons.chevron_right_rounded,
                    enabled:
                        _dateMode != _LogDateMode.all &&
                        !_isCurrentMonth(today),
                    onPressed: () => _movePeriod(1),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
          _roundControl(
            key: _dateButtonKey,
            tooltip: 'Choose date',
            icon: Icons.calendar_month_rounded,
            onPressed: _showDatePopover,
          ),
        ],
      ),
    );
  }

  Widget _roundControl({
    required Key key,
    required String tooltip,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return AppTooltip(
      message: tooltip,
      child: Material(
        key: key,
        color: _surfaceColor,
        shape: CircleBorder(
          side: BorderSide(color: _accentColor.withValues(alpha: 0.18)),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox(
            width: 46,
            height: 46,
            child: Icon(icon, color: _accentColor, size: 21),
          ),
        ),
      ),
    );
  }

  Widget _periodArrow({
    required String tooltip,
    required IconData icon,
    required bool enabled,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      tooltip: tooltip,
      onPressed: enabled ? onPressed : null,
      visualDensity: VisualDensity.compact,
      color: _accentColor,
      disabledColor: Colors.white24,
      icon: Icon(icon),
    );
  }

  RelativeRect? _popoverPosition(GlobalKey anchorKey) {
    final anchorContext = anchorKey.currentContext;
    final overlay = Overlay.of(context).context.findRenderObject();
    final anchor = anchorContext?.findRenderObject();
    if (anchor is! RenderBox || overlay is! RenderBox) return null;
    final topLeft = anchor.localToGlobal(Offset.zero, ancestor: overlay);
    final bottomRight = anchor.localToGlobal(
      anchor.size.bottomRight(Offset.zero),
      ancestor: overlay,
    );
    return RelativeRect.fromRect(
      Rect.fromPoints(topLeft, bottomRight),
      Offset.zero & overlay.size,
    );
  }

  Widget _popoverCard({required Widget child}) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
    return Container(
      width: (MediaQuery.sizeOf(context).width - 32)
          .clamp(180.0, isTablet ? 520.0 : 360.0)
          .toDouble(),
      decoration: BoxDecoration(
        color: AppColors.colorFF20243A,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _accentColor.withValues(alpha: 0.2)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.color66000000,
            blurRadius: 26,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: child,
    );
  }

  Future<void> _showDatePopover() async {
    var mode = _dateMode;
    var date = _selectedDate;
    final position = _popoverPosition(_dateButtonKey);
    if (position == null) return;

    final now = _dateOnly(DateTime.now());
    final result = await showMenu<_LogDateSelection>(
      context: context,
      position: position,
      color: Colors.transparent,
      elevation: 0,
      items: [
        PopupMenuItem<_LogDateSelection>(
          enabled: false,
          height: 0,
          padding: EdgeInsets.zero,
          child: StatefulBuilder(
            builder: (menuContext, setMenuState) => _popoverCard(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.76,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: _dialogTitle('Choose date'),
                      ),
                      const SizedBox(height: 12),
                      _modeSelector(
                        mode: mode,
                        onChanged: (value) => setMenuState(() => mode = value),
                      ),
                      const SizedBox(height: 12),
                      if (mode == _LogDateMode.all)
                        Container(
                          height: 178,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.colorFF151827,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.08),
                            ),
                          ),
                          child: const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.calendar_view_month_rounded,
                                color: AppColors.colorFF9BE1D0,
                                size: 28,
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Showing alerts from all dates',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        )
                      else
                        SizedBox(
                          height: mode == _LogDateMode.day ? 280 : 178,
                          child: _DateWheelPicker(
                            key: ValueKey(mode),
                            date: date,
                            mode: mode,
                            maxDate: now,
                            onChanged: (value) =>
                                setMenuState(() => date = value),
                          ),
                        ),
                      const SizedBox(height: 12),
                      _dialogActions(
                        isDateMode: true,
                        onReset: () => setMenuState(() {
                          mode = _LogDateMode.day;
                          date = now;
                        }),
                        onCancel: () => Navigator.pop(menuContext),
                        onApply: () => Navigator.pop(
                          menuContext,
                          _LogDateSelection(mode, _dateOnly(date)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );

    if (!mounted || result == null) return;
    _dateMode = result.mode;
    _selectedDate = result.date;
    _selectionRevision.value++;
  }

  Widget _responsiveDialog({required double height, required Widget child}) {
    final screen = MediaQuery.sizeOf(context);
    final maxHeight = (screen.height - 48).clamp(180.0, 560.0).toDouble();
    return Dialog(
      backgroundColor: AppColors.colorFF20243A,
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: SizedBox(
        width: (screen.width - 40).clamp(180.0, 420.0).toDouble(),
        height: height.clamp(180.0, maxHeight).toDouble(),
        child: Padding(padding: const EdgeInsets.all(18), child: child),
      ),
    );
  }

  Widget _dialogTitle(String title) => Align(
    alignment: Alignment.centerLeft,
    child: Text(
      title,
      style: const TextStyle(
        color: AppColors.colorFFF2F2F7,
        fontSize: 20,
        fontWeight: FontWeight.w800,
      ),
    ),
  );

  Widget _modeSelector({
    required _LogDateMode mode,
    required ValueChanged<_LogDateMode> onChanged,
  }) {
    return Container(
      height: 42,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.colorFF151827,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          for (final option in _LogDateMode.values)
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(20),
                onTap: () => onChanged(option),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: mode == option
                        ? AppColors.colorFF3B3B63
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    switch (option) {
                      _LogDateMode.all => 'All',
                      _LogDateMode.month => 'Month',
                      _LogDateMode.day => 'Day',
                    },
                    style: TextStyle(
                      color: mode == option ? Colors.white : Colors.white70,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _dialogActions({
    bool isDateMode = false,
    required VoidCallback onReset,
    required VoidCallback onCancel,
    required VoidCallback onApply,
  }) {
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
    final buttonHeight = isTablet ? 52.0 : 44.0;
    final iconSize = isTablet ? 19.0 : 17.0;
    final fontSize = isTablet ? 13.0 : 12.0;

    Widget action({
      required String label,
      required IconData icon,
      required VoidCallback onPressed,
      required Color foreground,
      required Color background,
      required Color border,
      required bool expanded,
      bool primary = false,
    }) {
      final button = Material(
        color: background,
        shape: expanded
            ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))
            : CircleBorder(side: BorderSide(color: border)),
        child: InkWell(
          onTap: onPressed,
          customBorder: expanded
              ? RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))
              : const CircleBorder(),
          child: Container(
            height: buttonHeight,
            width: expanded ? null : buttonHeight,
            padding: EdgeInsets.symmetric(horizontal: expanded ? 10 : 0),
            decoration: BoxDecoration(
              gradient: primary
                  ? const LinearGradient(
                      colors: [
                        AppColors.colorFF7189F4,
                        AppColors.colorFF526DDA,
                      ],
                    )
                  : null,
              shape: expanded ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: expanded ? BorderRadius.circular(14) : null,
              border: Border.all(color: border),
              boxShadow: primary
                  ? [
                      BoxShadow(
                        color: AppColors.colorFF6079E8.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: expanded
                  ? FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(icon, size: iconSize, color: foreground),
                          const SizedBox(width: 6),
                          Text(
                            label,
                            style: TextStyle(
                              color: foreground,
                              fontSize: fontSize,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Icon(icon, size: iconSize, color: foreground),
            ),
          ),
        ),
      );
      return expanded ? Expanded(child: button) : button;
    }

    return Row(
      children: [
        action(
          label: 'Cancel',
          icon: Icons.close_rounded,
          onPressed: onCancel,
          foreground: AppColors.colorFFD0D5E3,
          background: AppColors.colorFF292D3B,
          border: AppColors.colorFF474D60,
          expanded: true,
        ),
        const SizedBox(width: 10),
        AppTooltip(
          message: isDateMode ? 'Today' : 'Reset',
          child: action(
            label: '',
            icon: isDateMode ? Icons.today_rounded : Icons.restart_alt_rounded,
            onPressed: onReset,
            foreground: AppColors.colorFF9BE1D0,
            background: AppColors.colorFF203A37,
            border: AppColors.colorFF3D756C,
            expanded: false,
          ),
        ),
        const SizedBox(width: 10),
        action(
          label: 'Apply',
          icon: Icons.check_rounded,
          onPressed: onApply,
          foreground: Colors.white,
          background: AppColors.colorFF526DDA,
          border: AppColors.colorFF8295FF,
          expanded: true,
          primary: true,
        ),
      ],
    );
  }

  Future<void> _showFilterPopover() async {
    var tiers = Set<int>.of(_selectedTiers);
    var types = Set<String>.of(_selectedTypes);
    var blockedStates = Set<bool>.of(_selectedBlockedStates);
    var dateMode = _dateMode;
    var date = _selectedDate;
    final availableTypes = _threatTypes;
    final isTablet = MediaQuery.sizeOf(context).shortestSide >= 600;
    final position = _popoverPosition(_filterButtonKey);
    if (position == null) return;

    final result = await showMenu<_ThreatLogFilter>(
      context: context,
      position: position,
      color: Colors.transparent,
      elevation: 0,
      constraints: BoxConstraints(maxWidth: isTablet ? 560 : 260),
      items: [
        PopupMenuItem<_ThreatLogFilter>(
          enabled: false,
          height: 0,
          padding: EdgeInsets.zero,
          child: StatefulBuilder(
            builder: (menuContext, setMenuState) => _popoverCard(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.72,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _dialogTitle('Filters'),
                      const SizedBox(height: 12),
                      Flexible(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text(
                                    'Tier',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Divider(
                                      color: Colors.white.withValues(
                                        alpha: 0.45,
                                      ),
                                      thickness: 1,
                                      height: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  for (var tier = 1; tier <= 3; tier++) ...[
                                    if (tier > 1) const SizedBox(width: 6),
                                    Expanded(
                                      child: _TierFilterButton(
                                        tier: tier,
                                        selected: tiers.contains(tier),
                                        color: AppColors.tierColors[tier - 1],
                                        onTap: () => setMenuState(() {
                                          if (!tiers.add(tier)) {
                                            tiers.remove(tier);
                                          }
                                        }),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  const Text(
                                    'Status',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Divider(
                                      color: Colors.white.withValues(
                                        alpha: 0.45,
                                      ),
                                      thickness: 1,
                                      height: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Wrap(
                                spacing: 8,
                                children: [
                                  for (final status in [true, false])
                                    FilterChip(
                                      label: Text(
                                        status ? 'Blocked' : 'Unblocked',
                                      ),
                                      selected: blockedStates.contains(status),
                                      showCheckmark: false,
                                      backgroundColor: Colors.transparent,
                                      selectedColor: AppColors.colorFF78D9A8
                                          .withValues(alpha: 0.14),
                                      side: BorderSide(
                                        color: blockedStates.contains(status)
                                            ? AppColors.colorFF78D9A8
                                            : Colors.white24,
                                      ),
                                      labelStyle: TextStyle(
                                        color: blockedStates.contains(status)
                                            ? AppColors.colorFF78D9A8
                                            : Colors.white70,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      onSelected: (_) => setMenuState(() {
                                        if (!blockedStates.add(status)) {
                                          blockedStates.remove(status);
                                        }
                                      }),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              Row(
                                children: [
                                  const Text(
                                    'Threat Type',
                                    style: TextStyle(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Divider(
                                      color: Colors.white.withValues(
                                        alpha: 0.45,
                                      ),
                                      thickness: 1,
                                      height: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              for (final type in availableTypes)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () => setMenuState(() {
                                        if (!types.add(type)) {
                                          types.remove(type);
                                        }
                                      }),
                                      borderRadius: BorderRadius.circular(25),
                                      splashColor: _accentColor.withValues(
                                        alpha: 0.15,
                                      ),
                                      highlightColor: Colors.white.withValues(
                                        alpha: 0.05,
                                      ),
                                      child: Ink(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 8,
                                          horizontal: 12,
                                        ),
                                        decoration: BoxDecoration(
                                          color: types.contains(type)
                                              ? _accentColor.withValues(
                                                  alpha: 0.22,
                                                )
                                              : Colors.transparent,
                                          borderRadius: BorderRadius.circular(
                                            25,
                                          ),
                                          border: Border.all(
                                            width: 1.5,
                                            color: types.contains(type)
                                                ? _accentColor.withValues(
                                                    alpha: 0.6,
                                                  )
                                                : Colors.white.withValues(
                                                    alpha: 0.22,
                                                  ),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8,
                                          ),
                                          child: Text(
                                            type,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            textAlign: TextAlign.start,
                                            style: TextStyle(
                                              color: types.contains(type)
                                                  ? Colors.white
                                                  : Colors.white70,
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _dialogActions(
                        onReset: () => setMenuState(() {
                          tiers = {1, 2, 3};
                          types.clear();
                          blockedStates.clear();
                          dateMode = _LogDateMode.all;
                          date = _dateOnly(DateTime.now());
                        }),
                        onCancel: () => Navigator.pop(menuContext),
                        onApply: () => Navigator.pop(
                          menuContext,
                          _ThreatLogFilter(
                            tiers: tiers,
                            types: types,
                            blockedStates: blockedStates,
                            dateMode: dateMode,
                            date: date,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );

    if (!mounted || result == null) return;
    _selectedTiers = result.tiers;
    _selectedTypes = result.types;
    _selectedBlockedStates = result.blockedStates;
    _dateMode = result.dateMode;
    _selectedDate = result.date;
    _selectionRevision.value++;
  }

  Widget _buildMonthWheel({
    required DateTime date,
    required DateTime now,
    required FixedExtentScrollController controller,
    required ValueChanged<DateTime> onMonthSelected,
  }) {
    final maxIndex = _monthIndex(now);
    final selectedIndex = _monthIndex(date);
    return ListWheelScrollView.useDelegate(
      controller: controller,
      itemExtent: 45,
      perspective: 0.003,
      diameterRatio: 1.8,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: (index) {
        if (index <= maxIndex) onMonthSelected(_monthAtIndex(index));
      },
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: maxIndex + 1,
        builder: (context, index) {
          final month = _monthAtIndex(index);
          final distance = (index - selectedIndex).abs();
          return Center(
            child: Text(
              '${_monthName(month.month)} ${month.year}',
              style: TextStyle(
                color: distance == 0
                    ? AppColors.colorFFF2F2F7
                    : Colors.white.withValues(
                        alpha: distance == 1 ? 0.55 : 0.25,
                      ),
                fontSize: distance == 0 ? 17 : 15,
                fontWeight: distance == 0 ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildDayPicker({
    required BuildContext context,
    required DateTime date,
    required DateTime now,
    required ValueChanged<DateTime> onDateChanged,
  }) {
    final month = DateTime(date.year, date.month);
    final lastDayOfMonth = _daysInMonth(month);
    final monthDate = DateTime(
      date.year,
      date.month,
      date.day.clamp(1, lastDayOfMonth),
    );
    final lastAllowedDay = month.year == now.year && month.month == now.month
        ? now.day
        : lastDayOfMonth;

    return Column(
      children: [
        Expanded(
          child: Theme(
            data: Theme.of(context).copyWith(
              datePickerTheme: DatePickerThemeData(
                backgroundColor: AppColors.colorFF1E1E2E,
                headerBackgroundColor: AppColors.colorFF22263A,
                headerForegroundColor: Colors.white,
                weekdayStyle: const TextStyle(
                  color: Colors.white54,
                  fontWeight: FontWeight.bold,
                ),
                dayForegroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected))
                    return Colors.white;
                  if (states.contains(WidgetState.disabled))
                    return Colors.white24;
                  return Colors.white70;
                }),
                dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return AppColors.colorFF3B3B63;
                  }
                  return Colors.transparent;
                }),
                todayBorder: const BorderSide(
                  color: AppColors.colorFF9AA7FF,
                  width: 1.5,
                ),
                todayForegroundColor: WidgetStateProperty.all(
                  AppColors.colorFF9AA7FF,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            child: CalendarDatePicker(
              key: ValueKey('${monthDate.year}-${monthDate.month}'),
              initialDate: monthDate.isAfter(now) ? now : monthDate,
              firstDate: DateTime(1970),
              lastDate: DateTime(now.year, now.month, lastAllowedDay),
              onDateChanged: onDateChanged,
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _showLegacyFilterPopover() async {
    var tiers = Set<int>.of(_selectedTiers);
    var types = Set<String>.of(_selectedTypes);
    var blockedStates = Set<bool>.of(_selectedBlockedStates);
    var dateMode = _dateMode;
    var date = _selectedDate;
    final availableTypes = _threatTypes;

    final position = _popoverPosition(_filterButtonKey);
    if (position == null) return;

    final result = await showMenu<_ThreatLogFilter>(
      context: context,
      position: position,
      color: Colors.transparent,
      elevation: 0,
      items: [
        PopupMenuItem<_ThreatLogFilter>(
          enabled: false,
          height: 0,
          padding: EdgeInsets.zero,
          child: StatefulBuilder(
            builder: (menuContext, setMenuState) => _popoverCard(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.72,
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Filters',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Flexible(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'Tier',
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.8,
                                      ),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Divider(
                                      color: Colors.white.withValues(
                                        alpha: 0.45,
                                      ),
                                      thickness: 1,
                                      height: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 10,
                                children: [
                                  for (var tier = 1; tier <= 3; tier++) ...[
                                    Builder(
                                      builder: (context) {
                                        final isSelected = tiers.contains(tier);

                                        Color activeColor;
                                        switch (tier) {
                                          case 3:
                                            activeColor =
                                                AppColors.tierColors[2];
                                            break;
                                          case 2:
                                            activeColor =
                                                AppColors.tierColors[1];
                                            break;
                                          default:
                                            activeColor =
                                                AppColors.tierColors[0];
                                        }

                                        return InkWell(
                                          onTap: () {
                                            setMenuState(() {
                                              if (isSelected) {
                                                tiers.remove(tier);
                                              } else {
                                                tiers.add(tier);
                                              }
                                            });
                                          },
                                          borderRadius: BorderRadius.circular(
                                            25,
                                          ),
                                          child: AnimatedContainer(
                                            duration: const Duration(
                                              milliseconds: 180,
                                            ),
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 5,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isSelected
                                                  ? activeColor.withValues(
                                                      alpha: 0.25,
                                                    )
                                                  : Colors.white.withValues(
                                                      alpha: 0.05,
                                                    ),
                                              borderRadius:
                                                  BorderRadius.circular(25),
                                              border: Border.all(
                                                color: isSelected
                                                    ? activeColor
                                                    : Colors.white12,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Text(
                                              'TIER $tier',
                                              style: TextStyle(
                                                color: isSelected
                                                    ? activeColor
                                                    : Colors.white70,
                                                fontWeight: isSelected
                                                    ? FontWeight.bold
                                                    : FontWeight.normal,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 16),

                              Row(
                                children: [
                                  Text(
                                    'Threat Type',
                                    style: TextStyle(
                                      color: Colors.white.withValues(
                                        alpha: 0.8,
                                      ),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Divider(
                                      color: Colors.white.withValues(
                                        alpha: 0.45,
                                      ),
                                      thickness: 1,
                                      height: 1,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              if (availableTypes.isEmpty)
                                const Text(
                                  'No threat types available.',
                                  style: TextStyle(color: Colors.white54),
                                )
                              else
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 2,
                                  children: [
                                    for (final type in availableTypes) ...[
                                      Builder(
                                        builder: (context) {
                                          final isSelected = types.contains(
                                            type,
                                          );

                                          return FilterChip(
                                            label: Text(
                                              type,
                                              style: TextStyle(
                                                color: isSelected
                                                    ? Colors.white
                                                    : Colors.white70,
                                                fontWeight: isSelected
                                                    ? FontWeight.w600
                                                    : FontWeight.normal,
                                                fontSize: 13,
                                              ),
                                            ),
                                            showCheckmark: false,
                                            selected: isSelected,
                                            onSelected: (selected) =>
                                                setMenuState(() {
                                                  if (selected) {
                                                    types.add(type);
                                                  } else {
                                                    types.remove(type);
                                                  }
                                                }),

                                            selectedColor: _accentColor
                                                .withValues(alpha: 0.24),
                                            backgroundColor: Colors.white
                                                .withValues(alpha: 0.2),

                                            side: BorderSide(
                                              color: isSelected
                                                  ? _accentColor.withValues(
                                                      alpha: 0.6,
                                                    )
                                                  : Colors.white12,
                                              width: 1.5,
                                            ),

                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(25),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          TextButton(
                            onPressed: () => setMenuState(() {
                              tiers = {1, 2, 3};
                              types.clear();
                              blockedStates.clear();
                              dateMode = _LogDateMode.all;
                              date = _dateOnly(DateTime.now());
                            }),
                            child: const Text('Reset'),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: () => Navigator.pop(menuContext),
                            child: const Text('Cancel'),
                          ),
                          const SizedBox(width: 8),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: _accentColor,
                              foregroundColor: AppColors.colorFF171A2A,
                            ),
                            onPressed: () => Navigator.pop(
                              menuContext,
                              _ThreatLogFilter(
                                tiers: tiers,
                                types: types,
                                blockedStates: blockedStates,
                                dateMode: dateMode,
                                date: date,
                              ),
                            ),
                            child: const Text('Apply'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );

    if (!mounted || result == null) return;
    _selectedTiers = result.tiers;
    _selectedTypes = result.types;
    _selectedBlockedStates = result.blockedStates;
    _dateMode = result.dateMode;
    _selectedDate = result.date;
    _selectionRevision.value++;
  }

  bool _matchesDate(DateTime? date) {
    if (_dateMode == _LogDateMode.all) return true;
    if (date == null) return false;
    final alertDate = _dateOnly(date);
    if (_dateMode == _LogDateMode.day) {
      return _sameDay(alertDate, _selectedDate);
    }
    return alertDate.year == _selectedDate.year &&
        alertDate.month == _selectedDate.month;
  }

  bool _isAlertBlocked(Map<String, dynamic> alert) {
    final value = alert['blocked'];
    if (value != null) {
      return value == true || value.toString().toLowerCase() == 'true';
    }
    return alert['status_action']?.toString().toUpperCase() == 'BLOCKED';
  }

  String _dayHeading(DateTime date) {
    final today = _dateOnly(DateTime.now());
    final day = _dateOnly(date);
    if (_sameDay(day, today)) {
      return 'Today, ${_monthName(day.month)} ${day.day}';
    }
    if (_sameDay(day, today.subtract(const Duration(days: 1)))) {
      return 'Yesterday, ${_monthName(day.month)} ${day.day}';
    }
    return '${_weekdayName(day.weekday)}, ${_monthName(day.month)} ${day.day}';
  }

  static String _weekdayName(int weekday) => const [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ][weekday - 1];

  List<Object> _flattenByDay(List<Map<String, dynamic>> alerts) {
    final rows = <Object>[];
    DateTime? previousDay;
    for (final alert in alerts) {
      final date = _alertDate(alert);
      if (date == null) continue;
      final day = _dateOnly(date);
      if (previousDay == null || !_sameDay(previousDay, day)) {
        rows.add(day);
        previousDay = day;
      }
      rows.add(alert);
    }
    return rows;
  }

  @override
  Widget build(BuildContext context) {
    final alertsRef = FirebaseDatabase.instance.ref('alerts');
    return StreamBuilder<DatabaseEvent>(
      stream: _alertsStream,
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

        final allAlerts = _readAlerts(snapshot.data?.snapshot.value)
          ..sort(_compareAlertsNewestFirst);
        bool isManualLoading = false;

        return Column(
          children: [
            ValueListenableBuilder<int>(
              valueListenable: _selectionRevision,
              builder: (context, _, child) =>
                  _buildControls(context, allAlerts),
            ),
            Expanded(
              child: ValueListenableBuilder<int>(
                valueListenable: _selectionRevision,
                builder: (context, _, child) {
                  final alerts = allAlerts.where((alert) {
                    final tier = _alertTier(alert);
                    final type = classifyThreatLogType(alert);
                    return _matchesDate(_alertDate(alert)) &&
                        _selectedTiers.contains(tier) &&
                        (_selectedBlockedStates.isEmpty ||
                            _selectedBlockedStates.contains(
                              _isAlertBlocked(alert),
                            )) &&
                        (_selectedTypes.isEmpty ||
                            _selectedTypes.contains(type));
                  }).toList();
                  final rows = _flattenByDay(alerts);
                  return RefreshIndicator(
                    color: _accentColor,
                    backgroundColor: _surfaceColor,
                    onRefresh: () async {
                      setState(() => isManualLoading = true);
                      try {
                        await alertsRef.get();
                      } catch (error) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Unable to refresh threat logs: $error',
                            ),
                          ),
                        );
                      } finally {
                        if (mounted) {
                          setState(() => isManualLoading = false);
                        }
                      }
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 112),
                      physics: const AlwaysScrollableScrollPhysics(),
                      itemCount: rows.isEmpty ? 1 : rows.length,
                      itemBuilder: (context, index) {
                        if (rows.isEmpty) {
                          return SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.65,
                            child: Center(
                              child: isManualLoading
                                  ? FlutterAnimatedLoader.staggerWave(
                                      color: Colors.lightBlueAccent,
                                      size: 100,
                                    )
                                  : Padding(
                                      padding: const EdgeInsets.all(24),
                                      child: Text(
                                        allAlerts.isEmpty
                                            ? 'No alerts yet. The system is running safely.'
                                            : 'No threat logs match this date and filter.',
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white60,
                                        ),
                                      ),
                                    ),
                            ),
                          );
                        }
                        final row = rows[index];
                        if (row is DateTime) {
                          return Padding(
                            padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
                            child: Row(
                              children: [
                                Text(
                                  _dayHeading(row),
                                  style: const TextStyle(
                                    color: AppColors.colorFFE7E8F1,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Divider(
                                    color: Colors.white.withValues(alpha: 0.45),
                                    thickness: 1,
                                    height: 1,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                        return _ThreatLogTile(
                          alert: row as Map<String, dynamic>,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  static List<Map<String, dynamic>> _readAlerts(Object? value) {
    if (value is! Map) return const <Map<String, dynamic>>[];

    final List<Map<String, dynamic>> list = [];

    value.forEach((key, val) {
      if (val is Map) {
        final Map<String, dynamic> alertMap = {'key': key.toString()};
        val.forEach((k, v) {
          alertMap[k.toString()] = v;
        });
        list.add(alertMap);
      }
    });

    return list;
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
    return parseAlertDate(alert);
  }

  static int _alertTier(Map<String, dynamic> alert) {
    final parsed = int.tryParse(alert['tier']?.toString() ?? '') ?? 1;
    return parsed.clamp(1, 3).toInt();
  }
}

class _TierFilterButton extends StatelessWidget {
  const _TierFilterButton({
    required this.tier,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final int tier;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8.0),
        foregroundColor: selected ? color : Colors.white70,
        backgroundColor: selected ? color.withValues(alpha: 0.14) : null,
        side: BorderSide(color: selected ? color : Colors.white24, width: 1.5),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: Size.zero,
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          'TIER $tier',
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class _DateWheelPicker extends StatefulWidget {
  const _DateWheelPicker({
    super.key,
    required this.date,
    required this.mode,
    required this.maxDate,
    required this.onChanged,
  });

  final DateTime date;
  final _LogDateMode mode;
  final DateTime maxDate;
  final ValueChanged<DateTime> onChanged;

  @override
  State<_DateWheelPicker> createState() => _DateWheelPickerState();
}

class _DateWheelPickerState extends State<_DateWheelPicker> {
  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  late DateTime _date;
  late FixedExtentScrollController _monthController;
  late FixedExtentScrollController _yearController;

  @override
  void initState() {
    super.initState();
    _date = widget.date;
    _createControllers();
  }

  void _createControllers() {
    _monthController = FixedExtentScrollController(
      initialItem: _date.month - 1,
    );
    _yearController = FixedExtentScrollController(
      initialItem: _date.year - 1970,
    );
  }

  @override
  void didUpdateWidget(covariant _DateWheelPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_date.year != widget.date.year ||
        _date.month != widget.date.month ||
        _date.day != widget.date.day) {
      _date = widget.date;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _jumpTo(_monthController, _date.month - 1);
        _jumpTo(_yearController, _date.year - 1970);
      });
    }
  }

  void _jumpTo(FixedExtentScrollController controller, int index) {
    if (controller.hasClients && controller.selectedItem != index) {
      controller.jumpToItem(index);
    }
  }

  int get _maxMonth =>
      _date.year == widget.maxDate.year ? widget.maxDate.month : 12;

  int _monthIndex(DateTime date) => date.year * 12 + date.month;

  int get _maxDay {
    final lastDay = DateTime(_date.year, _date.month + 1, 0).day;
    if (_date.year == widget.maxDate.year &&
        _date.month == widget.maxDate.month) {
      return widget.maxDate.day;
    }
    return lastDay;
  }

  void _updateDate(DateTime date) {
    setState(() => _date = date);
    widget.onChanged(date);
  }

  void _selectYear(int index) {
    final year = 1970 + index;
    final month = _date.month.clamp(
      1,
      year == widget.maxDate.year ? widget.maxDate.month : 12,
    );
    final lastDay = DateTime(year, month + 1, 0).day;
    final day = _date.day.clamp(
      1,
      year == widget.maxDate.year && month == widget.maxDate.month
          ? widget.maxDate.day
          : lastDay,
    );
    _updateDate(DateTime(year, month, day));
    _jumpTo(_monthController, month - 1);
  }

  void _selectMonth(int index) {
    final month = index + 1;
    if (month > _maxMonth) return;
    final lastDay = DateTime(_date.year, month + 1, 0).day;
    final day = _date.day.clamp(
      1,
      _date.year == widget.maxDate.year && month == widget.maxDate.month
          ? widget.maxDate.day
          : lastDay,
    );
    _updateDate(DateTime(_date.year, month, day));
  }

  void _navigateMonth(int amount) {
    final month = DateTime(_date.year, _date.month + amount, 1);
    if (_monthIndex(month) > _monthIndex(widget.maxDate)) return;
    final lastDay = DateTime(month.year, month.month + 1, 0).day;
    final maxDay =
        month.year == widget.maxDate.year && month.month == widget.maxDate.month
        ? widget.maxDate.day
        : lastDay;
    _updateDate(DateTime(month.year, month.month, _date.day.clamp(1, maxDay)));
  }

  void _selectDay(int index) {
    final day = index + 1;
    if (day > _maxDay) return;
    _updateDate(DateTime(_date.year, _date.month, day));
  }

  Widget _buildDayCalendar() {
    final firstWeekdayOffset = DateTime(_date.year, _date.month, 1).weekday % 7;
    final daysInMonth = DateTime(_date.year, _date.month + 1, 0).day;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.colorFF1E1E2E,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.colorFF3D3D61),
      ),
      child: Column(
        children: [
          SizedBox(
            height: 34,
            child: Row(
              children: [
                IconButton(
                  tooltip: 'Previous month',
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 34,
                    height: 34,
                  ),
                  onPressed: _monthIndex(_date) > _monthIndex(DateTime(1970))
                      ? () => _navigateMonth(-1)
                      : null,
                  icon: const Icon(Icons.chevron_left_rounded, size: 22),
                  color: Colors.white,
                ),
                Expanded(
                  child: Text(
                    '${_months[_date.month - 1]} ${_date.year}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.colorFFF2F2F7,
                      fontSize: 15,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Next month',
                  visualDensity: VisualDensity.compact,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 34,
                    height: 34,
                  ),
                  onPressed: _monthIndex(_date) < _monthIndex(widget.maxDate)
                      ? () => _navigateMonth(1)
                      : null,
                  icon: const Icon(Icons.chevron_right_rounded, size: 22),
                  color: Colors.white,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final weekday in ['S', 'M', 'T', 'W', 'T', 'F', 'S'])
                Expanded(
                  child: Center(
                    child: Text(
                      weekday,
                      style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.zero,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                childAspectRatio: 1,
              ),
              itemCount: 42,
              itemBuilder: (context, index) {
                final day = index - firstWeekdayOffset + 1;
                if (day < 1 || day > daysInMonth) {
                  return const SizedBox.shrink();
                }

                final date = DateTime(_date.year, _date.month, day);
                final selected = _date.day == day;
                final isToday = _sameCalendarDay(date, widget.maxDate);
                final isDisabled = date.isAfter(widget.maxDate);
                return Center(
                  child: InkWell(
                    onTap: isDisabled ? null : () => _selectDay(day - 1),
                    customBorder: const CircleBorder(),
                    child: Container(
                      width: 34,
                      height: 34,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected ? AppColors.colorFF3B3B63 : null,
                        shape: BoxShape.circle,
                        border: isToday && !selected
                            ? Border.all(color: AppColors.colorFF9AA7FF)
                            : null,
                      ),
                      child: Text(
                        '$day',
                        style: TextStyle(
                          color: isDisabled
                              ? Colors.white24
                              : selected
                              ? Colors.white
                              : Colors.white70,
                          fontSize: 15,
                          fontWeight: selected
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  bool _sameCalendarDay(DateTime first, DateTime second) =>
      first.year == second.year &&
      first.month == second.month &&
      first.day == second.day;

  Widget _wheel({
    required String label,
    required FixedExtentScrollController controller,
    required int count,
    required int selectedIndex,
    required String Function(int index) itemLabel,
    required ValueChanged<int> onSelected,
  }) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 5),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                IgnorePointer(
                  child: Container(
                    height: 42,
                    decoration: BoxDecoration(
                      border: Border.symmetric(
                        horizontal: BorderSide(
                          color: Colors.white.withValues(alpha: 0.35),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ),
                ListWheelScrollView.useDelegate(
                  controller: controller,
                  itemExtent: 42,
                  perspective: 0.002,
                  diameterRatio: 1.5,
                  physics: const FixedExtentScrollPhysics(),
                  onSelectedItemChanged: onSelected,
                  childDelegate: ListWheelChildBuilderDelegate(
                    childCount: count,
                    builder: (context, index) => Center(
                      child: Text(
                        itemLabel(index),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: index == selectedIndex
                              ? Colors.white
                              : Colors.white38,
                          fontSize: index == selectedIndex ? 16 : 14,
                          fontWeight: index == selectedIndex
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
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

  @override
  Widget build(BuildContext context) {
    if (widget.mode == _LogDateMode.day) return _buildDayCalendar();

    final wheels = <Widget>[];
    wheels
      ..add(
        _wheel(
          label: 'MONTH',
          controller: _monthController,
          count: _maxMonth,
          selectedIndex: _date.month - 1,
          itemLabel: (index) => _months[index],
          onSelected: _selectMonth,
        ),
      )
      ..add(const SizedBox(width: 6))
      ..add(
        _wheel(
          label: 'YEAR',
          controller: _yearController,
          count: widget.maxDate.year - 1970 + 1,
          selectedIndex: _date.year - 1970,
          itemLabel: (index) => '${1970 + index}',
          onSelected: _selectYear,
        ),
      );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: wheels,
    );
  }

  @override
  void dispose() {
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }
}

class _ThreatLogTile extends StatelessWidget {
  const _ThreatLogTile({required this.alert});

  final Map<String, dynamic> alert;

  String _formatTimestamp(String raw) {
    if (raw == 'Unknown time') return raw;

    try {
      DateTime? date;

      // Format 1: "DD/MM/YYYY HH:mm:ss" (e.g., "07/10/2026 14:55:44")
      final regexFormatted = RegExp(
        r'^(\d{2})/(\d{2})/(\d{4})\s+(\d{2}):(\d{2}):(\d{2})',
      );
      final matchFormatted = regexFormatted.firstMatch(raw);

      // Format 2: "MM/DD-HH:mm:ss.microseconds" (e.g., "10/07-14:55:44.356395")
      final regexSnort = RegExp(
        r'^(\d{2})/(\d{2})-(\d{2}):(\d{2}):(\d{2})\.(\d+)',
      );
      final matchSnort = regexSnort.firstMatch(raw);

      if (matchFormatted != null) {
        final day = int.parse(matchFormatted.group(1)!);
        final month = int.parse(matchFormatted.group(2)!);
        final year = int.parse(matchFormatted.group(3)!);
        final hour = int.parse(matchFormatted.group(4)!);
        final minute = int.parse(matchFormatted.group(5)!);
        final second = int.parse(matchFormatted.group(6)!);
        date = DateTime(year, month, day, hour, minute, second);
      } else if (matchSnort != null) {
        final now = DateTime.now();
        final month = int.parse(matchSnort.group(1)!);
        final day = int.parse(matchSnort.group(2)!);
        final hour = int.parse(matchSnort.group(3)!);
        final minute = int.parse(matchSnort.group(4)!);
        final second = int.parse(matchSnort.group(5)!);

        date = DateTime(now.year, month, day, hour, minute, second);
      } else {
        // Fallback: try standard ISO / Epoch parse
        final epoch = int.tryParse(raw);
        if (epoch != null) {
          date = DateTime.fromMillisecondsSinceEpoch(
            epoch.abs() < 100000000000 ? epoch * 1000 : epoch,
          );
        } else {
          date = parseAlertDate({'timestamp': raw});
        }
      }

      if (date != null) {
        final now = DateTime.now();
        final diff = now.difference(date);

        String relativeTime;
        if (diff.inDays > 0) {
          final hoursLeft = diff.inHours % 24;
          relativeTime = hoursLeft > 0
              ? '${diff.inDays}d ${hoursLeft}h ago'
              : '${diff.inDays}d ago';
        } else if (diff.inHours > 0) {
          relativeTime = '${diff.inHours}h ago';
        } else if (diff.inMinutes > 0) {
          relativeTime = '${diff.inMinutes}m ago';
        } else if (diff.inSeconds >= 0) {
          relativeTime = 'Just now';
        } else {
          relativeTime = 'Just now';
        }

        final formattedDate =
            "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} - "
            "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}:${date.second.toString().padLeft(2, '0')}";

        return "$formattedDate ($relativeTime)";
      }
    } catch (_) {
      // Fallback if formatting fails
    }
    return raw;
  }

  @override
  Widget build(BuildContext context) {
    final blockedValue = alert['blocked'];
    final isBlocked =
        blockedValue == true ||
        blockedValue?.toString().toLowerCase() == 'true';
    final sourceIp = _alertText(alert, [
      'src_ip',
      'srcIp',
      'source_ip',
    ], 'Unknown');
    final destinationIp = _alertText(alert, [
      'dest_ip',
      'dst_ip',
      'dstIp',
      'destination_ip',
      'destinationIp',
    ], 'Not recorded');
    final sourcePort = _alertText(alert, [
      'src_port',
      'srcPort',
      'source_port',
      'sourcePort',
    ], 'Not recorded');
    final destinationPort = _alertText(alert, [
      'dest_port',
      'dst_port',
      'dstPort',
      'destination_port',
      'destinationPort',
    ], 'Not recorded');
    final threatName = _alertText(alert, [
      'threat_name',
      'title',
      'message',
    ], 'Unknown threat');
    final protocol = _alertText(alert, ['protocol'], 'IP');
    final statusAction = _alertText(alert, [
      'status_action',
    ], isBlocked ? 'BLOCKED' : 'UNBLOCKED');
    final sid = _alertText(alert, ['sid', 'signature_id'], 'Not recorded');
    final timestamp = _alertText(alert, [
      'timestamp',
      'created_at',
    ], 'Unknown time');
    final formattedTime = _formatTimestamp(timestamp);
    final parsedTier = int.tryParse(alert['tier']?.toString() ?? '') ?? 1;
    final tier = parsedTier.clamp(1, 3).toInt();
    final alertType = switch (tier) {
      1 => 'Scanning',
      2 => 'Scam',
      _ => 'Attack',
    };
    final int hitCount =
        int.tryParse(alert['hit_count']?.toString() ?? '1') ?? 1;
    final firstSeen = _alertText(alert, ['first_seen', 'created_at'], '');
    final lastSeen = _alertText(alert, [
      'last_seen',
      'timestamp',
      'created_at',
    ], '');

    final String alertKey =
        alert['key']?.toString() ?? alert['id']?.toString() ?? '';

    return Card(
      color: Colors.transparent,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
        side: BorderSide.none,
      ),
      child: Container(
        decoration: BoxDecoration(
          /*gradient: LinearGradient(
            colors: [
              AppColors.tierSecondaryColors[tier - 1],
              AppColors.colorFF171624,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),*/
          gradient: LinearGradient(
            colors: [
              AppColors.tierSecondaryColors[tier - 1],
              AppColors.colorFF171624,
            ],
            begin: const Alignment(-0.9, -1.0),
            end: const Alignment(0.7, 1.0),
          ),
          borderRadius: BorderRadius.circular(25),

          border: Border.all(
            color: AppColors.tierColors[tier - 1].withValues(alpha: 0.6),
            width: 1,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(23.5),
          onTap: () => ThreatDetailsSheet.show(
            context,
            alertKey: alertKey,
            attackType: threatName,
            srcIp: sourceIp,
            destinationIp: destinationIp,
            sourcePort: sourcePort,
            destinationPort: destinationPort,
            protocol: protocol,
            alertType: alertType,
            threatName: threatName,
            statusAction: statusAction,
            sid: sid,
            tier: tier,
            timestamp: formattedTime,
            initialBlocked: isBlocked,
            alertData: Map<String, dynamic>.fromEntries(
              alert.entries.where((entry) => entry.key != 'key'),
            ),
            hitCount: hitCount,
            firstSeen: firstSeen,
            lastSeen: lastSeen,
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
                              horizontal: 11,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.colorFF1F1F1F,
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(
                                color: AppColors.tierColors[tier - 1]
                                    .withValues(alpha: 0.6),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              'TIER $tier',
                              style: TextStyle(
                                color: AppColors.tierColors[tier - 1]
                                    .withValues(alpha: 0.8),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          /*Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.colorFF1F1F1F,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.tierColors[tier - 1]
                                    .withValues(alpha: 0.6),
                                width: 1,
                              ),
                            ),
                            child: Text(
                              'Tier $tier',
                              style: TextStyle(
                                color: AppColors.tierColors[tier - 1]
                                    .withValues(alpha: 0.8),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),*/
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              threatName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Colors.white,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),

                          if (isBlocked) ...[
                            const SizedBox(width: 6),
                            AppTooltip(
                              message: '(blocked)',
                              triggerMode: TooltipTriggerMode.tap,
                              child: Icon(
                                Icons.verified_user_rounded,
                                color: AppColors.tierColors[0].withValues(
                                  alpha: 0.9,
                                ),
                                size: 15,
                              ),
                            ),
                          ],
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
