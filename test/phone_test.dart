import 'package:malagasy_utils/malagasy_utils.dart';
import 'package:test/test.dart';

void main() {
  group('MalagasyPhone.tryParse', () {
    test('accepte les formats courants', () {
      for (final input in [
        '0341234567',
        '034 12 345 67',
        '+261 34 12 345 67',
        '+261341234567',
        '261341234567',
        '00261341234567',
        '034-12-345-67',
        '(034) 12.345.67',
        '341234567',
      ]) {
        final phone = MalagasyPhone.tryParse(input);
        expect(phone, isNotNull, reason: input);
        expect(phone!.national, '0341234567', reason: input);
      }
    });

    test('formes de sortie', () {
      final phone = MalagasyPhone.tryParse('+261 34 12 345 67')!;
      expect(phone.international, '+261341234567');
      expect(phone.display, '034 12 345 67');
      expect(phone.toString(), '034 12 345 67');
    });

    test('opérateur et Mobile Money', () {
      expect(MalagasyPhone.tryParse('0321234567')!.operator,
          MalagasyOperator.orange);
      expect(MalagasyPhone.tryParse('0371234567')!.operator,
          MalagasyOperator.orange);
      expect(MalagasyPhone.tryParse('0331234567')!.operator,
          MalagasyOperator.airtel);
      expect(MalagasyPhone.tryParse('0341234567')!.operator,
          MalagasyOperator.telma);
      expect(MalagasyPhone.tryParse('0381234567')!.operator,
          MalagasyOperator.telma);
      expect(
          MalagasyPhone.tryParse('0341234567')!.operator.mobileMoney, 'MVola');
      expect(MalagasyPhone.tryParse('0321234567')!.operator.mobileMoney,
          'Orange Money');
    });

    test('refuse les numéros invalides', () {
      for (final input in [
        '',
        'abc',
        '034123456',
        '03412345678',
        '0311234567',
        '0201234567',
        '+33 6 12 34 56 78',
        '034 12 345 6x',
      ]) {
        expect(MalagasyPhone.tryParse(input), isNull, reason: input);
        expect(isValidMalagasyPhone(input), isFalse, reason: input);
      }
    });

    test('égalité sur le numéro national', () {
      expect(MalagasyPhone.tryParse('+261341234567'),
          MalagasyPhone.tryParse('034 12 345 67'));
    });
  });
}
