import 'package:malagasy_utils/malagasy_utils.dart';
import 'package:test/test.dart';

void main() {
  group('malagasyToNumber', () {
    test('exemples', () {
      expect(malagasyToNumber('aotra'), 0);
      expect(malagasyToNumber('iray'), 1);
      expect(malagasyToNumber("iraika ambin'ny folo"), 11);
      expect(malagasyToNumber('dimy amby roapolo amby zato'), 125);
      expect(malagasyToNumber('  Roa   ARIVO '), 2000);
      expect(malagasyToNumber('iraika ambin’ny folo'), 11);
      expect(malagasyToNumber('iray tapitrisa'), 1000000);
    });

    test('aller-retour exact sur 0..100000', () {
      for (var n = 0; n <= 100000; n++) {
        expect(malagasyToNumber(numberToMalagasy(n)), n, reason: '$n');
      }
    });

    test('aller-retour sur de grands nombres', () {
      for (final n in [
        999999,
        1000001,
        2500000,
        123456789,
        1000000000,
        987654321012,
        maxMalagasyNumber,
      ]) {
        expect(malagasyToNumber(numberToMalagasy(n)), n, reason: '$n');
      }
    });

    test('refuse ce qui n\'est pas un nombre', () {
      for (final text in [
        '',
        'tsy isa',
        'roa amby',
        'folo arivo',
        'sy',
        'zato sy',
      ]) {
        expect(malagasyToNumber(text), isNull, reason: text);
      }
    });
  });
}
