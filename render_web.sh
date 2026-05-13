#!/bin/bash
# Baut die akademische Homepage vollständig neu.
#
# Verwendung:
#   Mac/Linux:  bash render_web.sh
#   Windows:    render_web.bat  (liegt im selben Verzeichnis)
#
# Das Skript muss aus dem Projektroot-Verzeichnis ausgeführt werden.
# Einmalige Einrichtung: siehe README.md → "Virtuelle Python-Umgebung"

# Virtuelles Environment aktivieren, falls vorhanden
if [ -d ".venv" ]; then
    source .venv/bin/activate
fi

echo "Schritt 1: Bibliographie aus BibTeX-Dateien generieren..."
python3 scripts/create_bibliography.py

echo "Schritt 2: Quarto-Website rendern..."
quarto render

echo "Fertig. Die Website befindet sich im Verzeichnis '_site'."
