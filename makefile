	all: README.md

README.md: guessinggame.sh
	echo "# Projet Guessing Game" > README.md
	echo "Date de génération : $$(date)" >> README.md
	echo "" >> README.md
	echo "Nombre de lignes dans le script : $$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm README.md