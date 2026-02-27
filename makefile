all: README.md

README.md: guessinggame.sh
	echo "# Project: Guessing Game" > README.md
	echo "" >> README.md
	echo "### Date and Time of Execution:" >> README.md
	date >> README.md
	echo "" >> README.md
	echo "### Number of lines in guessinggame.sh:" >> README.md
	wc -l < guessinggame.sh >> README.md

clean:
	rm README.md