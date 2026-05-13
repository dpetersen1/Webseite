@echo off
REM Baut die akademische Homepage vollständig neu.
REM
REM Verwendung:
REM   Windows:    render_web.bat  (Doppelklick oder im Terminal)
REM   Mac/Linux:  bash render_web.sh
REM
REM Das Skript muss aus dem Projektroot-Verzeichnis ausgeführt werden.
REM Einmalige Einrichtung: siehe README.md -> "Virtuelle Python-Umgebung"

REM Virtuelles Environment aktivieren, falls vorhanden
IF EXIST .venv\Scripts\activate.bat (
    call .venv\Scripts\activate.bat
)

echo Schritt 1: Bibliographie aus BibTeX-Dateien generieren...
python scripts\create_bibliography.py
if errorlevel 1 (
    echo FEHLER: Python-Skript fehlgeschlagen.
    echo Hinweis: Wurde die virtuelle Umgebung eingerichtet?
    echo         python -m venv .venv
    echo         .venv\Scripts\activate
    echo         pip install -r requirements.txt
    pause
    exit /b 1
)

echo Schritt 2: Quarto-Website rendern...
quarto render
if errorlevel 1 (
    echo FEHLER: quarto render fehlgeschlagen.
    pause
    exit /b 1
)

echo Fertig. Die Website befindet sich im Verzeichnis '_site'.
pause
