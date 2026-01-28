# Générateur d'architecture de projet ODS éditeur de code
## Description
Ce script bash permet de générer l'architecture de base d'un projet ODS. avec la possibilité de directement setup un dépôt git local.  
structure générée:

```
répertoir_courant/
├── .git/ (sur demande)
├── assets/    
│   ├── theme_font/
│   └── theme_image/
├── ignore/
├── pages/ (vertion une page)
│   ├── nom.html
│   └── nom.css
├── pages/ (vertion plusieurs pages)
│   └── nom/
│      ├── nom.html
│      └── nom.css
└── .gitignore
```

`ignore/` est un dossier non suivi par git, destiné a stocker les ficher que vous ne souhaitez pas suivre avec git.  
`.gitignore` est déja configuré avec des éléments déja inioré  

## Utilisation
dans un terminal qui a été configuré pour taper la commabde que vous avez choisi ex: `newods`

puis choisier le nom de la première page (sans extension)

puis choisissez si c'est un projet une page ou plusieurs pages

puis choisissez si vous voulez initialiser un dépôt git local (ce qui fera automatiquement un commit initial)

et voila la structure de base de votre projet ODS est générée dans le répertoire courant.

## Installation
il faut configurer votre terminal pour que quand il tape la commande que vous choisissez (ex: `newods`) il exécute le script qui est rangé a un emplacement spécifique sur votre machine selon votre système d'exploitation et votre terminal.

exemple pour ma configuration (windows, gitbash):
j'ai ranger le script dans `C:\Users\mon_user\bin` et j'ai mon ficher `newods` sans extension et c'est le nom du fichier qui est la commande que je tape dans le terminal.:
```bash
C:\Users\mon_user\bin\newods
```
donc ca réagit maintenant quand je tape `newods` dans gitbash.

## notes
- le terminal doit étre ouvert apres avoir inséré le script dans le dossier
- il faut configurer le path du terminal pour qu'il puisse trouver le script
- ce script a été testé sous windows avec gitbash il est possible que des disfonctionnements apparaissent sous d'autres systèmes d'exploitation ou d'autres terminaux.

## Structure du dépôt de ce script
`archive/` c'est pour ranger des bout de code qui on été utiles pour faire le script mais qui ne sont pas utilisés dans la version finale.  
`test/` c'est dans ce dossier que on peut tester le script dans un environnement "contrôlé" avec un ficher .sh qui lance le script dans cette environnement contrôlé et le nettoie automatiquement après le test.  
`newods` c'est le seul script principal (le seul a copier et utils pour l'utilsier en condition réel).  
`README.md` c'est ce ficher que vous lisez actuellement.  