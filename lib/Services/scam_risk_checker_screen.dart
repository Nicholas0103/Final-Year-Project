import 'package:fyp_testing/generated/l10n.dart';
import 'package:flutter/material.dart';

import '../System/app_colors.dart';
import 'scam_risk_checker_service.dart';
import '../System/app_tooltip.dart';
import 'package:flutter/services.dart';

class ScamRiskCheckerScreen extends StatefulWidget {
  const ScamRiskCheckerScreen({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  State<ScamRiskCheckerScreen> createState() => _ScamRiskCheckerScreenState();
}

class _ScamRiskCheckerScreenState extends State<ScamRiskCheckerScreen> {
  static String _savedMessage = '';
  static ScamRiskAnalysisResult? _savedResult;

  late final TextEditingController _messageController;
  final _service = ScamRiskCheckerService();

  ScamRiskAnalysisResult? _result;
  String? _errorMessage;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _messageController = TextEditingController(text: _savedMessage)
      ..addListener(_saveMessage);
    _result = _savedResult;
  }

  void _saveMessage() {
    _savedMessage = _messageController.text;
  }

  @override
  void dispose() {
    _messageController.removeListener(_saveMessage);
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _analyzeMessage() async {
    final message = _messageController.text.trim();
    if (message.isEmpty) {
      setState(() {
        _errorMessage = 'Enter a message to analyze.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final result = await _service.analyzeMessage(message);
      _savedResult = result;
      if (!mounted) return;
      setState(() {
        _result = result;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Unable to analyze this text. Please try again.';
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;
    return Scaffold(
      backgroundColor: AppColors.colorFF1F1E31,
      body: SafeArea(
        child: SingleChildScrollView(
          controller: widget.scrollController,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildHeader(context),
                  const SizedBox(height: 22),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      S.of(context).pasteMessageOrLinkTextToReview,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _buildMessageInput(),
                  const SizedBox(height: 22),
                  _buildAnalyzeButton(),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    _buildError(_errorMessage!),
                  ],
                  if (result != null) ...[
                    const SizedBox(height: 22),
                    Divider(
                      color: Colors.white.withValues(alpha: 0.45),
                      thickness: 1,
                    ),

                    /*const SizedBox(height: 12),
                    const Center(
                      child: Text(
                        S.of(context).result,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),*/
                    const SizedBox(height: 22),
                    _buildResultCard(result),
                    const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 22),
                  _buildDisclaimer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: AppColors.colorFF8AA6FF.withValues(alpha: 0.18),
            borderRadius: BorderRadius.circular(13),
          ),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: AppColors.colorFF64B5F6,
            size: 22,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                S.of(context).suspiciousMessageAnalysis,
                style: TextStyle(
                  color: AppColors.colorFF64B5F6,
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.8,
                ),
              ),
              Text(
                S.of(context).scamSignalLab,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ],
          ),
        ),
        AppTooltip(
          message: 'Close',
          child: IconButton(
            onPressed: () {
              if (Navigator.of(context).canPop()) {
                Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.close_rounded),
          ),
        ),
      ],
    );
  }

  Widget _buildMessageInput() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.colorFF1F1E31,
            Color.lerp(AppColors.colorFF1F1E31, AppColors.colorFF64B5F6, 0.08)!,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.colorFF64B5F6.withValues(alpha: 0.8),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.colorFF64B5F6.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.text_snippet_outlined,
                    size: 15,
                    color: AppColors.colorFF64B5F6,
                  ),
                ),
                const SizedBox(width: 8),
                Text(S.of(context).messageContent2,
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
                const Spacer(),
                _buildInputChipButton(
                  icon: Icons.content_paste_rounded,
                  label: 'Paste',
                  onTap: _pasteFromClipboard,
                ),
                const SizedBox(width: 6),
                ValueListenableBuilder<TextEditingValue>(
                  valueListenable: _messageController,
                  builder: (context, value, _) {
                    if (value.text.isEmpty) return const SizedBox.shrink();
                    return _buildInputChipButton(
                      icon: Icons.clear_rounded,
                      label: 'Clear',
                      onTap: () {
                        _messageController.clear();
                      },
                    );
                  },
                ),
              ],
            ),
          ),
          Divider(
            height: 1,
            thickness: 1,
            color: Colors.white.withValues(alpha: 0.06),
          ),
          // Main text input area
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
            child: Theme(
              data: Theme.of(context).copyWith(
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: AppColors.colorFF64B5F6,
                  selectionColor: AppColors.colorFF64B5F6.withValues(
                    alpha: 0.35,
                  ),
                  selectionHandleColor: AppColors.colorFF64B5F6,
                ),
              ),
              child: TextField(
                controller: _messageController,
                minLines: 5,
                maxLines: 9,
                maxLength: ScamRiskCheckerService.maxMessageLength,
                textCapitalization: TextCapitalization.sentences,
                cursorColor: AppColors.colorFF64B5F6,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.5,
                ),
                decoration: InputDecoration(
                  hintText:
                      S.of(context).pasteSuspiciousTextHere,
                  hintStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.38),
                    fontSize: 13.5,
                    height: 1.45,
                  ),
                  contentPadding: const EdgeInsets.only(top: 10, bottom: 4),
                  border: InputBorder.none,
                  counterStyle: TextStyle(
                    color: Colors.white.withValues(alpha: 0.45),
                    fontSize: 11,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pasteFromClipboard() async {
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      if (!mounted) return;
      final text = data?.text?.trim();
      if (text == null || text.isEmpty) return;

      _messageController.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
      setState(() => _errorMessage = null);
    } catch (_) {
      if (!mounted) return;
      setState(() => _errorMessage = 'Unable to read text from the clipboard.');
    }
  }

  Widget _buildInputChipButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.colorFF64B5F6.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: AppColors.colorFF64B5F6.withValues(alpha: 0.4),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: AppColors.colorFF64B5F6),
            const SizedBox(width: 4),
            Padding(
              padding: EdgeInsets.only(bottom: 2),
              child: Text(
                label,
                style: const TextStyle(
                  color: AppColors.colorFF64B5F6,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyzeButton() {
    final VoidCallback? onPressed = _isLoading ? null : _analyzeMessage;

    return Opacity(
      opacity: onPressed == null ? 0.55 : 1,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.colorFF64B5F6.withValues(alpha: 0.4),
                AppColors.colorFF64B5F6.withValues(alpha: 0.2),
              ],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppColors.colorFF64B5F6.withValues(alpha: 0.8),
            ),
          ),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(
              width: double.infinity,
              height: 48,
              child: Center(
                child: _isLoading
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            S.of(context).analyzeMessage,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultCard(ScamRiskAnalysisResult result) {
    final color = _riskColor(result.riskLevel);
    final icon = _riskIcon(result.riskLevel);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.lerp(AppColors.colorFF1F1E31, color, 0.24)!,
            AppColors.colorFF1F1E31,
          ],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: color.withValues(alpha: 0.48), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.12),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header: Risk Level + Shield Icon Badge
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withValues(alpha: 0.28),
                      color.withValues(alpha: 0.10),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: color.withValues(alpha: 0.5),
                    width: 1.2,
                  ),
                ),
                child: Icon(icon, color: color, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      S.of(context).assessmentResult,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.55),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(
                          '${result.riskLevel} Risk',
                          style: TextStyle(
                            color: color,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Subtle status dot indicator
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: color.withValues(alpha: 0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      result.riskLevel.toUpperCase(),
                      style: TextStyle(
                        color: color,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Divider(
            height: 1,
            thickness: 1,
            color: Colors.white.withValues(alpha: 0.2),
          ),

          const SizedBox(height: 16),
          _buildSourceBadge(
            result.source,
            cardColor: _riskColor(result.riskLevel),
          ),
          const SizedBox(height: 16),
          _buildResultSection(
            title: S.of(context).suspiciousSignals,
            icon: Icons.flag_rounded,
            items: result.suspiciousSignals,
            color: color,
          ),
          const SizedBox(height: 18),

          _buildResultSection(
            title: S.of(context).recommendedActions,
            icon: Icons.verified_user_rounded,
            items: result.recommendedActions,
            color: color,
          ),
        ],
      ),
    );
  }

  Widget _buildResultSection({
    required String title,
    required IconData icon,
    required List<String> items,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.colorFF1F1E31.withValues(alpha: 0.4),
            AppColors.colorFF1F1E31.withValues(alpha: 0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.4), width: 1),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: color, size: 17),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              /*Text(
                '${items.length}',
                style: TextStyle(
                  color: color.withValues(alpha: 0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),*/
            ],
          ),
          const SizedBox(height: 18),
          for (int i = 0; i < items.length; i++)
            Padding(
              padding: EdgeInsets.only(
                left: 5,
                right: 5,
                bottom: i == items.length - 1 ? 4 : 15,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      items[i],
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        height: 1.42,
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
      borderRadius: BorderRadius.circular(17),
      border: Border.all(color: color.withValues(alpha: 0.4), width: 1),
    );
  }

  Widget _buildSourceBadge(
    ScamRiskAnalysisSource source, {
    required Color cardColor,
  }) {
    final isAi = source == ScamRiskAnalysisSource.aiPowered;
    final pillColor = isAi ? AppColors.colorFF64B5F6 : Colors.white60;
    final icon = isAi ? Icons.auto_awesome_rounded : Icons.offline_bolt_rounded;
    final label = isAi ? 'AI Powered' : 'Local Rule Check';
    final tooltipMessage = isAi
        ? 'Assessed in real time by Google Gemini AI.'
        : 'Gemini was unavailable or timed out; built-in rules produced this result.';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: _cardDecoration(color: cardColor),
      child: Row(
        children: [
          AppTooltip(
            message: 'Engine used to evaluate this message.',
            child: Text(
              S.of(context).scanEngine2,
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
            child: Align(
              alignment: Alignment.centerRight,
              child: AppTooltip(
                message: tooltipMessage,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: pillColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: pillColor.withValues(alpha: 0.4)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(icon, size: 13, color: pillColor),
                      const SizedBox(width: 5),
                      Flexible(
                        child: Text(
                          label,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: pillColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError(String message) {
    final color = AppColors.tierColors[2];
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.22),
            color.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.45)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.error_outline_rounded, color: color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  S.of(context).analysisNotice,
                  style: TextStyle(
                    color: color,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          AppTooltip(
            message: 'Dismiss',
            child: IconButton(
              onPressed: () => setState(() => _errorMessage = null),
              icon: const Icon(Icons.close_rounded, size: 18),
              color: Colors.white54,
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDisclaimer() {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.045),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: Colors.white54, size: 18),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'For risk signal analysis and scam-awareness reference only. Does not guarantee safety, scan files for viruses, or verify URL safety.',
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
    );
  }

  Color _riskColor(String riskLevel) => switch (riskLevel) {
    'Low' => AppColors.tierColors[0],
    'Medium' => AppColors.tierColors[1],
    _ => AppColors.tierColors[2],
  };

  IconData _riskIcon(String riskLevel) => switch (riskLevel) {
    'Low' => Icons.verified_user_rounded,
    'Medium' => Icons.warning_amber_rounded,
    _ => Icons.gpp_bad_rounded,
  };
}
