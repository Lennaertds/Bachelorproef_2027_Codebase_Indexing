# Spec — voorstel

> **Rol:** Plan om het eerste HOGENT-bachelorproefvoorstel inhoudelijk rond te krijgen.  
> **Niet hier:** de onderzoekswaarheid zelf — die staat in [RESEARCH.md](../../research/RESEARCH.md) en [CONTEXT.md](../../context/CONTEXT.md).

- **Item:** [BACKLOG.md](../BACKLOG.md) · Nu
- **Status:** in uitvoering

## Doel

Een indientbaar voorstel: probleem → OV (tokens per geslaagde taak) → methode I0–I3 → afbakening → kernliteratuur. De afbakening staat in [ADR 0002](../../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md).

Eerst het Forms-formulier **[BP 26-27 jaarvak] Onderzoeksidee** (inleveren 12 november 2026): elk veld heeft een antwoord.

## Scope

- **In:** resterende namen (twee repo’s, soort I3, model); antwoorden op alle formuliervelden; voorsteltekst (markdown of LaTeX-sjabloon); §19, §156, §158 en §170 uitlezen
- **Buiten scope:** IDE-fork kiezen, harness bouwen, experimentruns, vendor-vergelijking, OS/IDE als factor

## Raakvlakken

- [RESEARCH.md](../../research/RESEARCH.md), [CONTEXT.md](../../context/CONTEXT.md), [assignment.md](../../context/assignment.md)
- [bronnen.md](../../research/bronnen.md), [wantlist.md](../../research/wantlist.md)
- Later: `docs/deliverables/` voor PDF/LaTeX
- Lab: `IDE_Agentic` — niet blokkeren op voorstel

## Slices

1. Open keuzes RESEARCH: meter en afbakening vast (ADR 0002). Nog: twee repo’s, soort I3, modelnaam
2. Bronnenkern + 2–3 code-search hits uit wantlist (of bewust “later” markeren)
3. Antwoorden op alle velden — werkversie hieronder; plaktekst in `deliverables/` pas na akkoord
4. Voorsteltekst in `deliverables/` of LaTeX-clone volgens HOGENT-sjabloon

## Acceptatie

- [ ] OV noemt één primaire metriek (tokens per geslaagde taak); slaagkans controle; token-onderdelen zijn analyse
- [ ] Scope in/out expliciet (geen Electron, geen DeepInfer, geen docs-ablatie als hoofd)
- [ ] Voorstelbestand bestaat onder `docs/deliverables/` of afgesproken LaTeX-pad
- [ ] Formulier Onderzoeksidee: elk veld hieronder heeft een uitgeschreven antwoord (in `docs/deliverables/`, klaar om te plakken)
  - [ ] 1. Probleembeschrijving
  - [ ] 2. Bronnen die de nood aan dit onderzoek staven (minstens één)
  - [ ] 3. Hoofdonderzoeksvraag
  - [ ] 4. Deelvragen probleemdomein
  - [ ] 5. Deelvragen oplossingsdomein
  - [ ] 6. Minstens twee kwalitatieve bronnen bij het probleemdomein
  - [ ] 7. Minstens twee kwalitatieve bronnen bij het oplossingsdomein
  - [ ] 8. Specialisatie waaronder het idee valt
- [ ] Deze BACKLOG-regel → klaar / weg

## Werkversie formulier (8 nov 2026)

Volgt [ADR 0002](../../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md). Plakklare versie gaat naar `docs/deliverables/` zodra de open namen (repo’s, soort I3, model) ingevuld zijn of bewust als “wordt vastgelegd in de methode” blijven staan.

### 1. Probleembeschrijving

AI-codeeragents die een bestaande codebase moeten onderhouden, besteden een groot deel van hun tokens aan discovery: welk bestand hoort bij de taak, nog vóór de wijziging zelf. In het werkveld staan drie vaste zoeklagen naast elkaar: live grep, een structuurkaart van symbolen, en embedding- of graafzoeken. Li e.a. (TokenEconomizer, 2026) tonen dat die kost reëel is en dat een vaste repo-map of semantische navigatie hem niet consistent verlaagt: op de ene repository daalt de rekening, op de andere stijgt ze. Hun oplossing is een adaptieve controller, geen keuze van zoeklaag. Een gecontroleerde vergelijking van geen zoektool, live grep, een exact/regex-index die de agent zelf aanroept, en één on-demand embedding of graaftool, met tokens per geslaagde taak, ontbreekt.

De casus is zelf uit te voeren, op een vaste harness en één model dat via een eigen API-sleutel wordt aangeroepen. Twee projectvormen: een kleine enkelvoudige repo en een grotere met meerdere packages. Vier zoeklagen op dezelfde taken: alleen lezen en listen, grep via de shell, een eigen exact/regex-index, en één retrieval-alternatief uit de literatuur. Primaire uitkomst is het tokenverbruik per geslaagde taak. Dezelfde runs worden uitgesplitst naar systeemprompt, geschiedenis, zoek-uitvoer, file-reads en de tekst van de wijziging. Slaagkans is de controle en mag niet dalen.

