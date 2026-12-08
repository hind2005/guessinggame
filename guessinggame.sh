#!/usr/bin/env bash

# Count regular files directly inside the current directory.
count_files() {
    find . -maxdepth 1 -type f | wc -l | tr -d ' '
}

# Display a helpful message before asking for an estimate.
show_welcome() {
    echo "Bienvenue dans le jeu de devinette !"
    echo "Combien de fichiers se trouvent dans le répertoire actuel ?"
}

# Read and validate the user's answer.
read_guess() {
    local guess
    read -r -p "Votre estimation : " guess
    while [[ ! "$guess" =~ ^[0-9]+$ ]]; do
        echo "Veuillez saisir un nombre entier positif."
        read -r -p "Votre estimation : " guess
    done
    echo "$guess"
}

main() {
    local total
    local guess

    total=$(count_files)
    show_welcome

    while true; do
        guess=$(read_guess)

        if (( guess < total )); then
            echo "Trop bas ! Essayez encore."
        elif (( guess > total )); then
            echo "Trop haut ! Essayez encore."
        else
            echo "Félicitations ! Vous avez trouvé le bon nombre."
            break
        fi
    done
}

main
