.PHONY: all FORCE

all: README.md

README.md: FORCE
	@{ \
		printf '# Guessing Game\n\n'; \
		printf 'A Bash game in which the player guesses the number of regular files in the current directory.\n\n'; \
		printf '## Build information\n\n'; \
		printf -- '- **Date and time when `make` was executed:** %s\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')"; \
		printf -- '- **Number of lines in `guessinggame.sh`:** %s\n\n' "$$(wc -l < guessinggame.sh | tr -d '[:space:]')"; \
		printf '## How to play\n\n'; \
		printf 'Run the following command from this project directory:\n\n'; \
		printf '```bash\n'; \
		printf 'bash guessinggame.sh\n'; \
		printf '```\n\n'; \
		printf 'The program counts regular files located directly in the current directory. It keeps asking until the correct number is entered.\n'; \
	} > README.md

FORCE:
