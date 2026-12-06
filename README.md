# malagasy_utils 🇲🇬

[![CI](https://github.com/Stephen077j/malagasy_utils/actions/workflows/ci.yml/badge.svg)](https://github.com/Stephen077j/malagasy_utils/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)
![Hors ligne](https://img.shields.io/badge/100%25-hors%20ligne-brightgreen)

**Les petits outils que chaque application faite à Madagascar doit réécrire.**
Nombres en lettres malgaches, montants en Ariary, numéros de téléphone, dates…
pour **Dart/Flutter** et **Python**,
**100 % hors ligne**, **sans aucune dépendance**.

> *Fitaovana kely ilain'ny rindranasa rehetra vita eto Madagasikara.*

## Pourquoi ?

Une facture, un reçu de caisse, un chèque ou un bulletin à Madagascar doit souvent
écrire le montant **en toutes lettres malgaches**. Personne n'a envie de recoder
« dimy amby roapolo amby zato » à chaque projet. Ce paquet le fait pour vous, testé
sur tous les nombres de 0 à 100 000.

## Installation

```yaml
dependencies:
  malagasy_utils:
    git: https://github.com/Stephen077j/malagasy_utils.git
```

## Utilisation

```dart
import 'package:malagasy_utils/malagasy_utils.dart';

numberToMalagasy(21);       // iraika amby roapolo
numberToMalagasy(125);      // dimy amby roapolo amby zato
numberToMalagasy(1999);     // sivy amby sivifolo amby sivinjato sy arivo
numberToMalagasy(2026);     // enina amby roapolo sy roa arivo
malagasyToNumber('dimy amby roapolo amby zato'); // 125

formatAriary(1234567);      // 1 234 567 Ar
ariaryToWords(25000);       // dimy arivo sy roa alina ariary
parseAriary('15.000 Ar');   // 15000

final phone = MalagasyPhone.tryParse('+261 34 12 345 67')!;
phone.display;              // 034 12 345 67
phone.operator.label;       // Telma
phone.operator.mobileMoney; // MVola

formatMalagasyDate(DateTime(2026, 12, 7)); // Alatsinainy 7 Desambra 2026
```

## Python

Les mêmes fonctions existent en Python, sans dépendance :

```bash
pip install "git+https://github.com/Stephen077j/malagasy_utils.git#subdirectory=python"
```

```python
from malagasy_utils import number_to_malagasy, format_ariary, parse_phone, format_malagasy_date

number_to_malagasy(125)              # 'dimy amby roapolo amby zato'
format_ariary(1234567)               # '1 234 567 Ar'
parse_phone('+261 34 12 345 67').mobile_money  # 'MVola'
```

## Fonctions (Dart)

| Fonction | Rôle |
|---|---|
| `numberToMalagasy(int)` | Nombre en lettres malgaches (0 à 999 999 999 999) |
| `malagasyToNumber(String)` | L'inverse : « dimy amby roapolo amby zato » → `125` |
| `formatAriary(int)` | Montant lisible : `1 234 567 Ar` |
| `ariaryToWords(int)` | Montant en lettres pour reçus et factures |
| `parseAriary(String)` | Lit un montant saisi : `« 25.000 Ar »` → `25000` |
| `MalagasyPhone.tryParse(String)` | Numéro mobile : forme nationale, `+261…`, opérateur, Mobile Money |
| `isValidMalagasyPhone(String)` | Vérifie un numéro mobile malgache |
| `formatMalagasyDate(DateTime)` | Date en malgache, chiffres ou toutes lettres |
| `malagasyMonth(int)` / `malagasyWeekday(int)` | Nom du mois / du jour |

## Comment le malgache écrit les nombres

Le malgache lit **du plus petit au plus grand** :

| Nombre | En malgache |
|---|---|
| 11 | iraika ambin'ny folo |
| 21 | iraika amby roapolo |
| 125 | dimy amby roapolo amby zato |
| 10 000 | iray alina |
| 100 000 | iray hetsy |
| 1 000 000 | iray tapitrisa |

`amby` relie unités, dizaines et centaines ; `sy` relie les milliers (arivo),
dizaines de milliers (alina), centaines de milliers (hetsy), millions (tapitrisa)
et milliards (lavitrisa).

## Feuille de route

- [x] Nombres en lettres malgaches
- [x] Montants en Ariary
- [x] Numéros de téléphone malgaches (opérateur, Mobile Money)
- [x] Dates en malgache (andro, volana)
- [x] Version Python

Une idée ? Une faute de malgache ? **[Ouvrez un ticket](https://github.com/Stephen077j/malagasy_utils/issues)**
ou proposez une Pull Request : voir [CONTRIBUTING.md](CONTRIBUTING.md).

Si ce paquet vous fait gagner du temps, une ⭐ aide les autres développeurs
malgaches à le trouver. Misaotra betsaka !

## Licence

[MIT](LICENSE) © Joel Stephen
