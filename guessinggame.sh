#!/usr/bin/env bash
# guessinggame.sh - Devinez le nombre de fichiers du répertoire actuel

# Retourne le nombre de fichiers (hors sous-répertoires et fichiers cachés)
count_files() {
    ls -p | grep -vc '/'
}

# Vérifie que la saisie est un entier positif
is_number() {
    [[ $1 =~ ^[0-9]+$ ]]
}

total=$(count_files)
guess=""

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
    read -p "Entrez votre estimation : " guess

    if ! is_number "$guess"
    then
        echo "Veuillez entrer un nombre entier valide."
    elif [[ $guess -lt $total ]]
    then
        echo "Trop bas ! Essayez encore."
    elif [[ $guess -gt $total ]]
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations ! Il y a bien $total fichiers dans ce répertoire."
        break
    fi
done
