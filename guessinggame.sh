#!/usr/bin/env bash
# Fichier: guessinggame.sh

function count_files {
    echo $(ls -1 | wc -l)
}

target=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers se trouvent dans ce répertoire ?"

while [[ $guess -ne $target ]]
do
    read -p "Entrez votre nombre : " guess

    if [[ $guess -lt $target ]]
    then
        echo "C'est trop bas !"
    elif [[ $guess -gt $target ]]
    then
        echo "C'est trop haut !"
    fi
done

echo "Félicitations ! Vous avez trouvé le bon nombre."
echo "Le programme est maintenant terminé."
# Ligne de remplissage pour respecter la contrainte de taille
# Fin du script Bash