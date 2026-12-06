/// Lecture d'un nombre écrit en lettres malgaches (l'inverse de
/// `numberToMalagasy`).
library;

const Map<String, int> _unitWords = {
  'iray': 1,
  'iraika': 1,
  'isa': 1,
  'roa': 2,
  'telo': 3,
  'efatra': 4,
  'dimy': 5,
  'enina': 6,
  'fito': 7,
  'valo': 8,
  'sivy': 9,
};

const Map<String, int> _tenWords = {
  'folo': 10,
  'roapolo': 20,
  'telopolo': 30,
  'efapolo': 40,
  'dimampolo': 50,
  'enimpolo': 60,
  'fitopolo': 70,
  'valopolo': 80,
  'sivifolo': 90,
};

const Map<String, int> _hundredWords = {
  'zato': 100,
  'roanjato': 200,
  'telonjato': 300,
  'efajato': 400,
  'dimanjato': 500,
  'eninjato': 600,
  'fitonjato': 700,
  'valonjato': 800,
  'sivinjato': 900,
};

/// Lit un nombre écrit en lettres malgaches.
///
/// ```dart
/// malagasyToNumber('dimy amby roapolo amby zato'); // 125
/// malagasyToNumber('Roa arivo');                   // 2000
/// malagasyToNumber('tsy isa');                     // null
/// ```
///
/// Insensible à la casse et aux espaces multiples. Renvoie `null` si le
/// texte n'est pas un nombre malgache reconnu.
int? malagasyToNumber(String input) {
  final text = input
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'\s+'), ' ')
      .replaceAll(RegExp('[’`]'), "'");
  if (text.isEmpty) return null;
  if (text == 'aotra') return 0;

  var total = 0;
  for (final group in text.split(' sy ')) {
    final value = _parseGroup(group);
    if (value == null) return null;
    total += value;
  }
  return total;
}

int? _parseGroup(String group) {
  const counted = {' lavitrisa': 1000000000, ' tapitrisa': 1000000};
  for (final entry in counted.entries) {
    if (group.endsWith(entry.key)) {
      final count =
          _parseBelow1000(group.substring(0, group.length - entry.key.length));
      return count == null ? null : count * entry.value;
    }
  }

  if (group == 'arivo') return 1000;
  const places = {' arivo': 1000, ' alina': 10000, ' hetsy': 100000};
  for (final entry in places.entries) {
    if (group.endsWith(entry.key)) {
      final digit =
          _unitWords[group.substring(0, group.length - entry.key.length)];
      return digit == null ? null : digit * entry.value;
    }
  }
  return _parseBelow1000(group);
}

int? _parseBelow1000(String text) {
  var total = 0;
  for (final part in text.split(' amby ')) {
    final value = _parseAtom(part);
    if (value == null) return null;
    total += value;
  }
  return total;
}

int? _parseAtom(String atom) {
  const teen = " ambin'ny folo";
  if (atom.endsWith(teen)) {
    final unit = _unitWords[atom.substring(0, atom.length - teen.length)];
    return unit == null ? null : 10 + unit;
  }
  return _unitWords[atom] ?? _tenWords[atom] ?? _hundredWords[atom];
}
