# Docs — kaart

> Eén ingang. Open alleen het bestand bij je vraag.  
> Structuur volgt Agent_Engineering `standaard/skelet.md` (solo + research/assignment).

## Context — waarom en voor wie

- [CONTEXT.md](context/CONTEXT.md) — Domein, probleem, doel, scope, siblings
- [assignment.md](context/assignment.md) — Schoolopdracht, deadlines, randvoorwaarden

## Onderzoek — wat we weten / vragen

- [RESEARCH.md](research/RESEARCH.md) — OV, deelvragen, methode, metrieken, open keuzes
- [bronnen.md](research/bronnen.md) — Verwijzing naar Agent_Engineering `bron/bronnen.md`
- [kernbronnen.md](research/kernbronnen.md) — Abstracts: waarop steunen, wat niet uitwerken
- [wantlist.md](research/wantlist.md) — Nog te verwerven
- `research/experiments/` — Later: experimentverslagen

## Werk — status (niet vooraf lezen)

- [BACKLOG.md](work/BACKLOG.md) — Index: korte regel + link
- `work/specs/` — Plan per item; sjabloon `_template.md`
- `work/logs/` — Dag-logs

## Besluiten

- `decisions/` — Eén ADR per besluit (`make adr t="…"`). Sjabloon: `_template.md`.

## Deliverables

- `deliverables/` — Voorstel-PDF/LaTeX, poster, … (uitvoer, geen waarheid)
- [`../report/`](../report/) — Bachelorproef in HOGENT-huisstijl; hoofdstukken in `report/bachproef/`, bouwen met `make report`

## Make

Zie root-`Makefile` / `make help`. Afronden: `make check`.
