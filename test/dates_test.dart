import 'package:malagasy_utils/malagasy_utils.dart';
import 'package:test/test.dart';

void main() {
  group('Dates en malgache', () {
    test('mois', () {
      expect(malagasyMonth(1), 'Janoary');
      expect(malagasyMonth(6), 'Jona');
      expect(malagasyMonth(12), 'Desambra');
      expect(() => malagasyMonth(0), throwsRangeError);
      expect(() => malagasyMonth(13), throwsRangeError);
    });

    test('jours, alignés sur DateTime.weekday', () {
      expect(malagasyWeekday(DateTime.monday), 'Alatsinainy');
      expect(malagasyWeekday(DateTime.friday), 'Zoma');
      expect(malagasyWeekday(DateTime.sunday), 'Alahady');
      expect(() => malagasyWeekday(0), throwsRangeError);
    });

    test('formatMalagasyDate', () {
      // 7 décembre 2026 est un lundi, 26 juin 2026 un vendredi.
      expect(formatMalagasyDate(DateTime(2026, 12, 7)),
          'Alatsinainy 7 Desambra 2026');
      expect(formatMalagasyDate(DateTime(2026, 12, 7), weekday: false),
          '7 Desambra 2026');
      expect(formatMalagasyDate(DateTime(2026, 6, 26), inWords: true),
          'Zoma enina amby roapolo Jona enina amby roapolo sy roa arivo');
    });
  });
}
