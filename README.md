# Akademische Homepage – Template

Dieses Repository ist ein Template für eine akademische Homepage auf Basis von
[Quarto](https://quarto.org/).

**Wichtig:** Bitte nutzt die Schaltfläche **„Use this template"** oben rechts auf GitHub,
um eine eigene Kopie dieses Repositories zu erstellen – nicht „Fork" oder „Clone".

**Hinweis zur `.gitignore`:** Der gerenderte Output (`_site/`) und Quarto-Caches
(`_freeze/`, `.quarto/`) sind standardmäßig ignoriert – das ist korrekt, solange ihr
mit `quarto publish` deployed (siehe [Deployment](#deployment)).
Wer stattdessen **GitHub Pages** mit einem `docs/`-Ordner nutzen möchte, muss
`_site/` aus der `.gitignore` entfernen und `output-dir: docs` in `_quarto.yml` ergänzen.

---

## Voraussetzungen

Folgende Software muss installiert sein:

| Software | Version | Download |
|---|---|---|
| [Quarto](https://quarto.org/docs/get-started/) | ≥ 1.4 | quarto.org |
| [RStudio](https://posit.co/download/rstudio-desktop/) | aktuell | posit.co |
| [Python 3](https://www.python.org/downloads/) | ≥ 3.8 | python.org |
| [Zotero](https://www.zotero.org/) + [Better BibTeX](https://retorque.re/zotero-better-bibtex/) | aktuell | retorque.re |

---

## Erste Schritte

### 1. Repository aus dem Template erstellen

Klicke auf **„Use this template" → „Create a new repository"** auf GitHub.
Danach das neue Repository lokal klonen:

```bash
git clone https://github.com/DEIN-USERNAME/DEIN-REPO-NAME.git
cd DEIN-REPO-NAME
```

### 2. Virtuelle Python-Umgebung einrichten (einmalig)

Das Python-Skript benötigt das Paket `bibtexparser`. Es empfiehlt sich, es in einer
projektlokalen virtuellen Umgebung zu installieren, damit es nicht mit anderen
Python-Projekten kollidiert.

```bash
# Mac/Linux:
python3 -m venv .venv
source .venv/bin/activate
pip3 install -r requirements.txt
```

```bat
REM Windows (Eingabeaufforderung):
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
```

Die Render-Skripte (`render_web.sh` / `render_web.bat`) aktivieren das venv
automatisch, sobald der Ordner `.venv/` im Projektroot vorhanden ist.

### 3. Grundlegende Anpassungen

Suche in allen Dateien nach `TODO` – diese Stellen müssen angepasst werden:

| Datei | Was anpassen |
|---|---|
| `_quarto.yml` | Websitetitel, Footer-Name |
| `index.qmd` | Name, Foto, Bio-Text, Links (ORCID, Google Scholar, Institutsseite) |
| `about.qmd` | Position, Ausbildung, Forschungsinteressen, Kontakt |
| `scripts/create_bibliography.py` | `my_name_1` und `my_name_2` auf eigenen Nachnamen setzen |

### 4. Eigenes Foto einbinden

Lege dein Foto im Ordner `img/` ab (z. B. `img/mein-foto.jpg`) und passe in
`index.qmd` die Zeile `image: img/placeholder.jpg` entsprechend an.

### 5. Vorschau starten

In RStudio: **Build → Render Website** oder im Terminal:

```bash
quarto preview
```

---

## Workflow: Publikationsliste aktualisieren

Die Publikationsliste wird automatisch aus BibTeX-Dateien generiert.

### Zotero-Export einrichten (einmalig)

1. In Zotero: **Bearbeiten → Einstellungen → Better BibTeX**
2. Kollektion mit Publikationen auswählen → Rechtsklick → **„Exportiere Kollektion"**
3. Format: **Better BibTeX** wählen, Häkchen bei **„Automatisch aktualisieren"**
4. Speicherort: `research/publications/publications.bib` im Projektordner

Analog für Vorträge: `talks/keynotes.bib`

### Nachnamen im Skript eintragen

In `scripts/create_bibliography.py` die Variablen anpassen:

```python
my_name_1 = 'mustermann'           # TODO: Eigenen Nachnamen eintragen
my_name_2 = 'mustermann-variante'  # TODO: Ggf. Geburtsname oder Variation
```

Der eigene Name wird in der Publikationsliste dann **fett** hervorgehoben.

### Bibliographie generieren und Website bauen

```bash
# Mac/Linux:
bash render_web.sh
```

```bat
REM Windows (Eingabeaufforderung oder Doppelklick):
render_web.bat
```

Das Skript schreibt die formatierten Einträge in die `.qmd`-Dateien
(zwischen den HTML-Anker-Kommentaren) und rendert anschließend die Website.

---

## Deployment

### Quarto Pub (empfohlen für den Einstieg)

```bash
quarto publish quarto-pub
```

Beim ersten Aufruf wird ein kostenloses Konto auf [quartopub.com](https://quartopub.com/) angelegt.

### Netlify

```bash
quarto publish netlify
```

Beim ersten Aufruf nach einem Netlify-Konto gefragt oder automatisch angelegt.

**Hinweis:** Es wird kein `output-dir: docs` in `_quarto.yml` benötigt –
`quarto publish` übernimmt das Deployment direkt.

---

## Dateistruktur

```
academic-website-template/
├── _quarto.yml                          # Website-Konfiguration
├── index.qmd                            # Startseite (About-Layout: trestles)
├── about.qmd                            # CV-Seite
├── styles.css                           # Eigenes CSS
├── render_web.sh                        # Build-Skript (Mac/Linux)
├── img/
│   └── placeholder.jpg                  # Platzhalterfoto → durch eigenes ersetzen
├── research/
│   └── publications/
│       ├── index.qmd                    # Publikationsseite
│       ├── publications.bib             # BibTeX-Datei (aus Zotero, akademisch)
│       └── nonacademic.bib              # BibTeX-Datei (Blogbeiträge, Artikel etc.)
├── talks/
│   ├── index.qmd                        # Vortragsseite
│   ├── keynotes.bib                     # BibTeX-Datei für Vorträge
│   └── podcasts.bib                     # BibTeX-Datei für Interviews/Podcasts
├── data/                                # Leer – für eigene Datendateien
└── scripts/
    └── create_bibliography.py           # BibTeX → Markdown Konverter
```

---

## Weitere Ressourcen

- Referenz-Homepage: <https://claudius-graebner.netlify.app>
- Referenz-Repository: <https://github.com/graebnerc/AcademicWebsite>
- Workshop-Materialien: [URL einfügen] <!-- TODO: URL der Workshop-Materialien eintragen -->
- Quarto-Dokumentation: <https://quarto.org/docs/websites/>
