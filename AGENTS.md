# AGENTS

> Docs-kaart: [docs/INDEX.md](docs/INDEX.md). Commando's: `make` / `make help`.

## Commando's

| Target | Wanneer |
|--------|--------|
| `make check` | Afronden van een wijziging — dode links + docs-skelet |
| `make check-full` | Nu = check; later + eval/pilot |
| `make links` | Alleen linkcheck |
| `make docs-health` | Onderhoud: links, AGENTS-lengte, oudste docs |
| `make doctor` | Basis-tools aanwezig? |
| `make spec s=<slug>` | Nieuwe spec + BACKLOG-regel onder Nu |
| `make log` | Dag-log vandaag |
| `make adr t="…"` | Nieuwe ADR in `docs/decisions/` |
| `make experiment s=<slug>` | Experimentverslag in `docs/research/experiments/` |
| `make report` | Bachelorproef-PDF via `report/` (Docker) |
| `make clean` | `tmp/` en `report/output/` leeg |

Persoonlijke targets: `local.mk` (niet in git). Apps later via `apps/*/app.mk`.

## Grenzen

- BP-waarheid alleen hier — niet in `IDE_Agentic/README` of AE `meten/bachelorproef.md`.
- Recentere docs hier > oudere chats/sibling-notities.
- BACKLOG = index (korte regel + link); plan in `docs/work/specs/`.
- Specs onder `docs/work/specs/`; research in `docs/research/`; opdracht in `docs/context/assignment.md`.
- Brondata alleen in de sibling-repo [Agent_Engineering/bron/bronnen.md](../Agent_Engineering/bron/bronnen.md). Citeer `§n` en voeg nieuwe bronnen daar toe. `docs/research/bronnen.md` is alleen de verwijzing.

## Elke beurt

Aan het eind van de prompt, vóór je afrondt:

- **Log** — `make log`. Vul `docs/work/logs/<vandaag>.md` aan met wat later nog telt: gedaan, mislukt + les, volgende stap. Eén kogel per feit, met backlog-item of bestand. Niets blijvends → geen regel. Bestaande kogels niet wissen.
- **Bron** — geeft de gebruiker een bron mee (link, tekst of bestand)? Zet die meteen in [Agent_Engineering/bron/bronnen.md](../Agent_Engineering/bron/bronnen.md) volgens de kop van dat bestand: volgende vrije `§`, **Type** en **URL**, thema, rij in `bronnen-index.md`, totaaloverzicht. Bestaat de bron al, dan geen nieuw nummer. Een PDF leg je in `Agent_Engineering/bron/` met de naam uit die kop, en de § linkt erheen. Niet in deze repo. Noem het nieuwe `§` in het log.
- **Besluit** — keuze die later werk bindt (scope, methode, architectuur, expliciet niet-doen)? `make adr t="besluit als zin"` en vul `docs/decisions/` volgens het sjabloon. `aanvaard` als de gebruiker het koos, anders `voorgesteld`. Link de ADR onder Gedaan. Geen ADR voor een fix, typo of vraag zonder keuze.

## Nooit

- Electron als IDE-richting voor dit traject claimen.
- Inference-serving (DeepInfer) als BP-scope.
- Stage en BP aan elkaar koppelen.
- Oude OV’s over docs/AGENTS-ablatie als hoofdonderzoek herstellen zonder nieuwe beslissing.
- `Agent_Engineering/bron/` naar deze repo kopiëren.
