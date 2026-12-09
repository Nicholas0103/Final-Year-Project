import 'package:fyp_testing/generated/l10n.dart';
import 'package:flutter/material.dart';

import '../System/app_colors.dart';
import 'scam_risk_checker_service.dart';

class ScamRiskCheckerScreen extends StatefulWidget {
  const ScamRiskCheckerScreen({super.key});

  @override
  State<ScamRiskCheckerScreen> createState() => _ScamRiskCheckerScreenState();
}

class _ScamRiskCheckerScreenState extends State<ScamRiskCheckerScreen> {
  final _messageController = TextEditingController();
  final _service = ScamRiskCheckerService();

  ScamRiskAnalysisResult? _result;
  String? _errorMessage;
  bool _isLoading = false;

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _analyzeMessage() async {
    final message = _messageController.text.trim();
    if (message.isEmpty) {
      setState(() {
        _errorMessage = S.of(context).enterMessageToAnalyze;
        _result = null;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _result = null;
    });

    try {
      final result = await _service.analyzeMessage(message);
      if (!mounted) return;
      setState(() => _result = result);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorMessage = S.of(context).unableToAnalyzeText;
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(S.of(context).suspiciousMessageRiskAnalysis)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildDisclaimer(),
                  const SizedBox(height: 12),
                  Text(
                    S.of(context).whenAiAnalysisIsAvailable,
                    style: TextStyle(color: Colors.white70, height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _messageController,
                    minLines: 5,
                    maxLines: 10,
                    maxLength: ScamRiskCheckerService.maxMessageLength,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: S.of(context).messageLinkOrTextTo,
                      hintText: S.of(context).pasteTheTextHere,
                      alignLabelWithHint: true,
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: _isLoading ? null : _analyzeMessage,
                    icon: _isLoading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.manage_search_rounded),
                    label: Text(
                      _isLoading
                          ? S.of(context).analyzing
                          : S.of(context).analyzeMessage,
                    ),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                  if (_errorMessage != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      _errorMessage!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  if (_result case final result?) ...[
                    const SizedBox(height: 24),
                    _buildRiskLevel(result),
                    const SizedBox(height: 12),
                    _buildAnalysisSource(result),
                    const SizedBox(height: 12),
                    _buildListSection(
                      title: S.of(context).suspiciousSignals,
                      icon: Icons.flag_outlined,
                      items: result.suspiciousSignals,
                    ),
                    const SizedBox(height: 12),
                    _buildListSection(
                      title: S.of(context).recommendedActions,
                      icon: Icons.shield_outlined,
                      items: result.recommendedActions,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDisclaimer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.withValues(alpha: 0.7)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: Colors.amber),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              S.of(context).forRiskSignalAnalysisAnd,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRiskLevel(ScamRiskAnalysisResult result) {
    final (color, icon) = switch (result.riskLevel) {
      'High' => (AppColors.tierColors[2], Icons.gpp_bad_rounded),
      'Medium' => (AppColors.tierColors[1], Icons.warning_amber_rounded),
      _ => (AppColors.tierColors[0], Icons.verified_user_outlined),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                S.of(context).riskLevel,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                result.riskLevel,
                style: TextStyle(color: color, fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalysisSource(ScamRiskAnalysisResult result) {
    final isAi = result.source == ScamRiskAnalysisSource.aiPowered;
    final color = isAi ? AppColors.colorFF64B5F6 : AppColors.tierColors[1];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.55)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isAi ? Icons.auto_awesome_rounded : Icons.offline_bolt_rounded,
            color: color,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isAi
                      ? S.of(context).aiPowered
                      : S.of(context).localRuleAnalysis,
                  style: TextStyle(color: color, fontWeight: FontWeight.w800),
                ),
                if (!isAi) ...[
                  const SizedBox(height: 4),
                  Text(
                    S.of(context).aiUnavailableFallbackNotice,
                    style: const TextStyle(
                      color: Colors.white70,
                      height: 1.4,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildListSection({
    required String title,
    required IconData icon,
    required List<String> items,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20),
                const SizedBox(width: 9),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final item in items)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('•  '),
                    Expanded(
                      child: Text(item, style: const TextStyle(height: 1.4)),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
