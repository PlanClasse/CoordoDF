# Coordo'DF — consignes de travail

Application de coordination Devoirs faits (créneaux, élèves, équipe, vœux, suivi, diffusion). Un seul fichier HTML hors ligne, publié sur GitHub Pages. Utilisateur : Nicolas, francophone.

## Fichiers

| Fichier | Rôle |
|---|---|
| `dev/src/*.js`, `dev/src/style.css`, `dev/src/index.html` | Sources. On les modifie ici. |
| `coordo-df.html` | Application assemblée par `python dev/build.py`. Ne pas modifier à la main. |
| `index.html` | Copie publiée, faite par `publier.bat`. Ne pas modifier. |
| `publier.bat` | Publication. **C'est l'utilisateur qui le lance, jamais Claude.** Il supprime `dev/_tmp_*` et `dev/_patch_*`. |
| `dev/` | Kit de travail (sources, tests, fixtures). Jamais publié. |

## Règles

- Compatibilité Gest'DF : une sauvegarde Gest'DF doit toujours se recharger ; aucune clé inconnue n'est supprimée (`ensureDBShape`). L'export « pour Gest'DF » (`toGestDF`) retire uniquement les ajouts de Coordo'DF.
- Ajouts de Coordo'DF : `coordo` (journal, diffusions, correspondances de classes), `eleve.regime`, `creneau.nom`, `creneau.salle`, `creneau.inscritsLe`, `demande.creneaux[].creneauId`.
- Transférer ≠ retirer : un transfert ne crée pas de désinscription ; un retrait en crée une (statistiques Gest'DF).
- Interface construite avec `h()` (createElement, texte en textContent) : pas d'injection de noms d'élèves dans du HTML.
- Bouton de suppression : classe `danger` ou `soft-danger`.
- Toute action qui modifie la base appelle `snapshot()` avant (annulation).
- Données réelles d'élèves : jamais dans `dev/`. Tests sur `dev/_tmp_gestdf_fictif.json` (noms inventés).
- Nouvelle version : incrémenter `APP_VERSION` dans `dev/src/core.js`.

## Rituel

```
python dev/build.py
python dev/make_fixture.py
python dev/test_app.py
```

Attendu : `45/45 OK` (ou plus), aucune erreur console. Chaque nouvelle fonction reçoit son test dans `dev/test_app.py`.

## Fin de tâche

Dire en une ou deux phrases ce qui a changé et le résultat des tests, puis rappeler de lancer `publier.bat` et de recharger l'application deux fois.
