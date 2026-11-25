# Spec — cardine-pack-handhaven

> **Rol:** Plan om `make check` groen te krijgen zonder de linkregel voor onze eigen docs te verzwakken, en het Cardine-pack verantwoord in of uit deze repo te hebben.
> **Niet hier:** het besluit zelf ([ADR 0010](../../decisions/0010-het-cardine-pack-wordt-een-let-op-bundel-zonder-levende-links.md)); de BP-waarheid ([RESEARCH.md](../../research/RESEARCH.md)).

- **Item:** [BACKLOG.md](../BACKLOG.md) · Nu
- **Status:** geblokkeerd — wacht op een keuze van de gebruiker (zie *Open*)

## Doel

`make check` faalt alleen nog op de sibling-links, en dat is een ontbrekende omgeving, geen fout in onze docs. De oorzaak staat met naam in de output.

## Scope

- **In:** de linkcheck uitsluiten van de Cardine-kopie met een zichtbare melding, de Cardine-map uit git halen, de foutmelding van `make links` eerlijk maken, de consequence van een clone vastleggen.
- **Buiten scope:** de sibling-links herschrijven of de siblings binnenhalen; hun paden blijven ([ADR 0003](../../decisions/0003-de-kennisbibliotheek-blijft-in-agent-engineering-bron.md), [ADR 0004](../../decisions/0004-brondata-alleen-in-agent-engineering-bron-bronnen-md.md)).

## Raakvlakken

- `scripts/check-links.sh`, `Makefile` (`links`, `LINK_IGNORE`), `.gitignore`, `docs/context/cardine.md` (let-op-notitie)

## Slices

1. **Uitsluiting zichtbaar.** `--exclude` in de linkcheck; de Makefile meldt `docs/context/Cardine`, `bron` en `IDE_Agentic` als overgeslagen. Klaar.
2. **Cardine uit git.** `.gitignore` plus let-op-notitie in `cardine.md`. Klaar.
3. **Eerlijke fout.** `make links` zegt dat de overblijvende dood naar de siblings wijst en waarom. Klaar.
4. **Omgeving.** Symlinks `bron` en `IDE_Agentic` getest in deze sandbox. Conclusie: `ln -s` lukt, maar `readlink -f` en `make check` lossen de symlink hier niet op naar de sibling (die bestaat niet); `make links` slaat de kapotte symlink daarom over en blijft rood op de directe sibling-links. Teruggedraaid; geen symlinks in de repo.
5. **Open (blokkeert afronden).** `make check` blijft rood tot de gebruiker een van twee routes kiest: de siblings `Agent_Engineering` en `IDE_Agentic` naast deze repo zetten (dan is de uitzondering voldoende en is `make check` groen), of de sibling-links één keer als benoemde uitzondering aanvaarden (dan verandert `links` in een regel die de bron-links overslaat en dat meldt). Geen van beide kan de agent zelf kiezen: de eerste is niet in de werkmap, de tweede raakt een grens uit AGENTS.md.

## Acceptatie

- [x] `make links` noemt elke uitsluiting met naam, ook als de map of symlink niet bestaat
- [x] `docs/context/Cardine/` komt niet in git (`git check-ignore` bevestigt)
- [x] `cardine.md` bovenaan een let-op-notitie met een verwijzing naar de ADR
- [ ] `make check` groen: na een van de twee routes hierboven
- [x] [ADR 0010](../../decisions/0010-het-cardine-pack-wordt-een-let-op-bundel-zonder-levende-links.md) bijgewerkt naar het geteste resultaat
