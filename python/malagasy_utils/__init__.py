"""Outils pour les applications faites à Madagascar (version Python).

Nombres en lettres malgaches, montants en Ariary, numéros de téléphone
et dates en malgache. 100 % hors ligne, aucune dépendance.
"""

from __future__ import annotations

import re
from dataclasses import dataclass
from datetime import date
from typing import Optional

__all__ = [
    "MAX_MALAGASY_NUMBER",
    "number_to_malagasy",
    "malagasy_to_number",
    "format_ariary",
    "ariary_to_words",
    "parse_ariary",
    "MalagasyPhone",
    "parse_phone",
    "is_valid_malagasy_phone",
    "MALAGASY_MONTHS",
    "MALAGASY_WEEKDAYS",
    "format_malagasy_date",
]

__version__ = "0.5.0"

# --- Nombres -----------------------------------------------------------------

_UNITS = ["aotra", "iray", "roa", "telo", "efatra", "dimy", "enina", "fito", "valo", "sivy"]
_TENS = ["", "folo", "roapolo", "telopolo", "efapolo", "dimampolo",
         "enimpolo", "fitopolo", "valopolo", "sivifolo"]
_HUNDREDS = ["", "zato", "roanjato", "telonjato", "efajato", "dimanjato",
             "eninjato", "fitonjato", "valonjato", "sivinjato"]

MAX_MALAGASY_NUMBER = 999_999_999_999


def _unit_in_compound(u: int) -> str:
    return "iraika" if u == 1 else _UNITS[u]


