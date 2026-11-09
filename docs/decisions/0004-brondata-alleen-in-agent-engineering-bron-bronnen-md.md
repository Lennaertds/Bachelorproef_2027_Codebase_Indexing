# 0004 — Brondata alleen in Agent_Engineering/bron/bronnen.md

- **Status:** aanvaard
- **Datum:** 2026-11-09
- **Raakt:** `docs/research/bronnen.md`, `AGENTS.md`, [Agent_Engineering/bron/bronnen.md](../../../Agent_Engineering/bron/bronnen.md), [ADR 0003](0003-de-kennisbibliotheek-blijft-in-agent-engineering-bron.md)

## Samenvatting

In de context van deze bachelorproef naast de Agent_Engineering-repo, geconfronteerd met een tweede bronnenkaart (`B1`…) naast `§n`, kozen we ervoor alle brondata in `Agent_Engineering/bron/bronnen.md` te houden en tegen een lokale werkindex, om één bibliotheek te hebben, en we aanvaarden dat een nieuwe bron eerst daar een § krijgt.

## Context

ADR 0003 hield de bibliotheek in `Agent_Engineering/bron/` en liet `docs/research/bronnen.md` een eigen `B1`…-kaart. Die kaart herhaalde bronnen die al een § hadden en verzamelde de andere alleen hier. Citaties liepen daardoor op twee nummeringen.

## Besluit

We schrijven brondata alleen in [Agent_Engineering/bron/bronnen.md](../../../Agent_Engineering/bron/bronnen.md) en citeren `§n`. `docs/research/bronnen.md` verwijst daarheen en noemt welke § deze BP gebruikt. Een nieuwe bron krijgt het volgende vrije §, een rij in `bronnen-index.md` en een plek in het totaaloverzicht. Oordeel over wat een bron voor deze BP bewijst blijft in `docs/research/`.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| De `B1`…-kaart hier houden | Twee nummeringen en twee kaarten |
| De samenvattingen hierheen kopiëren | De bibliotheek loopt uit elkaar |

## Gevolgen

- **Makkelijker:** één plek om een bron te zoeken, bij te schrijven en te citeren.
- **Moeilijker of risico:** een § wijzigen raakt ook andere projecten die dezelfde bibliotheek lezen. De sibling-repo moet naast deze map staan.
- **Te doen:** verwijzing in `docs/research/bronnen.md`; grens in `AGENTS.md`. ADR 0003 is vervangen.
