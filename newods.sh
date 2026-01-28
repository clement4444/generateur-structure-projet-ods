#!/bin/bash
#chmod +x create.sh

# arrete le script avec des sécurités
set -euo pipefail

# affiche le menu de sélection d'une liste d'options passées en argument
# $1 titre, $2 options
input_select() {
  local selected=0
  local titre="$1"
  local -n OPTIONS="$2"
  local key

  draw_menu() {
    clear
    echo "$titre"
    echo

    for i in "${!OPTIONS[@]}"; do
      if [[ $i -eq $selected ]]; then
        echo -e "  🟢 \e[32m${OPTIONS[$i]}\e[0m"
      else
        echo -e "  ⚫ \e[31m${OPTIONS[$i]}\e[0m"
      fi
    done
  }

  set +e
  while true; do
    draw_menu

    # Lit une touche sans affichage
    IFS= read -rsn1 key

    # Flèches = séquence ESC + [A/[B
    if [[ $key == $'\x1b' ]]; then
      IFS= read -rsn2 key
      case "$key" in
        "[A") ((selected--)) ;; # haut
        "[B") ((selected++)) ;; # bas
      esac
    elif [[ $key == "" ]]; then
      # Entrée
      break
    fi

    # si on dépasse les bornes, on revient au début/fin
    (( selected < 0 )) && selected=$((${#OPTIONS[@]} - 1))
    (( selected >= ${#OPTIONS[@]} )) && selected=0
  done

  set -e
  menu_selected=$selected
  # option selectionnée efface le menu
  clear
  return 0
}

create_ficher() {
  if [ -f $1 ]; then
    # si le ficher existe déjà 
    echo "⚠️  le ficher $1 existe déjà"
    return 1
  else
    # sinon on le crée
    touch -- $1
    return 0
  fi
}

create_dossier() {
  if [ -d $1 ]; then
    # si le dossier existe déjà
    echo "⚠️  le dossier $1 existe déjà"
    return 1
  else
    # sinon on le crée
    mkdir -- $1
    return 0
  fi
}

# demande le nom du projet à l'utilisateur
read -p "Quelle est le nom de la première pages: " PAGES_NAME

# arrete le script si le nom est invalide (les / et .. ne sont pas autorisés et le nom ne peut pas être vide)
if [[ "$PAGES_NAME" == *"/"* || "$PAGES_NAME" == *".."* || "$PAGES_NAME" == *" "* || -z "$PAGES_NAME" ]]; then
  echo "❌ Nom invalide. Le nom ne doit pas contenir de '/' ou de '..' et ne peut pas être vide et ne doit pas contenir d'espace."
  exit 1
fi


# demande si le projet a une page ou plusieurs pages
optionPages=(
  "Une seule page"
  "Plusieurs pages"
)
input_select "Le projet a-t-il une ou plusieurs pages ?" optionPages
selectedNbPages=$menu_selected


# demande si l'utilisateur veut un dépôt Git
optionGit=(
  "Oui git"
  "Non pas de git"
)
input_select "Voulez-vous un dépôt Git ?" optionGit
selectedGit=$menu_selected

# crée les ficher du projet
create_dossier pages
create_dossier assets
create_dossier assets/theme_image
create_dossier assets/theme_font
create_dossier ignore


# si un .gitignore existe déja on le conserve sans rajouter de chose
if [ -f ".gitignore" ]; then
  create_ficher .gitignore
else
  create_ficher .gitignore
  echo -e "ignore \n.vscode \n.env \nnode_modules" > .gitignore
fi

# architechture du projet en fonction du nombre de pages
if [ "$selectedNbPages" -eq 0 ]; then
  create_ficher "pages/${PAGES_NAME}.html"
  create_ficher "pages/${PAGES_NAME}.css"
else
  create_dossier "pages/${PAGES_NAME}"
  create_ficher "pages/${PAGES_NAME}/${PAGES_NAME}.html"
  create_ficher "pages/${PAGES_NAME}/${PAGES_NAME}.css"
fi


if [ "$selectedGit" -eq 0 ]; then
  # verifie si git est installé
  # en cas eurreur on envoie le message a la poubelle et change de canal l'eurreur pour ne pas l'afficher a l'utilisateur
  if command -v git >/dev/null 2>&1; then
    git init
    git add .
    git commit -m "Initial commit"
  else
    echo "❌  Git n'est pas installé. Le dépôt Git n'a pas été créé."
  fi
fi

echo "✅ Projet créé avec succès !"