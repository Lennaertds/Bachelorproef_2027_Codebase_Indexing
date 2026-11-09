# 0003 — De kennisbibliotheek blijft in Agent_Engineering/bron

- **Status:** vervangen door 0004
- **Datum:** 2026-11-09
- **Raakt:** `AGENTS.md`, [Agent_Engineering/bron](../../../Agent_Engineering/bron/INDEX.md), `docs/research/bronnen.md`

## Samenvatting

In de context van deze bachelorproef naast de Agent_Engineering-repo, geconfronteerd met het risico op een tweede kopie van principes, §-samenvattingen en fundament, kozen we ervoor die bibliotheek alleen in `Agent_Engineering/bron/` te laten staan en tegen een kopie in deze repo, om één library te houden, en we aanvaarden dat agents die map JIT moeten openen in de sibling-repo.

## Context

`Agent_Engineering/bron/` is de kennisbibliotheek (principes, §-samenvattingen, fundament) en zegt zelf: nooit kopiëren naar een project. Deze repo heeft daarnaast een korte BP-werkindex in `docs/research/bronnen.md` (`B1`…), met de volledige AE-§-teksten bewust erbuiten. Zonder een regel in `AGENTS.md` kan een sessie die bibliotheek alsnog hierheen halen.

## Besluit

We laten de kennisbibliotheek in [Agent_Engineering/bron](../../../Agent_Engineering/bron/INDEX.md) staan. We kopiëren die map niet naar deze repo. `docs/research/bronnen.md` blijft de gecureerde BP-werkindex en wordt geen tweede library.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| De map `bron/` hierheen kopiëren of spiegelen | Twee bibliotheken lopen uit elkaar |
| De BP-werkindex schrappen | `B1`… is de bronnenlijst van dit onderzoek, geen kopie van de AE-§-teksten |

## Gevolgen

- **Makkelijker:** één plek voor principes, § en fundament; `AGENTS.md` wijst erheen.
- **Moeilijker of risico:** een link naar de sibling-repo werkt alleen als beide mappen naast elkaar staan.
- **Te doen:** grens en nooit-regel in `AGENTS.md`.
