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

String? _threatCategory(String threat) {
  final normalized = threat
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();

  if (normalized == 'port scan recon' || normalized == 'dos brute force') {
    return null;
  }
  if (normalized.contains('device scan')) return 'Device scanning';
  if (normalized.contains('port scan')) return 'Port scanning';
  if (normalized.contains('text based scam') ||
      normalized.contains('text scam') ||
      normalized.contains('sms scam')) {
    return 'Text-based scam';
  }
  if (normalized == 'dos' ||
      normalized.contains('dos attack') ||
      normalized.contains('denial of service') ||
      normalized.contains('syn flood')) {
    return 'DoS attack';
  }
  if (normalized.contains('password guess') ||
      normalized.contains('brute force')) {
    return 'Password guessing attack';
  }
  if (normalized.contains('phishing') || normalized.contains('scam link')) {
    return 'Phishing scam link';
  }
  return null;
}
