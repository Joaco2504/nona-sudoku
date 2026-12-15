/// Compara versiones semánticas tipo `1.2.3`, ignorando sufijos `+build` o `-pre`.
/// Devuelve `< 0` si [current] < [minimum], `0` si iguales y `> 0` si [current] > [minimum].
int compareSemver(String current, String minimum) {
  final a = _parseParts(current);
  final b = _parseParts(minimum);
  for (var i = 0; i < 3; i++) {
    if (a[i] != b[i]) {
      return a[i].compareTo(b[i]);
    }
  }
  return 0;
}

List<int> _parseParts(String raw) {
  final cleaned = raw.trim().split('+').first.split('-').first;
  final segments = cleaned.split('.');
  return List<int>.generate(3, (i) {
    if (i >= segments.length) return 0;
    return int.tryParse(segments[i].trim()) ?? 0;
  });
}
