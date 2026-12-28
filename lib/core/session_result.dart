// Har module practice ke baad yehi object bhejega
class SessionResult {
  const SessionResult({
    required this.module,
    required this.type,
    required this.durationSec,
    required this.metrics,
  });

  final String module; // communication, confidence, bodyLanguage, englishFluency
  final String type;
  final int durationSec;
  final Map<String, num> metrics;
}
