# Coordo'DF

Outil de coordination du dispositif **Devoirs faits** au collège : créneaux, élèves, équipe, vœux, suivi et listes à diffuser.

Un seul fichier HTML, hors ligne. Les données restent dans le navigateur de l'ordinateur utilisé.

## Reprendre une base Gest'DF

1. Dans Gest'DF, cliquer sur « Sauvegarder » pour obtenir le fichier `.json`.
2. Dans Coordo'DF, choisir « Reprendre une sauvegarde » (ou glisser le fichier sur la page).
3. Nommer les créneaux et indiquer les salles dans le planning.
4. Menu Élèves › « Importer depuis Pronote » avec un export contenant la colonne **Régime** : les élèves existants sont mis à jour, leurs inscriptions sont conservées.

## Sauvegardes

- **Sauvegarder (.json)** : sauvegarde complète de Coordo'DF (noms et salles des créneaux, régimes, journal des modifications, dates d'inscription).
- **Réglages › Exporter pour Gest'DF** : base au format strict de Gest'DF, pour qui veut reprendre l'organisation dans Gest'DF (les noms de créneaux, salles et régimes n'y figurent pas).

## Nouveautés par rapport à Gest'DF

- Page d'accueil « À faire maintenant » : chiffres clés, changements à diffuser, créneaux complets ou sans salle, élèves à placer, retours de suivi attendus, créneaux du jour.
- Planning en grille par horaire (M1 à S4) : les créneaux simultanés s'empilent dans la case, couleur du niveau majoritaire, « + » pour créer un créneau à cet horaire ; vue en colonnes au choix.
- Coanimation : plusieurs animateurs par créneau.
- Liste à diffuser organisée : nouveaux créneaux (avec leurs élèves), créneaux modifiés, arrivées et départs par créneau, créneaux supprimés.
- Écran d'ouverture (importer ou démarrer de zéro), bouton Importer à côté de Sauvegarder, zoom de l'interface.
- Statistiques : vue d'ensemble (couverture par niveau, régimes, créneaux par élève, vœux satisfaits, remplissage jour × horaire), tableaux triables par élève, professeur, créneau et classe, évolution entre sessions, export CSV et synthèse imprimable.
- Centre d'impression : toutes les listes d'un coup, par jour, professeur, classe, tous les inscrits, affichettes de porte, planning, changements, appel à candidatures, fiche d'inscription, bilans, synthèses ; options d'émargement, de régime et d'enchaînement.
- Menu en cartes qui indiquent où l'on en est (élèves à placer, changements à diffuser…), repliable en rail d'icônes.

- Créneaux nommés, avec salle ; jour, horaire, animateur, capacité et semaine modifiables sur place.
- Inscription de plusieurs élèves à la fois (classe ou liste de noms, touche Entrée).
- Clic sur un élève : transférer vers un autre créneau, ajouter un créneau, retirer. Transfert groupé.
- Glisser-déposer des élèves sur les créneaux.
- Régime (demi-pensionnaire, externe, interne) visible partout.
- Journal des modifications, créneaux et élèves modifiés surlignés, liste à diffuser imprimable ou à copier dans un message.
- Listes imprimables par créneau (avec colonnes d'émargement), par professeur et par classe.
- Import Pronote : fichier Excel, CSV ou copier-coller, colonnes reconnues automatiquement, correspondance des classes mémorisée, bilan de l'import, élèves partis signalés.
- Annulation de la dernière action.
- Horaires du collège (M1 à M4, S0, S1 à S4, repris de PlanClasse), recalage automatique des créneaux d'une base Gest'DF.
- Numéro de version et mise à jour automatique : à chaque ouverture, l'application en ligne vérifie s'il existe une version plus récente et propose « Mettre à jour ».

## Développement

- `coordo-df.html` : l'application, assemblée par `python dev/build.py` à partir de `dev/src/`.
- `index.html` : copie publiée (faite par `publier.bat`).
- Tests : `python dev/make_fixture.py` puis `python dev/test_app.py` (Playwright, données fictives).

## Licence

GNU GPL v3 ou ultérieure. Dérivé de [Gest'Devoirs faits](https://forge.apps.education.fr/perdirlab/gest-df) (Perdir Lab, Adel Litaiem), GPL-3.0-or-later.
Lecture des fichiers Excel : SheetJS Community Edition 0.18.5 (Apache-2.0).
