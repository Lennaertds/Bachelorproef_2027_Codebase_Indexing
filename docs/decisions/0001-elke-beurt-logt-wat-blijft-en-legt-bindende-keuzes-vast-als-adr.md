# 0001 — Elke beurt logt wat blijft en legt bindende keuzes vast als ADR

- **Status:** aanvaard
- **Datum:** 2026-11-08
- **Raakt:** `AGENTS.md`, `docs/work/logs/`, `docs/decisions/`

## Samenvatting

In de context van agentsessies op deze repo, geconfronteerd met uitkomsten en keuzes die anders alleen in de chat blijven, kozen we voor een dag-log plus een ADR per bindende keuze en tegen chat-only of alles-in-één-log, om de BP-waarheid in de repo te houden, en we aanvaarden het risico op log-ruis als de lat te laag ligt.

## Context

`make log` en `make adr` bestonden al, met sjablonen, maar niets verplichtte een beurt om ze te gebruiken. Chats en sibling-notities zijn geen BP-waarheid. `AGENTS.md` moet kort blijven (richtlijn ≤ ~70 regels, fout boven 90).

## Besluit

We schrijven aan het eind van elke prompt de blijvende feiten in `docs/work/logs/<vandaag>.md`. We leggen een keuze die later werk bindt vast als ADR in `docs/decisions/`, status `aanvaard` als de gebruiker hem koos. Een fix, typo of vraag zonder keuze krijgt geen ADR.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Alleen de chat | Verdwijnt uit de repo; telt niet als BP-waarheid |
| Eén doorlopend logbestand | Mengt dagen en besluiten; ADR’s zijn het besluitformaat |
| Elke wijziging als ADR | Ruis; een fix is geen besluit |

## Gevolgen

- **Makkelijker:** gedaan, mislukt en bindende keuzes staan in de repo en zijn linkenbaar.
- **Moeilijker of risico:** een te lage lat vult de dag-log; `AGENTS.md` mag niet uitdijen met voorbeelden.
- **Te doen:** sectie `Elke beurt` in `AGENTS.md` (de opdracht voor volgende beurten).
