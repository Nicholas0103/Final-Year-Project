import 'package:fyp_testing/generated/l10n.dart';
String classifyThreatLogType(Map<String, dynamic> alert) {
  for (final key in [
    'threat_name',
    'attack_type',
    'title',
    'category',
    'alert_type',
    'message',
  ]) {
    final value = alert[key]?.toString().trim();
    if (value == null || value.isEmpty) continue;

    final category = _threatCategory(value);
    if (category != null) return category;
  }
  return 'Others';
}

bool matchesThreatLogTypeFilter(
  Map<String, dynamic> alert,
  Set<String> selectedTypes,
) {
  if (selectedTypes.isEmpty) return true;

  final threatType = classifyThreatLogType(alert).toLowerCase();
  return selectedTypes.any((selectedType) => selectedType.toLowerCase() == threatType);
}

String? _threatCategory(String threat) {
  final normalized = threat
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();

  if (normalized == 'port scan recon' || normalized == 'dos brute force') {
    return null;
  }
  if (normalized.contains('device scan')) return S.current.deviceScanning;
  if (normalized.contains('port scan')) return S.current.portScanning;
  if (normalized.contains('text based scam') ||
      normalized.contains('text scam') ||
      normalized.contains('sms scam')) {
    return S.current.textbasedScam;
  }
  if (normalized == 'dos' ||
      normalized.contains('dos attack') ||
      normalized.contains('denial of service') ||
      normalized.contains('syn flood')) {
    return S.current.dosAttack;
  }
  if (normalized.contains('password guess') ||
      normalized.contains('brute force')) {
    return S.current.passwordGuessingAttack;
  }
  if (normalized.contains('phishing') || normalized.contains('scam link')) {
    return S.current.phishingScamLink;
  }
  return null;
}
