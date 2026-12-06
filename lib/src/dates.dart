/// Dates en malgache : andro (jours) et volana (mois).
library;

import 'numbers.dart';

/// Noms des mois, de janvier (index 0) à décembre.
const List<String> malagasyMonths = [
  'Janoary',
  'Febroary',
  'Martsa',
  'Aprily',
  'Mey',
  'Jona',
  'Jolay',
  'Aogositra',
  'Septambra',
  'Oktobra',
  'Novambra',
  'Desambra',
];

/// Noms des jours, du lundi (index 0) au dimanche, comme `DateTime.weekday - 1`.
const List<String> malagasyWeekdays = [
  'Alatsinainy',
  'Talata',
  'Alarobia',
  'Alakamisy',
  'Zoma',
  'Sabotsy',
  'Alahady',
];

/// Nom malgache du mois [month] (1 = Janoary … 12 = Desambra).
String malagasyMonth(int month) {
  RangeError.checkValueInInterval(month, 1, 12, 'month');
  return malagasyMonths[month - 1];
}

/// Nom malgache du jour [weekday] au format `DateTime.weekday`
/// (1 = Alatsinainy … 7 = Alahady).
String malagasyWeekday(int weekday) {
  RangeError.checkValueInInterval(weekday, 1, 7, 'weekday');
  return malagasyWeekdays[weekday - 1];
}

/// Date en malgache.
///
/// ```dart
/// formatMalagasyDate(DateTime(2026, 12, 7));                 // Alatsinainy 7 Desambra 2026
/// formatMalagasyDate(DateTime(2026, 12, 7), weekday: false); // 7 Desambra 2026
/// formatMalagasyDate(DateTime(2026, 6, 26), inWords: true);
/// // Zoma enina amby roapolo Jona enina amby roapolo sy roa arivo
/// ```
///
/// Avec [inWords], le jour et l'année sont écrits en toutes lettres,
/// comme sur les documents officiels.
String formatMalagasyDate(DateTime date,
    {bool weekday = true, bool inWords = false}) {
  final day = inWords ? numberToMalagasy(date.day) : '${date.day}';
  final year = inWords ? numberToMalagasy(date.year) : '${date.year}';
  final text = '$day ${malagasyMonth(date.month)} $year';
  return weekday ? '${malagasyWeekday(date.weekday)} $text' : text;
}
