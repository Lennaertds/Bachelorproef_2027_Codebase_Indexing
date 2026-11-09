# 0005 — Een meegegeven bron gaat meteen naar Agent_Engineering/bron

- **Status:** aanvaard
- **Datum:** 2026-11-09
- **Raakt:** `AGENTS.md`, [Agent_Engineering/bron/bronnen.md](../../../Agent_Engineering/bron/bronnen.md), [ADR 0004](0004-brondata-alleen-in-agent-engineering-bron-bronnen-md.md)

## Samenvatting

In de context van sessies op deze bachelorproef, geconfronteerd met bronnen die anders in de chat of in deze repo blijven, kozen we ervoor ze in dezelfde beurt in `Agent_Engineering/bron/` te zetten volgens de kop van `bronnen.md` en tegen een lokale kopie, om één bibliotheek te houden, en we aanvaarden dat een PDF daar fysiek bij komt te liggen.

## Context

ADR 0004 legt vast waar brondata woont. Zonder een beurtregel blijft een meegegeven link of PDF toch in de chat, of belandt het bestand in deze repo. De kop van `bronnen.md` zegt al hoe een § hoort: volgend nummer, Type, URL, thema, index en totaaloverzicht.

## Besluit

We verwerken een bron die de gebruiker meegeeft in dezelfde beurt. De § volgt de kop van [bronnen.md](../../../Agent_Engineering/bron/bronnen.md). Een PDF komt in `Agent_Engineering/bron/` onder `Auteur-Korte-Titel.pdf`, en de § linkt naar dat bestand. Een bron die al een § heeft, krijgt geen tweede nummer.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Alleen de link in de chat laten | De bibliotheek groeit niet |
| PDF of samenvatting in deze repo | Tweede bibliotheek |

## Gevolgen

- **Makkelijker:** een meegegeven bron is daarna als `§n` citeerbaar.
- **Moeilijker of risico:** een te dunne § (geen URL, verkeerd thema) vervuilt de gedeelde bibliotheek.
- **Te doen:** regel `Bron` in `AGENTS.md`; PDF-zin in de kop van `bronnen.md`.
