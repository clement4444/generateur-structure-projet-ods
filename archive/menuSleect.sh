

OPTIONS=(
  "Option 1"
  "Option 2"
  "Option 3"
  "Option 4"
)

selected=0

draw_menu() {
  clear
  echo "Choisis une option (↑/↓ puis Entrée) :"
  echo

  for i in "${!OPTIONS[@]}"; do
    if [[ $i -eq $selected ]]; then
      echo "👉 ${OPTIONS[$i]}"
    else
      echo "   ${OPTIONS[$i]}"
    fi
  done
}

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

  # Bouclage 0..N-1
  (( selected < 0 )) && selected=$((${#OPTIONS[@]} - 1))
  (( selected >= ${#OPTIONS[@]} )) && selected=0
done

clear
echo "✅ Sélection : ${OPTIONS[$selected]}"
echo "Index choisi : $selected"

# Ici tu déclenches l’action selon l’index
case "$selected" in
  0) echo "Action option 1" ;;
  1) echo "Action option 2" ;;
  2) echo "Action option 3" ;;
  3) echo "Action option 4" ;;
esac
