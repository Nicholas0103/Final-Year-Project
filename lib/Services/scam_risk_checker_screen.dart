import 'package:flutter/material.dart';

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
        _errorMessage = 'Enter a message to analyze.';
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
        _errorMessage = 'Unable to analyze this text. Please try again.';
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Suspicious Message Risk Analysis')),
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
                  const Text(
                    'When AI analysis is available, your text is sent to Gemini. '
                    'Avoid pasting private or sensitive information.',
                    style: TextStyle(color: Colors.white70, height: 1.4),
                  ),
                  const SizedBox(height: 18),
                  TextField(
                    controller: _messageController,
                    minLines: 5,
                    maxLines: 10,
                    maxLength: ScamRiskCheckerService.maxMessageLength,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      labelText: 'Message, link, or text to assess',
                      hintText: 'Paste the text here...',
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
                      _isLoading ? 'Analyzing...' : 'Analyze Message',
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
                    _buildListSection(
                      title: 'Suspicious Signals',
                      icon: Icons.flag_outlined,
                      items: result.suspiciousSignals,
                    ),
                    const SizedBox(height: 12),
                    _buildListSection(
                      title: 'Recommended Actions',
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
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, color: Colors.amber),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'For risk signal analysis and scam-awareness reference only. '
              'Does not guarantee safety, scan files for viruses, or verify '
              'URL safety.',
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
      'High' => (Colors.redAccent, Icons.gpp_bad_rounded),
      'Medium' => (Colors.orangeAccent, Icons.warning_amber_rounded),
      _ => (Colors.greenAccent, Icons.verified_user_outlined),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(width: 12),
            const Expanded(
              child: Text(
                'Risk Level',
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
