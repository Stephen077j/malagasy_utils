/// Montants en Ariary (MGA), la monnaie de Madagascar.
library;

import 'numbers.dart';

/// Formate un montant en Ariary : `formatAriary(1234567)` → `1 234 567 Ar`.
///
/// [separator] sépare les milliers (espace par défaut).
/// [withSymbol] ajoute « Ar » à la fin.
String formatAriary(int amount,
    {String separator = ' ', bool withSymbol = true}) {
  final negative = amount < 0;
  final digits = amount.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(separator);
    buffer.write(digits[i]);
  }
  final text = '${negative ? '-' : ''}$buffer';
  return withSymbol ? '$text Ar' : text;
}

/// Montant en toutes lettres, pour chèques, reçus et factures :
/// `ariaryToWords(25000)` → `dimy arivo sy roa alina ariary`.
String ariaryToWords(int amount) => '${numberToMalagasy(amount)} ariary';

/// Lit un montant écrit à la main : « 1 234 567 Ar », « 25.000 », « 3500ar ».
/// Renvoie `null` si le texte ne contient pas de montant entier.
int? parseAriary(String input) {
  final cleaned = input
      .toLowerCase()
      .replaceAll(RegExp(r'ariary|mga|ar'), '')
      .replaceAll(RegExp(r'[\s.,  ]'), '');
  if (cleaned.isEmpty) return null;
  return int.tryParse(cleaned);
}
