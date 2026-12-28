#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers du répertoire actuel

# Compte les fichiers ordinaires, sans les dossiers ni les fichiers cachés
function compter_fichiers {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

nombre=$(compter_fichiers)

echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
    echo -n "Votre réponse : "
    read -r reponse || exit 1

    if [[ ! $reponse =~ ^[0-9]+$ ]]
    then
        echo "Veuillez saisir un nombre entier positif."
    elif (( 10#$reponse < nombre ))
    then
        echo "Trop bas ! Essayez encore."
    elif (( 10#$reponse > nombre ))
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Bravo ! Il y a bien $nombre fichiers."
        break
    fi
done
