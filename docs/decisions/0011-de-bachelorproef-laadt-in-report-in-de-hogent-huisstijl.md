# 0011 — De bachelorproef laadt in `report/` in de HOGENT-huisstijl

- **Status:** voorgesteld
- **Datum:** 2026-11-26
- **Raakt:** `report/`, `Makefile` (`report`, `clean`), `.gitignore`, `AGENTS.md`

## Samenvatting

In de context van de opdracht om het HOGENT-bachelorproefsjabloon in deze repo te gebruiken, zonder er meer mee bezig te zijn dan nodig, kozen we voor een map `report/` met het sjabloon en lege hoofdstukken, één `make report` als instap, en tegen de sjabloon-README, voorbeeld-PDF's en lorem-ipsum-tekst, om de thesis naast de docs-boom (docs, scripts) te houden en het sjabloon een vaste, onopvallende plek te geven, en we aanvaarden dat de sjabloonbestanden één keer moeten worden meegevolgd in git.

## Context

HOGENT vereist de vormgeving van `HoGentTIN/latex-hogent-bachproef` (klasse `hogentreport`, Montserrat, logo's). Die repo kwam mee als losse map `latex-hogent-bachproef-main/` in de OP-wortel. In het sjabloon draait alles rond de thesis-PDF; hier is de repo SSOT voor onderzoeksinhoud. Twee problemen bij een gewone kopie:

- *Vindbaarheid.* De SSOT-wortel moest schoon blijven.
- *Verborgen afhankelijkheden.* De root-`.gitignore` bevat `*.pdf`. Het sjabloon levert logo's als PDF/PNG, en een naïeve samenvoeging van de twee gitignore-bestanden zou de logo-assets stilzwijgend uit git houden. Door `report/.gitignore` intact te laten (die negeert alleen tussentijdse PDF's) en de root slechts gerichte opruimregels te geven, blijven fonts en logo's meegevolgd.

## Besluit

1. **Map `report/`.** Het sjabloon staat integraal in `report/` (klasse, fonts, graphics, Docker-build, `bachproef/`, `voorstel/`, `poster/`), met het hoofdbestand `report/bachproef/main.tex`. De mapnaam is neutraal en claimt niet meer dan het einddocument.
2. **Leeg bij start.** De instructieteksten per hoofdstuk zijn commentaar; er is geen lopende tekst, geen lorem ipsum en geen voorbeeld-figuur/listing in de PDF. Wat resteert zijn de titel en de metadata.
3. **Eén instap.** `make report` (binnen de repo-root) roept `report/render.sh` aan: Docker-image uit `report/docker/Dockerfile`, `latexmk -xelatex -shell-escape` naar `report/output/`. Meerdere sjabloon-scripts (`make_*.sh/.bat`, `docker/render_thesis.sh`, `voorstel/Makefile`) zijn tot dat ene script en die ene target herleid; `make clean` wist `report/output/` mee.
4. **Wat niet meekomt.** Sjabloon-README en de twee voorbeeld-PDF's; `report/.gitignore` negeert de gegenereerde PDF's zelf. `.gitattributes` en `.vscode/` van het sjabloon blijven; de repo-root krijgt eigen LaTeX-regels die alleen `report/` raken.
5. **Commando zichtbaar.** `report` staat in de AGENTS-commandotabel; de docs-kaart (`docs/INDEX.md`) verwijst naar `report/` als deliverable-bron.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Sjabloonmap los in de repo-root laten | Vervuilt de SSOT-wortel en `make` vindt hem niet; de losse map is zonder naam |
| `docs/deliverables/` als thuislocatie | Deliverables zijn uitvoer, geen bron; fonts/logo's zouden de docs-boom ingroeien |
| README en scripts van het sjabloon terugzetten en bewaren | Twee README's, één voor build en één voor inhoud: dubbel onderhoud |
| `.gitignore` van het sjabloon bij de root voegen | De root heeft eigen regels; de sjabloon-versie wist `*.eps` en de generieke `*.pdf` zou ons eigen verleden met logo-PDF's stukmaken |

## Gevolgen

- **Makkelijker:** één target (`make report`) en één hoofdbestand; de vormgeving is vast en vraagt geen nieuwe keuzes.
- **Moeilijker of risico:** het sjabloon is een momentopname; bij een nieuwe HOGENT-versie is een handmatige vergelijking nodig. `report/` draagt ~5 MB aan fonts en logo's in git.
- **Te doen:** `make report` op een machine met Docker als eerste buildbewijs; in `main.tex` nog de titel en de namen invullen.
