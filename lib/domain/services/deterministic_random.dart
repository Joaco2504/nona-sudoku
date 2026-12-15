/// Generador pseudoaleatorio determinístico (Mulberry32) independiente de la plataforma.
/// Garantiza secuencias idénticas offline para los desafíos diarios por fecha.
class DeterministicRandom {
  DeterministicRandom(int seed) : _state = seed & 0xFFFFFFFF;

  int _state;

  /// Crea una semilla determinística estable (FNV-1a 32-bit) a partir de una fecha calendario.
  factory DeterministicRandom.fromDate(DateTime date) {
    final normalized =
        '${date.year.toString().padLeft(4, '0')}-'
        '${date.month.toString().padLeft(2, '0')}-'
        '${date.day.toString().padLeft(2, '0')}';
    var hash = 0x811C9DC5;
    for (final codeUnit in normalized.codeUnits) {
      hash ^= codeUnit;
      hash = (hash * 0x01000193) & 0xFFFFFFFF;
    }
    return DeterministicRandom(hash == 0 ? 1 : hash);
  }

  /// Devuelve un entero en `[0, max)`.
  int nextInt(int max) {
    assert(max > 0);
    _state = (_state + 0x6D2B79F5) & 0xFFFFFFFF;
    var t = _state;
    t = ((t ^ (t >> 15)) * (t | 1)) & 0xFFFFFFFF;
    t = (t ^ (t + (((t ^ (t >> 7)) * (t | 61)) & 0xFFFFFFFF))) & 0xFFFFFFFF;
    final unsigned = (t ^ (t >> 14)) & 0xFFFFFFFF;
    return unsigned % max;
  }

  void shuffle<T>(List<T> items) {
    for (var i = items.length - 1; i > 0; i--) {
      final j = nextInt(i + 1);
      final tmp = items[i];
      items[i] = items[j];
      items[j] = tmp;
    }
  }
}
