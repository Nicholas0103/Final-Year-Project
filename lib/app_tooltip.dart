import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTooltip extends StatelessWidget {
  final String message;
  final Widget child;
  final TooltipTriggerMode? triggerMode;

  const AppTooltip({
    super.key,
    required this.message,
    required this.child,
    this.triggerMode,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: message,
      triggerMode: triggerMode,
      waitDuration: const Duration(milliseconds: 450),
      showDuration: const Duration(seconds: 3),
      preferBelow: false,
      constraints: const BoxConstraints(maxWidth: 280),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.colorFF303038,
        borderRadius: BorderRadius.circular(15),
        border: Border.fromBorderSide(
          BorderSide(color: Colors.white.withValues(alpha: 0.14)),
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.color40000000,
            blurRadius: 16,
            offset: Offset(0, 6),
          ),
        ],
      ),
      textAlign: TextAlign.justify,
      textStyle: TextStyle(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
      child: child,
    );
  }
}
