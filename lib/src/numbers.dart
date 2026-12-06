/// Conversion des nombres en lettres malgaches (isa amin'ny teny malagasy).
///
/// Le malgache lit les nombres du plus petit au plus grand :
/// 125 → « dimy amby roapolo amby zato ».
library;

const List<String> _units = [
  'aotra',
  'iray',
  'roa',
  'telo',
  'efatra',
  'dimy',
  'enina',
  'fito',
  'valo',
  'sivy',
];

const List<String> _tens = [
  '',
  'folo',
  'roapolo',
  'telopolo',
  'efapolo',
  'dimampolo',
  'enimpolo',
  'fitopolo',
  'valopolo',
  'sivifolo',
];

const List<String> _hundreds = [
  '',
  'zato',
  'roanjato',
  'telonjato',
  'efajato',
  'dimanjato',
  'eninjato',
  'fitonjato',
  'valonjato',
  'sivinjato',
];

/// Plus grand nombre pris en charge (999 999 999 999).
const int maxMalagasyNumber = 999999999999;

/// Chiffre des unités quand il est suivi d'autre chose : 1 devient « iraika ».
String _unitInCompound(int u) => u == 1 ? 'iraika' : _units[u];

/// 1 à 999.
String _below1000(int n) {
  final u = n % 10;
  final t = (n ~/ 10) % 10;
  final h = n ~/ 100;
  final parts = <String>[];

  if (t == 1 && u > 0) {
    parts.add("${_unitInCompound(u)} ambin'ny folo");
  } else {
    if (u > 0) {
      parts.add((t == 0 && h == 0) ? _units[u] : _unitInCompound(u));
    }
    if (t > 0) parts.add(_tens[t]);
  }
  if (h > 0) parts.add(_hundreds[h]);
  return parts.join(' amby ');
}

/// 1 à 999 999 : unités/dizaines/centaines, puis arivo (10³),
/// alina (10⁴) et hetsy (10⁵).
String _below1000000(int n) {
  final parts = <String>[];
  final low = n % 1000;
  if (low > 0) parts.add(_below1000(low));

  final arivo = (n ~/ 1000) % 10;
  final alina = (n ~/ 10000) % 10;
  final hetsy = (n ~/ 100000) % 10;

  if (arivo > 0) parts.add(arivo == 1 ? 'arivo' : '${_units[arivo]} arivo');
  if (alina > 0) parts.add('${_units[alina]} alina');
  if (hetsy > 0) parts.add('${_units[hetsy]} hetsy');
  return parts.join(' sy ');
}

/// Écrit [n] en toutes lettres malgaches.
///
/// ```dart
/// numberToMalagasy(21);    // iraika amby roapolo
/// numberToMalagasy(1999);  // sivy amby sivifolo amby sivinjato sy arivo
/// ```
///
/// Lève [ArgumentError] si [n] est négatif ou dépasse [maxMalagasyNumber].
String numberToMalagasy(int n) {
  if (n < 0 || n > maxMalagasyNumber) {
    throw ArgumentError.value(
        n, 'n', 'doit être compris entre 0 et $maxMalagasyNumber');
  }
  if (n == 0) return _units[0];

  final parts = <String>[];
  final low = n % 1000000;
  final millions = (n ~/ 1000000) % 1000;
  final billions = n ~/ 1000000000;

  if (low > 0) parts.add(_below1000000(low));
  if (millions > 0) parts.add('${_countWord(millions)} tapitrisa');
  if (billions > 0) parts.add('${_countWord(billions)} lavitrisa');
  return parts.join(' sy ');
}

/// Nombre utilisé devant tapitrisa / lavitrisa (1 → « iray »).
String _countWord(int n) => n == 1 ? 'iray' : _below1000(n);
