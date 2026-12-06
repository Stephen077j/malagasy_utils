# Contribuer

Toute aide est la bienvenue, surtout pour **vérifier le malgache** : orthographe,
variantes régionales, formes plus courantes.

1. Faites un fork puis une branche : `git checkout -b ma-correction`
2. Ajoutez un test dans `test/` qui montre le cas corrigé
3. Lancez `dart test` et `dart analyze`
4. Ouvrez une Pull Request en expliquant le changement

Règles du projet :

- **Aucune dépendance** à l'exécution, **aucun accès réseau** : tout doit marcher hors ligne.
- Chaque fonction publique a sa documentation et ses tests.
