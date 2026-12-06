/// Numéros de téléphone mobile malgaches (+261).
library;

/// Opérateur mobile malgache.
enum MalagasyOperator {
  orange('Orange', 'Orange Money'),
  airtel('Airtel', 'Airtel Money'),
  telma('Telma', 'MVola');

  const MalagasyOperator(this.label, this.mobileMoney);

  /// Nom affichable de l'opérateur.
  final String label;

  /// Service de Mobile Money de l'opérateur.
  final String mobileMoney;
}

/// Préfixes mobiles (après le 0) et leur opérateur.
const Map<String, MalagasyOperator> malagasyMobilePrefixes = {
  '32': MalagasyOperator.orange,
  '37': MalagasyOperator.orange,
  '33': MalagasyOperator.airtel,
  '34': MalagasyOperator.telma,
  '38': MalagasyOperator.telma,
};

/// Un numéro mobile malgache valide.
class MalagasyPhone {
  const MalagasyPhone._(this.national, this.operator);

  /// Forme nationale sur 10 chiffres : `0341234567`.
  final String national;

  /// Opérateur déduit du préfixe.
  final MalagasyOperator operator;

  /// Forme internationale E.164 : `+261341234567`.
  String get international => '+261${national.substring(1)}';

  /// Forme lisible : `034 12 345 67`.
  String get display => '${national.substring(0, 3)} '
      '${national.substring(3, 5)} '
      '${national.substring(5, 8)} '
      '${national.substring(8)}';

  /// Lit un numéro saisi n'importe comment :
  /// `034 12 345 67`, `+261 34 12 345 67`, `00261341234567`, `261-34-123-4567`…
  /// Renvoie `null` si ce n'est pas un mobile malgache connu.
  static MalagasyPhone? tryParse(String input) {
    var digits = input.replaceAll(RegExp(r'[\s\-.()/]'), '');
    if (digits.startsWith('+')) digits = digits.substring(1);
    if (!RegExp(r'^\d+$').hasMatch(digits)) return null;

    if (digits.startsWith('00261')) {
      digits = '0${digits.substring(5)}';
    } else if (digits.startsWith('261')) {
      digits = '0${digits.substring(3)}';
    } else if (digits.length == 9 && digits.startsWith('3')) {
      digits = '0$digits';
    }

    if (digits.length != 10 || !digits.startsWith('0')) return null;
    final operator = malagasyMobilePrefixes[digits.substring(1, 3)];
    if (operator == null) return null;
    return MalagasyPhone._(digits, operator);
  }

  @override
  bool operator ==(Object other) =>
      other is MalagasyPhone && other.national == national;

  @override
  int get hashCode => national.hashCode;

  @override
  String toString() => display;
}

/// `true` si [input] est un numéro mobile malgache valide.
bool isValidMalagasyPhone(String input) =>
    MalagasyPhone.tryParse(input) != null;