def _below_1000(n: int) -> str:
    u, t, h = n % 10, (n // 10) % 10, n // 100
    parts = []
    if t == 1 and u > 0:
        parts.append(f"{_unit_in_compound(u)} ambin'ny folo")
    else:
        if u > 0:
            parts.append(_UNITS[u] if t == 0 and h == 0 else _unit_in_compound(u))
        if t > 0:
            parts.append(_TENS[t])
    if h > 0:
        parts.append(_HUNDREDS[h])
    return " amby ".join(parts)


def _below_1000000(n: int) -> str:
    parts = []
    if n % 1000:
        parts.append(_below_1000(n % 1000))
    arivo, alina, hetsy = (n // 1000) % 10, (n // 10000) % 10, (n // 100000) % 10
    if arivo:
        parts.append("arivo" if arivo == 1 else f"{_UNITS[arivo]} arivo")
    if alina:
        parts.append(f"{_UNITS[alina]} alina")
    if hetsy:
        parts.append(f"{_UNITS[hetsy]} hetsy")
    return " sy ".join(parts)


def _count_word(n: int) -> str:
    return "iray" if n == 1 else _below_1000(n)


def number_to_malagasy(n: int) -> str:
    """Écrit ``n`` en toutes lettres malgaches.

    >>> number_to_malagasy(125)
    'dimy amby roapolo amby zato'
    """
    if not isinstance(n, int) or isinstance(n, bool):
        raise TypeError("n doit être un entier")
    if n < 0 or n > MAX_MALAGASY_NUMBER:
        raise ValueError(f"n doit être compris entre 0 et {MAX_MALAGASY_NUMBER}")
    if n == 0:
        return _UNITS[0]
    parts = []
    low, millions, billions = n % 1_000_000, (n // 1_000_000) % 1000, n // 1_000_000_000
    if low:
        parts.append(_below_1000000(low))
    if millions:
        parts.append(f"{_count_word(millions)} tapitrisa")
    if billions:
        parts.append(f"{_count_word(billions)} lavitrisa")
    return " sy ".join(parts)


_UNIT_WORDS = {"iray": 1, "iraika": 1, "isa": 1, "roa": 2, "telo": 3, "efatra": 4,
               "dimy": 5, "enina": 6, "fito": 7, "valo": 8, "sivy": 9}
_TEN_WORDS = {w: i * 10 for i, w in enumerate(_TENS) if w}
_HUNDRED_WORDS = {w: i * 100 for i, w in enumerate(_HUNDREDS) if w}
_TEEN = " ambin'ny folo"


def _parse_atom(atom: str) -> Optional[int]:
    if atom.endswith(_TEEN):
        unit = _UNIT_WORDS.get(atom[: -len(_TEEN)])
        return None if unit is None else 10 + unit
    for table in (_UNIT_WORDS, _TEN_WORDS, _HUNDRED_WORDS):
        if atom in table:
            return table[atom]
    return None


def _parse_below_1000(text: str) -> Optional[int]:
    total = 0
    for part in text.split(" amby "):
        value = _parse_atom(part)
        if value is None:
            return None
        total += value
    return total


def _parse_group(group: str) -> Optional[int]:
    for suffix, mult in ((" lavitrisa", 1_000_000_000), (" tapitrisa", 1_000_000)):
        if group.endswith(suffix):
            count = _parse_below_1000(group[: -len(suffix)])
            return None if count is None else count * mult
    if group == "arivo":
        return 1000
    for suffix, mult in ((" arivo", 1000), (" alina", 10_000), (" hetsy", 100_000)):
        if group.endswith(suffix):
            digit = _UNIT_WORDS.get(group[: -len(suffix)])
            return None if digit is None else digit * mult
    return _parse_below_1000(group)


def malagasy_to_number(text: str) -> Optional[int]:
    """Lit un nombre écrit en lettres malgaches (l'inverse de number_to_malagasy).

    >>> malagasy_to_number('dimy amby roapolo amby zato')
    125
    """
    text = re.sub(r"\s+", " ", text.strip().lower()).replace("’", "'").replace("`", "'")
    if not text:
        return None
    if text == "aotra":
        return 0
    total = 0
    for group in text.split(" sy "):
        value = _parse_group(group)
        if value is None:
            return None
        total += value
    return total


# --- Ariary ------------------------------------------------------------------

def format_ariary(amount: int, separator: str = " ", with_symbol: bool = True) -> str:
    """``format_ariary(1234567)`` → ``'1 234 567 Ar'``."""
    text = f"{abs(amount):,}".replace(",", separator)
    if amount < 0:
        text = "-" + text
    return f"{text} Ar" if with_symbol else text


def ariary_to_words(amount: int) -> str:
    """Montant en toutes lettres : ``'dimy arivo sy roa alina ariary'``."""
    return f"{number_to_malagasy(amount)} ariary"


def parse_ariary(text: str) -> Optional[int]:
    """Lit « 1 234 567 Ar », « 25.000 », « 3500ar ». ``None`` sinon."""
    cleaned = re.sub(r"ariary|mga|ar", "", text.lower())
    cleaned = re.sub(r"[\s.,  ]", "", cleaned)
    return int(cleaned) if cleaned.isdigit() else None


# --- Téléphones --------------------------------------------------------------

_PREFIXES = {
    "32": ("Orange", "Orange Money"),
    "37": ("Orange", "Orange Money"),
    "33": ("Airtel", "Airtel Money"),
    "34": ("Telma", "MVola"),
    "38": ("Telma", "MVola"),
}


@dataclass(frozen=True)
class MalagasyPhone:
    """Numéro mobile malgache valide."""

    national: str
    operator: str
    mobile_money: str

    @property
    def international(self) -> str:
        return "+261" + self.national[1:]

    @property
    def display(self) -> str:
        n = self.national
        return f"{n[:3]} {n[3:5]} {n[5:8]} {n[8:]}"

    def __str__(self) -> str:
        return self.display


def parse_phone(text: str) -> Optional[MalagasyPhone]:
    """Lit ``034 12 345 67``, ``+261 34 12 345 67``, ``00261…``. ``None`` sinon."""
    digits = re.sub(r"[\s\-.()/]", "", text)
    if digits.startswith("+"):
        digits = digits[1:]
    if not digits.isdigit():
        return None
    if digits.startswith("00261"):
        digits = "0" + digits[5:]
    elif digits.startswith("261"):
        digits = "0" + digits[3:]
    elif len(digits) == 9 and digits.startswith("3"):
        digits = "0" + digits
    if len(digits) != 10 or not digits.startswith("0"):
        return None
    info = _PREFIXES.get(digits[1:3])
    if info is None:
        return None
    return MalagasyPhone(digits, *info)


def is_valid_malagasy_phone(text: str) -> bool:
    return parse_phone(text) is not None


# --- Dates -------------------------------------------------------------------

MALAGASY_MONTHS = ["Janoary", "Febroary", "Martsa", "Aprily", "Mey", "Jona",
                   "Jolay", "Aogositra", "Septambra", "Oktobra", "Novambra", "Desambra"]
# Du lundi au dimanche, comme date.weekday().
MALAGASY_WEEKDAYS = ["Alatsinainy", "Talata", "Alarobia", "Alakamisy",
                     "Zoma", "Sabotsy", "Alahady"]


def format_malagasy_date(d: date, weekday: bool = True, in_words: bool = False) -> str:
    """``format_malagasy_date(date(2026, 12, 7))`` → ``'Alatsinainy 7 Desambra 2026'``."""
    day = number_to_malagasy(d.day) if in_words else str(d.day)
    year = number_to_malagasy(d.year) if in_words else str(d.year)
    text = f"{day} {MALAGASY_MONTHS[d.month - 1]} {year}"
    return f"{MALAGASY_WEEKDAYS[d.weekday()]} {text}" if weekday else text
