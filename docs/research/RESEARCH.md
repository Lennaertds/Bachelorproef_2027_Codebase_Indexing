# Onderzoek

> **Rol:** Onderzoeksvragen, methode, metriekenhiërarchie, en hoe bronnen tellen.  
> **Niet hier:** open werk ([BACKLOG](../work/BACKLOG.md)), schoolopdracht ([assignment](../context/assignment.md)), ruwe bronnenlijst ([bronnen.md](bronnen.md)).  
> Recentere beslissingen hier > oudere chats/docs in sibling-repos.

## Onderzoeksvragen

Vastgezet in [ADR 0002](../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md) (2026-11-08, voorlopig voor het onderzoeksidee).

**Hoofd:**

> In welke mate verlaagt de keuze van zoeklaag (geen zoektools, grep via de shell, een lokale exact/regex-index, of één retrieval-alternatief) het tokenverbruik per geslaagde onderhoudstaak van een AI-codeeragent, op twee vaste projectvormen en één vast model, zonder dat de slaagkans daalt?

**Deelvragen — probleemdomein:**

1. Hoe verdelen de tokens zich bij een onderhoudstaak zonder index over systeemprompt, geschiedenis, zoek-uitvoer, file-reads en de tekst van de wijziging?
2. Waar loopt het zoeken op: het aantal geopende bestanden, het aantal toolcalls, of de omvang van wat elke call teruggeeft?

**Deelvragen — oplossingsdomein:**

1. Hoe verschilt het tokenverbruik per geslaagde taak tussen de vier zoeklagen?
2. Blijft de slaagkans bij de eigen index minstens op het niveau van de andere lagen?
3. Welk token-onderdeel verkleint welke laag, en is die volgorde dezelfde op beide projectvormen?

**Titelrichtingen:**

1. *Tokenkost van codebase-discovery: vier zoeklagen voor een AI-codeeragent*
2. *Exact-first indexeren tegen grep en retrieval: tokens per geslaagde onderhoudstaak*
3. *Waar een coding agent zijn tokens laat: zoeklaag, projectvorm, één model*

## Positionering (domeinlaag)

```
IDE-shell (FS-events, buffers)     ← host; non-Electron
Project-Understanding / indexing   ← THESIS-KERN
Harness (loop, tools, …)           ← hergebruik (Pi-/DSH-achtig)
LLM-adapters + exec                ← BYOK; geen DeepInfer
Structure (rules, checks)          ← meenemen; geen BP-diepte
```

## Methode (schets)

Protocolvorm naar Agent_Engineering `meten/` (taken vóór variants vastleggen, ≥3 runs, blinde review waar nodig):

| Onderdeel | Keuze |
|-----------|--------|
| Taken | ±6 onderhoudstaken per projectvorm; orakel + acceptatietest; taken vast vóór de condities |
| Testbed | Twee projectvormen: klein enkelvoudig, en groter met meerdere packages. GymFreak is geen alleenspraak voor “representatief” |
| Harness | Vast. Host in `IDE_Agentic`. OS, vensterbeheer en IDE-schil zijn geen factor |
| Model | Eén model, eigen API-sleutel, usage per call. Geen Cursor-agent als meetopstelling. Geen vendor-rooster |
| Runs | ≥3 per taak×conditie×projectvorm, gemengde volgorde. Ordegrootte 2×6×4×3 = 144 |

### Condities

| Code | Conditie |
|------|----------|
| **I0** | Geen zoektools (read/list) |
| **I1** | Standaard `rg`/grep via shell |
| **I2** | Eigen indexed exact/regex-first tools (**artefact**) |
| **I3** | Eén literatuur-alternatief: embedding-retrieval **of** repo-map. Welke van de twee, na het lezen van Agentless en SWE-agent |

### Metrieken — hiërarchie

Eén hoofdeffect. De uitsplitsing is analyse op dezelfde runs, geen tweede claim.

| Rol | Metriek | Rol in claim |
|-----|---------|--------------|
| **Primair** | Tokens per geslaagde taak | Hoofdeffect |
| **Analyse** | Aandeel per onderdeel: systeemprompt, geschiedenis, zoek-uitvoer, file-reads, tekst van de wijziging | Verklaart waar de laag snijdt |
| **Controle** | Slaagkans (acceptatietest + check) | Mag niet dalen |
| **Toelichting** | Stappen tot eerste relevante bestand | Mechanisme, geen hoofdmeter |

**Open:** “relevant bestand” = overlap met orakelpaden, alleen voor de toelichtende meter.

## Hoe we bronnen beoordelen

| Niveau | Wat telt | Gebruik |
|--------|----------|---------|
| A | Peer-reviewed paper, systematische bench (SWE-bench-achtig) | Mag methode/claim steunen |
| B | Gereputeerde engineering-studie / herhaalbare eval | Mag steunen met vermelding |
| C | Vendor-docs, blogs, forum | Context/hypothese; niet alleen bewijs |

## Kaart van `research/`

- [bronnen.md](bronnen.md) — Werkindex gecureerde bronnen (lokaal B1…)
- [wantlist.md](wantlist.md) — Nog te verwerven / te lezen
- `experiments/` — Later: één verslag per experimentrun (`YYYY-MM-DD-<slug>.md`)

## Open keuzes (namen, geen nieuwe as)

- [x] Primaire meter: tokens per geslaagde taak; slaagkans controle ([ADR 0002](../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md))
- [x] Afbakening: vier zoeklagen, twee projectvormen, één model; geen OS/IDE/vendor/context-window als factor
- [ ] Welke twee repo’s
- [ ] I3: embedding-retrieval of repo-map
- [ ] Welk model, zodra er een eigen API-sleutel is
- [ ] Harness-kandidaat (implementatie; geen tweede OV)
