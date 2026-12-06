import 'package:malagasy_utils/malagasy_utils.dart';
import 'package:test/test.dart';

void main() {
  group('numberToMalagasy', () {
    final cases = <int, String>{
      0: 'aotra',
      1: 'iray',
      5: 'dimy',
      10: 'folo',
      11: "iraika ambin'ny folo",
      15: "dimy ambin'ny folo",
      20: 'roapolo',
      21: 'iraika amby roapolo',
      25: 'dimy amby roapolo',
      50: 'dimampolo',
      90: 'sivifolo',
      99: 'sivy amby sivifolo',
      100: 'zato',
      101: 'iraika amby zato',
      111: "iraika ambin'ny folo amby zato",
      125: 'dimy amby roapolo amby zato',
      200: 'roanjato',
      400: 'efajato',
      999: 'sivy amby sivifolo amby sivinjato',
      1000: 'arivo',
      1999: 'sivy amby sivifolo amby sivinjato sy arivo',
      2000: 'roa arivo',
      10000: 'iray alina',
      25000: 'dimy arivo sy roa alina',
      100000: 'iray hetsy',
      123456:
          'enina amby dimampolo amby efajato sy telo arivo sy roa alina sy iray hetsy',
      1000000: 'iray tapitrisa',
      2500000: 'dimy hetsy sy roa tapitrisa',
      1000000000: 'iray lavitrisa',
    };
    cases.forEach((n, words) {
      test('$n', () => expect(numberToMalagasy(n), words));
    });

    test('refuse les nombres négatifs ou trop grands', () {
      expect(() => numberToMalagasy(-1), throwsArgumentError);
      expect(
          () => numberToMalagasy(maxMalagasyNumber + 1), throwsArgumentError);
    });

    test('couvre toute la plage 0..100000 sans erreur ni espace double', () {
      for (var n = 0; n <= 100000; n++) {
        final w = numberToMalagasy(n);
        expect(w.contains('  '), isFalse, reason: '$n → $w');
        expect(w.trim(), w, reason: '$n → $w');
      }
    });
  });

  group('Ariary', () {
    test('formatAriary', () {
      expect(formatAriary(0), '0 Ar');
      expect(formatAriary(500), '500 Ar');
      expect(formatAriary(1000), '1 000 Ar');
      expect(formatAriary(1234567), '1 234 567 Ar');
      expect(formatAriary(-25000), '-25 000 Ar');
      expect(formatAriary(25000, separator: '.', withSymbol: false), '25.000');
    });

    test('ariaryToWords', () {
      expect(ariaryToWords(25000), 'dimy arivo sy roa alina ariary');
    });

    test('parseAriary', () {
      expect(parseAriary('1 234 567 Ar'), 1234567);
      expect(parseAriary('25.000'), 25000);
      expect(parseAriary('3500ar'), 3500);
      expect(parseAriary('10 000 Ariary'), 10000);
      expect(parseAriary('MGA 7 500'), 7500);
      expect(parseAriary('abc'), isNull);
      expect(parseAriary(''), isNull);
    });
  });
}