Besturingssysteem, vensterbeheer, de IDE-schil en de context window blijven vast. Een vergelijking over modelvendors hoort niet in dit idee: daarvoor ontbreekt de toegang, en bestaande benches meten een andere scaffold.

### 2. Bronnen die de nood aan dit onderzoek staven

- Li e.a., TokenEconomizer (2026, §158). De tokenkost van coding agents is gemeten. Vaste zoekhulpen (repo-map, semantische navigatie) verlagen die kost niet consistent per repository. De paper lost dat op met een andere ingreep.
- Jimenez e.a., SWE-bench (2024, §156). Repository-level onderhoudstaken waarop een agent de juiste plek in een echte codebase moet vinden.
- Yang e.a., SWE-agent (2024, §19) en Bellam (2026, §159). De eerste varieert de vorm van zoekoutput en meet kost naast slaagkans. De tweede vergelijkt grep, embeddings en een codegraaf, maar op lokalisatie-accuraatheid, niet op tokens per geslaagde taak.
- Groshin, Sverklo (2026, §149) koppelt tokens aan F1, maar op zoekprobes: afgepaste grep wint daar op trefzekerheid. Zhang e.a., FastContext (2026, §150) halen tokens weg met een aparte explorer die zelf ook alleen grep en read gebruikt. Geen van beide vergelijkt een exacte index op een voltooide onderhoudstaak.
- Tamoyan e.a., SHERLOC (§173, abstract): 48% van de interactie en meer dan 320k tokens vóór de eerste patch. Xia e.a., Agentless (§157) doen die lokalisatie buiten de agentlus. LightOn, ColGrep (§162) meten een tokenwinst op zoekvragen, met een apart zoekmodel, en stoppen vóór de patch. Bhola e.a. (§170, abstract) zetten een structurele index aan of uit in één harness: lokalisatie en slaagkans stijgen, de kost per cel niet. Hun grep-vergelijking is een andere harness. Een exact/regex-index als eigen tool, vier lagen in dezelfde lus, en een uitsplitsing van de tokens zitten daar niet in.

### 3. Hoofdonderzoeksvraag

In welke mate verlaagt de keuze van zoeklaag (geen zoektools, grep via de shell, een lokale exact/regex-index, of één retrieval-alternatief) het tokenverbruik per geslaagde onderhoudstaak van een AI-codeeragent, op twee vaste projectvormen en één vast model, zonder dat de slaagkans daalt?

### 4. Deelvragen probleemdomein

1. Hoe verdelen de tokens zich bij een onderhoudstaak zonder index over systeemprompt, geschiedenis, zoek-uitvoer, file-reads en de tekst van de wijziging?
2. Waar loopt het zoeken op: het aantal geopende bestanden, het aantal toolcalls, of de omvang van wat elke call teruggeeft?

### 5. Deelvragen oplossingsdomein

1. Hoe verschilt het tokenverbruik per geslaagde taak tussen de vier zoeklagen?
2. Blijft de slaagkans bij de eigen index minstens op het niveau van de andere lagen?
3. Welk token-onderdeel verkleint welke laag, en is die volgorde dezelfde op beide projectvormen?

### 6. Twee bronnen bij het probleemdomein

| Bron | Wat ze dekt | Status |
|------|-------------|--------|
| Li e.a., TokenEconomizer (2026, §158) | De kost is reëel; een vaste zoekhulp lost hem niet consistent op | Abstract en inleiding gelezen |
| Jimenez e.a., SWE-bench (§156) | Repository-level taken als probleemsetting | Benoemd; paper nog uitlezen |
| Tamoyan e.a., SHERLOC (§173) | Lokalisatie als kost vóór de edit | Abstract |

### 7. Twee bronnen bij het oplossingsdomein

| Bron | Wat ze dekt | Status |
|------|-------------|--------|
| Yang e.a., SWE-agent (§19) | Zoekinterface tegen shell-only; kost naast slaagkans. Geen exacte index als tool | Benoemd; nog volledig uitlezen |
| Bellam (2026, §159) | Grep tegen embeddings tegen een codegraaf, op lokalisatie. Kandidaat voor de vierde laag | Abstract gelezen |
| LightOn, ColGrep (§162) | Tokenwinst van een aparte zoekagent op zoekvragen, niet op een patch | Blog gelezen |

### 8. Specialisatie

AI & Data Engineering.

Het keuzelabel op het formulier staat niet in deze repo. Bij het invullen het label nemen dat agents, retrieval en evaluatie dekt, en dat label hier nazetten.

### Bewust nog open

- Welke twee repo’s. GymFreak mag er één zijn, niet de enige vorm.
- I3: on-demand embedding of graaftool. Een repo-map in de prompt is al gemeten (§158) en niet consistent goedkoper.
- Welk model, zodra er een eigen API-sleutel is. Tot dan heet het in de vraag “één vast model”.
- “Relevant bestand” = overlap met orakelpaden. Alleen voor de toelichtende meter, vóór de runs.
