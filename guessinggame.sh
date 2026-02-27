#!/usr/bin/env bash
# File: guessinggame.sh

function get_file_count {
    local count=$(ls -1 | wc -l)
    echo $count
}

file_count=$(get_file_count)
user_guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Pouvez-vous deviner combien de fichiers se trouvent dans ce dossier ?"

while [[ $user_guess -ne $file_count ]]
do
    read -p "Entrez votre estimation : " user_guess

    if [[ $user_guess -lt $file_count ]]
    then
        echo "C'est trop bas ! Réessayez."
    elif [[ $user_guess -gt $file_count ]]
    then
        echo "C'est trop haut ! Réessayez."
    fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre."
echo "Le programme est maintenant terminé."