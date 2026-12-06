"""Mêmes cas que les tests Dart, pour garder les deux versions identiques."""

import unittest
from datetime import date

from malagasy_utils import (
    MAX_MALAGASY_NUMBER,
    ariary_to_words,
    format_ariary,
    format_malagasy_date,
    is_valid_malagasy_phone,
    malagasy_to_number,
    number_to_malagasy,
    parse_ariary,
    parse_phone,
)


class NumbersTest(unittest.TestCase):
    CASES = {
        0: "aotra",
        1: "iray",
        11: "iraika ambin'ny folo",
        21: "iraika amby roapolo",
        99: "sivy amby sivifolo",
        101: "iraika amby zato",
        111: "iraika ambin'ny folo amby zato",
        125: "dimy amby roapolo amby zato",
        1000: "arivo",
        1999: "sivy amby sivifolo amby sivinjato sy arivo",
        25000: "dimy arivo sy roa alina",
        123456: "enina amby dimampolo amby efajato sy telo arivo sy roa alina sy iray hetsy",
        1_000_000: "iray tapitrisa",
        2_500_000: "dimy hetsy sy roa tapitrisa",
        1_000_000_000: "iray lavitrisa",
    }

    def test_cases(self):
        for n, words in self.CASES.items():
            with self.subTest(n=n):
                self.assertEqual(number_to_malagasy(n), words)

    def test_bornes(self):
        with self.assertRaises(ValueError):
            number_to_malagasy(-1)
        with self.assertRaises(ValueError):
            number_to_malagasy(MAX_MALAGASY_NUMBER + 1)
        with self.assertRaises(TypeError):
            number_to_malagasy(1.5)

    def test_plage_complete(self):
        for n in range(100_001):
            w = number_to_malagasy(n)
            self.assertNotIn("  ", w)
            self.assertEqual(w, w.strip())


class ParseNumbersTest(unittest.TestCase):
    def test_exemples(self):
        self.assertEqual(malagasy_to_number("dimy amby roapolo amby zato"), 125)
        self.assertEqual(malagasy_to_number("  Roa   ARIVO "), 2000)
        self.assertEqual(malagasy_to_number("iraika ambin’ny folo"), 11)

    def test_aller_retour(self):
        for n in list(range(100_001)) + [999_999, 123_456_789, 987_654_321_012, MAX_MALAGASY_NUMBER]:
            self.assertEqual(malagasy_to_number(number_to_malagasy(n)), n)

    def test_invalides(self):
        for text in ["", "tsy isa", "roa amby", "folo arivo", "sy", "zato sy"]:
            with self.subTest(text=text):
                self.assertIsNone(malagasy_to_number(text))


class AriaryTest(unittest.TestCase):
    def test_format(self):
        self.assertEqual(format_ariary(1234567), "1 234 567 Ar")
        self.assertEqual(format_ariary(-25000), "-25 000 Ar")
        self.assertEqual(format_ariary(25000, ".", False), "25.000")

    def test_words(self):
        self.assertEqual(ariary_to_words(25000), "dimy arivo sy roa alina ariary")

    def test_parse(self):
        self.assertEqual(parse_ariary("1 234 567 Ar"), 1234567)
        self.assertEqual(parse_ariary("MGA 7 500"), 7500)
        self.assertIsNone(parse_ariary("abc"))


class PhoneTest(unittest.TestCase):
    def test_formats(self):
        for text in ["0341234567", "+261 34 12 345 67", "00261341234567", "341234567"]:
            with self.subTest(text=text):
                self.assertEqual(parse_phone(text).national, "0341234567")

    def test_operateurs(self):
        self.assertEqual(parse_phone("0321234567").operator, "Orange")
        self.assertEqual(parse_phone("0331234567").operator, "Airtel")
        self.assertEqual(parse_phone("0381234567").mobile_money, "MVola")

    def test_formes(self):
        p = parse_phone("034 12 345 67")
        self.assertEqual(p.international, "+261341234567")
        self.assertEqual(str(p), "034 12 345 67")

    def test_invalides(self):
        for text in ["", "abc", "0311234567", "03412345678", "+33 6 12 34 56 78"]:
            with self.subTest(text=text):
                self.assertFalse(is_valid_malagasy_phone(text))


class DatesTest(unittest.TestCase):
    def test_dates(self):
        self.assertEqual(format_malagasy_date(date(2026, 12, 7)), "Alatsinainy 7 Desambra 2026")
        self.assertEqual(format_malagasy_date(date(2026, 12, 7), weekday=False), "7 Desambra 2026")
        self.assertEqual(
            format_malagasy_date(date(2026, 6, 26), in_words=True),
            "Zoma enina amby roapolo Jona enina amby roapolo sy roa arivo",
        )


if __name__ == "__main__":
    unittest.main()
