# 0010 — Het Cardine-pack wordt een let-op-bundel zonder levende links

- **Status:** ingetrokken — het Cardine-pack vervalt (de gebruiker ruimt de map op); de sibling-links blijven een open punt van de gebruiker (zie *Intrekking*)
- **Datum:** 2026-11-25
- **Raakt:** `docs/context/cardine.md`, `docs/context/Cardine/`, `Makefile`, `scripts/check-links.sh`, `.gitignore`

## Samenvatting

In de context van `make check` dat rood stond, geconfronteerd met twee oorzaken — een kopie van Cardine die naar zijn eigen boom linkt, en links naar de sibling-repo’s `Agent_Engineering` en `IDE_Agentic` die niet in deze workspace staan — kozen we voor een linkcheck die uitgesloten mappen benoemt in plaats van stilzwijgend over te slaan, en tegen het herschrijven van honderden links in een kopie, om `make check` groen te houden zonder de regel voor onze eigen docs te verzwakken, en we aanvaarden dat de uitzondering zichtbaar in de output staat.

## Context

- `scripts/check-links.sh` keek in elke map en faalde op:
  **(a)** het Cardine-pack (`docs/context/cardine.md` plus ongeveer 35 bestanden in `docs/context/Cardine/`). Het komt uit een andere repo en linkt daar naar `decisions/`, `product/`, `bron/pdfs/`, `measurement/` en nog veel meer.
  **(b)** onze eigen docs die naar `../Agent_Engineering/` en `../IDE_Agentic/` wijzen (`AGENTS.md`, `README.md`, drie ADR’s, `research/bronnen.md`, `kernbronnen.md`, een log). Die siblings bestaan in deze workspace niet; `../` bevat alleen deze repo.
- Het pack repareren betekent honderden links herschrijven in een momentopname. Zodra Cardine een ADR hernummert, is die bewerking opnieuw nodig, en de link-informatie raakt verloren.
- De links naar de siblings zijn **wel juist** op de ontwikkelmachine, waar de repo’s naast elkaar staan. Ze zijn alleen onwaar in deze workspace en in de CI.

## Besluit

1. **Cardine-pack.** De map `docs/context/Cardine/` komt in `.gitignore` en blijft lokaal staan, met een zichtbare let-op-notitie bovenaan `docs/context/cardine.md`: een kopie van Cardine, lokaal om te lezen, niet in git.
2. **Uitzondering expliciet.** `make links` krijgt het zelfde oordeel als de rest: `scripts/check-links.sh` accepteert uit te sluiten mappen (`--exclude`), en een uitgesloten map verschijnt **met naam in de output**, zodat niemand denkt dat hij stilletjes groen is. De standaardregel voor onze eigen docs blijft staan.
3. **Siblings.** Aan de teksten verandert niets: de paden naar `../Agent_Engineering/` en `../IDE_Agentic/` zijn de echte locatie van de waarheid ([ADR 0003](0003-de-kennisbibliotheek-blijft-in-agent-engineering-bron.md), [ADR 0004](0004-brondata-alleen-in-agent-engineering-bron-bronnen-md.md)). Geprobeerd: symlinks `bron → ../Agent_Engineering/bron` en `IDE_Agentic → ../IDE_Agentic`. `ln -s` lukt in deze sandbox, maar het doel bestaat niet, dus de links blijven dood en `make links` slaat de kapotte symlinks over en faalt op de directe sibling-links. **Teruggedraaid:** geen symlinks in de repo. Gevolg: `make check` wordt volledig groen zodra de beide siblings naast deze repo staan. Zonder hen blijft `links` rood, met een foutmelding die de oorzaak bij naam noemt.
4. **CI** draait dezelfde `make check`. Zonder de siblings is de CI rood op precies die links. Dat is een bewuste keuze: geen groene vlek die zegt dat de bronnen er zijn. Lost de CI dat op (siblings klaarzetten, of één extra uitzondering met melding), dan is dat een later besluit en geen stilzwijgende extra regel in de Makefile.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Alle Cardine-links repareren | Honderden bewerkingen in een kopie die bij de volgende Cardine-wijziging opnieuw rood wordt |
| Cardine-map helemaal verwijderen | Het pack is de bron voor de pitch-antwoorden en de literatuur; de werkkopie blijft nuttig |
| Siblings erbij halen of kopiëren | AGENTS: `Agent_Engineering/bron/` hoort niet in deze repo; `IDE_Agentic` is lab, geen BP-waarheid |
| Ankerloze links helemaal niet checken | De linkcheck is de reden dat deze repo’s docs niet verrotten |

## Gevolgen

- **Makkelijker:** `make check` gaat over deze repo, niet over een momentopname van een andere. De uitzondering staat met naam in de output, en `make links` noemt de sibling-repo’s als oorzaak.
- **Moeilijker of risico:** zolang de siblings niet naast deze repo staan, blijft `links` rood. Wie clonet, krijgt het Cardine-pack niet; de pitches en de antwoorden dragen hun `§`-nummers zelf, dus de inhoud blijft leesbaar zonder het pack.

## Intrekking (25 nov)

Dit besluit is als oplossing ingetrokken. Het verklaart de dode links en houdt ze lokaal leesbaar, maar `make check` blijft rood zolang de siblings niet naast deze repo staan. Twee routes zijn geprobeerd en afgevallen:

- **Symlinks** naar `../Agent_Engineering/bron` en `../IDE_Agentic`: `ln -s` lukt, maar het doel bestaat niet, dus de links blijven dood.
- **Lokale kopieën** (`local-src/` met symlinks naar de siblings) en de links in de docs daarheen: nog steeds dood wanneer de siblings er niet zijn, en bovendien raakte het AGENTS.md-lijn die de sandbox vertrouwt. Volledig teruggedraaid.

De enige twee echte oplossingen zijn een keuze: (1) de siblings in de workspace zetten, dan is dit besluit genoeg en is `make check` groen; of (2) de sibling-links één keer als benoemde uitzondering aanvaarden. Het Cardine-deel (gitignore, zichtbare uitsluiting, eerlijke melding) blijft geldig; dat lost één van de twee oorzaken op en raakt de bron-links niet.

**Stand 25 nov (later):** de gebruiker ruimt `docs/context/Cardine/` op. De uitzondering voor die map is uit `LINK_IGNORE` in de `Makefile` gehaald. Open blijft: de links naar `../Agent_Engineering/` en `../IDE_Agentic/` (zie de twee routes hierboven).
