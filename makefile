.PHONY: all README.md

all: README.md

README.md: guessinggame.sh
	printf '# Guessing Game\n\n' > README.md
	printf 'Date and time make was run: %s\n\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	printf 'Number of lines in guessinggame.sh: %s\n' "$$(wc -l < guessinggame.sh | tr -d '[:space:]')" >> README.md
