# Spec — report

> **Rol:** Plan voor het bachelorproef-PDF in de HOGENT-huisstijl.  
> **Niet hier:** de onderzoekswaarheid — die staat in [RESEARCH.md](../../research/RESEARCH.md).

- **Item:** [BACKLOG.md](../BACKLOG.md) · Nu
- **Status:** in uitvoering

## Doel

Een leeg maar geldig HOGENT-document dat met `make report` compileert en waarin de tekst uit RESEARCH/CONTEXT naast de docs groeit.

## Scope

- **In:** `report/` (sjabloon, lege hoofdstukken, `render.sh`), `make report`, mappeninfo in `AGENTS.md` en `docs/INDEX.md`
- **Buiten scope:** inhoud van de hoofdstukken, een eigen eVorm zonder Docker

## Raakvlakken

- `report/bachproef/main.tex` — hoofdbestand; metadata (auteur, promotor, titel)
- [ADR 0011](../../decisions/0011-de-bachelorproef-laadt-in-report-in-de-hogent-huisstijl.md)

## Slices

1. Sjabloon in `report/`, hoofdstukken leeg, één build-script (dit).
2. `make report` uitvoeren op een machine met Docker; PDF in `report/output/`.
3. Titel, (co-)promotor invullen; eerste tekst uit de inleiding.

## Acceptatie

- [ ] `make report` maakt een PDF zonder fouten in de log
- [ ] `report/output/` staat in git-ignore; logo's en fonts zijn binnen git
- [ ] Truth-docs bijgewerkt als de keuze duurt (ADR 0011)
