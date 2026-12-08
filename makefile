# Generate README.md every time make is run.
.PHONY: all FORCE

all: README.md

FORCE:

README.md: FORCE guessinggame.sh makefile
	@echo "---" > README.md
	@echo "layout: default" >> README.md
	@echo "permalink: /" >> README.md
	@echo "---" >> README.md
	@echo "" >> README.md
	@echo "# Jeu de devinette" >> README.md
	@echo "" >> README.md
	@echo "Un petit jeu Bash : devinez le nombre de fichiers présents dans le répertoire courant." >> README.md
	@echo "" >> README.md
	@echo "## Informations sur le projet" >> README.md
	@echo "" >> README.md
	@echo "- **Date et heure d'exécution de make :** $$(date '+%Y-%m-%d à %H:%M:%S %Z')" >> README.md
	@echo "- **Nombre de lignes de code dans guessinggame.sh :** $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md
	@echo "" >> README.md
	@echo "## Exécution" >> README.md
	@echo "" >> README.md
	@echo '```bash' >> README.md
	@echo "bash guessinggame.sh" >> README.md
	@echo '```' >> README.md
