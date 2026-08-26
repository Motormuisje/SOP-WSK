# Apex Rainier — Winterswijk (NLK1)

Site-specifieke kopie van de planningstool met **oranje** accentkleur
(de standaardversie is blauw). Zo zie je in één oogopslag welke site je voor je
hebt — dat voorkomt dat cijfers van sites door elkaar lopen.

## Draaien
```
pip install -r requirements.txt
start.cmd
```
Draait op **poort 5001** met data-map `%LOCALAPPDATA%\SOPPlanningEngine_Winterswijk`.
Beide sites kunnen zo tegelijk draaien zonder elkaar te raken.

> Start je met `python main.py` (zonder `start.cmd`), dan valt de app terug op de
> GEDEELDE standaard data-map en delen de sites hun sessies en MoM-snapshot.
> Gebruik `start.cmd`.

## Wat is er gewijzigd t.o.v. de hoofdversie
Alleen de **kleurwaarden** van blauw/indigo zijn vervangen door oranje, in:
- `ui/static/vendor/tailwind.css`
- `ui/templates/index.html`
- `ui/static/sop_planning.js`

De klassenamen (`bg-blue-600` enz.) zijn bewust ONgewijzigd: `vendor/tailwind.css`
is een purged build zonder oranje-klassen, dus hernoemen zou de opmaak slopen.
Groen (succes), rood (fout) en amber (waarschuwing) houden hun betekenis;
de donkere `slate`-chrome is ongemoeid.

Rekenlogica, engines en data zijn **identiek** aan de hoofdversie
(inclusief de SAP-getalparser die de ruwe voorraad-export met eenheden leest).

## Let op
Dit is een zelfstandige repo, afgesplitst van de hoofdversie. Fixes in de
hoofdversie komen hier **niet** vanzelf terecht: bijwerken doe je door bestanden
te kopiëren uit `SOP tool/SOP_Git`, met uitzondering van de vijf site-specifieke
bestanden (`README.md`, `start.cmd` en de drie UI-bestanden hierboven).
De oude generator `build_sites.py` bestaat niet meer.
