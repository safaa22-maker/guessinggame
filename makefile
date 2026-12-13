.PHONY: all clean

all: README.md

# .PHONY garantit que README.md est régénéré à chaque exécution de make
README.md:
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "Date et heure d'exécution de make : $$(date '+%Y-%m-%d %H:%M:%S')" >> README.md
	@echo "" >> README.md
	@echo "Nombre de lignes de code dans guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md

.PHONY: README.md

clean:
	rm -f README.md
