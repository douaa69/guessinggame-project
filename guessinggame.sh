#!/usr/bin/env bash

# Guessing Game: count regular files in the current directory.

count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d '[:space:]'
}

# Calculate the answer once, when the game starts.
total_files=$(count_files)

echo "Bienvenue dans le jeu Guessing Game !"
echo "Combien de fichiers se trouvent dans le répertoire actuel ?"

while true; do
    read -r -p "Votre estimation : " guess

    if [[ ! "$guess" =~ ^[0-9]+$ ]]; then
        echo "Veuillez saisir un nombre entier positif."
    else
        guess_number=$((10#$guess))

        if (( guess_number < total_files )); then
            echo "Votre estimation est trop basse. Réessayez !"
        elif (( guess_number > total_files )); then
            echo "Votre estimation est trop élevée. Réessayez !"
        else
            echo "Félicitations ! Vous avez trouvé le bon nombre : $total_files."
            break
        fi
    fi
done
