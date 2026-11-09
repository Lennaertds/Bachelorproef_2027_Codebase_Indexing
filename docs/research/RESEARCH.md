# Onderzoek

> **Rol:** Onderzoeksvragen, methode, metriekenhiërarchie, en hoe bronnen tellen.  
> **Niet hier:** open werk ([BACKLOG](../work/BACKLOG.md)), schoolopdracht ([assignment](../context/assignment.md)), de bronbibliotheek ([bronnen.md](bronnen.md) verwijst naar Agent_Engineering `bron/bronnen.md`).  
> Recentere beslissingen hier > oudere chats/docs in sibling-repos.

## Onderzoeksvragen

Vastgezet in [ADR 0002](../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md) en aangescherpt in [ADR 0007](../decisions/0007-mislukte-runs-blijven-in-de-teller-en-een-verschil-telt-binnen-een-slaagkansband.md).

**Hoofd:**

> In welke mate verschilt het tokenverbruik per geslaagde onderhoudstaak tussen vier zoeklagen (geen zoektools, grep via de shell, een lokale exact/regex-index, on-demand embedding search), op twee vaste projectvormen en één vast model? Een verschil telt als de eigen index of de embeddinglaag goedkoper is dan live grep, terwijl de slaagkans in dezelfde band blijft als live grep. De laag zonder zoektool is de vloer en valt buiten die band.

**Deelvragen — probleemdomein:**

1. Hoe verdelen de tokens zich bij een onderhoudstaak zonder index over systeemprompt, geschiedenis, zoek-uitvoer, file-reads en de tekst van de wijziging?
2. Waar loopt het zoeken op: het aantal geopende bestanden, het aantal toolcalls, of de omvang van wat elke call teruggeeft?

**Deelvragen — oplossingsdomein:**

1. Hoe verschilt het tokenverbruik per geslaagde taak tussen de vier zoeklagen?
2. Blijft de slaagkans van de eigen index en van embedding search in dezelfde band als live grep? De laag zonder zoektool is de vloer en valt buiten die band.
3. Welk token-onderdeel verschilt per laag, en is die volgorde dezelfde op beide projectvormen? Dat blijft een beschrijving.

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
| Taken | Twee publieke repo’s die we niet zelf schreven, vaste commit, bestaande testsuite. ±6 taken per vorm, gemengd enkel bestand en meerdere bestanden (geen extra arm). Gouden patch en falende test vast vóór de eerste agentrun |
| Testbed | Twee projectvormen: klein enkelvoudig, en groter met meerdere packages. 144 runs zijn een casus, geen steekproef van alle software |
| Harness | Vast en dun, één scaffold (§81, §82). Host in `IDE_Agentic`. Werkomgeving en contextvenster blijven vast. Elke laag levert pad, regel en fragment, met dezelfde lengtecap |
| Model | Eén redeneermodel, eigen API-sleutel, usage per call. Het embeddingmodel is bevroren infrastructuur en weegt elke run hetzelfde. Geen vendor-rooster |
| Runs | ≥3 per taak×conditie×projectvorm, gemengde volgorde. Ordegrootte 2×6×4×3 = 144. Per taak: mediaan, spreiding, en hoe vaak het maximum aantal toolcalls geraakt wordt. Dat maximum ligt vast. Geen significantietoets over alle software |
| Pilot | Eerst één repo, twee taken, vier lagen: tokenlog, of de index als tool antwoordt, en de kost van één run |

### Condities

| Code | Conditie |
|------|----------|
| **I0** | Geen zoektools (read/list) |
| **I1** | Standaard `rg`/grep via shell |
| **I2** | Eigen indexed exact/regex-first tools (**artefact**) |
| **I3** | On-demand embedding search, door de agent aangeroepen ([ADR 0006](../decisions/0006-de-vierde-zoeklaag-is-on-demand-embedding-search.md)). Zelfde uitvoervorm als de andere lagen. Een codegraaf wordt niet gedraaid. Geen repo-map in de prompt (§158) en geen LSP-tegen-grep als hoofdvraag (§154) |

### Metrieken — hiërarchie

Eén hoofdeffect. De uitsplitsing is analyse op dezelfde runs, geen tweede claim.

| Rol | Metriek | Rol in claim |
|-----|---------|--------------|
| **Primair** | Tokens van het redeneermodel in de lus, som over alle runs, gedeeld door het aantal runs dat de tests haalt. Mislukte runs blijven in de teller. Bij nul geslaagde runs: tokentotaal en nul geslaagd, geen kostengetal. Indexbouw (exact of embedding), één keer per repo vóór de runs, telt in geen arm mee. Embedding-calls log je apart ([ADR 0007](../decisions/0007-mislukte-runs-blijven-in-de-teller-en-een-verschil-telt-binnen-een-slaagkansband.md)) | Hoofdeffect |
| **Analyse** | Aandeel per onderdeel: systeemprompt, geschiedenis, zoek-uitvoer, file-reads, tekst van de wijziging. Alleen als de harness elk stuk vóór de call logt. Anders blijven deelvragen 1 en 3 van de verdeling beperkt tot wat scheidbaar is | Verklaart waar de laag snijdt |
| **Controle** | Slaagkans van de eigen index en van embedding search in dezelfde band als live grep. De band krijgt een getal na de pilot. I0 is de vloer en valt buiten die band | Een lagere rekening telt alleen binnen die band |
| **Toelichting** | Overlap met orakelpaden, na de run, op paden die in de taak vastlagen. Stuurt de agent niet | Mechanisme, geen hoofdmeter |

**Open:** “relevant bestand” = overlap met orakelpaden, na de run, op paden die in de taak vastlagen. Stuurt de agent niet.

## Hoe we bronnen beoordelen

| Niveau | Wat telt | Gebruik |
|--------|----------|---------|
| A | Peer-reviewed paper, systematische bench (SWE-bench-achtig) | Mag methode/claim steunen |
| B | Gereputeerde engineering-studie / herhaalbare eval | Mag steunen met vermelding |
| C | Vendor-docs, blogs, forum | Context/hypothese; niet alleen bewijs |

## Gekozen bronnen

De § hieronder zijn die in Agent_Engineering `bron/bronnen.md` na de hernummering van 9 nov. §143–§148 zijn andere onderwerpen. §20 (AGENTS.md-ablatie) hoort niet bij deze onderzoeksvraag.

| § | Wat ze voor deze proef doet |
|---|------------------------------|
| §156 | Takenprotocol: issue + repo → patch die tests haalt. Geen zoeklaag. |
| §19 | Zoekinterface tegen een kale shell; kost naast slaagkans. Geen exacte index als tool. |
| §158 | Tokenkost is gemeten. Vaste repo-map (§16), outputcompressie en semantische navigatie slaan per repository om. De paper zelf is een controller. |
| §173 | Abstract: ongeveer de helft van het budget zit in lokalisatie vóór de edit. |
| §175 | Dezelfde taak kan meer dan 10× in tokens schelen. Steunt ≥3 runs. |
| §81, §82 | De harness kan de uitslag en de rekening dragen (tot 40× tokens per opgeloste taak op Terminal-Bench Pro). Daarom één vaste harness. |
| §69 | Lokaal exact/regex-indexeren als productpad. Niveau C: analogie voor I2, en lokaal in plaats van upload. |
| §70 | Semantisch zoeken: +12,5% accuracy offline, geen tokenprotocol. Niveau C, historisch naast §69. |
| §159 | Grep, embeddings en een graaf, op lokalisatie-accuraatheid. |
| §149 | Tokens én F1 op zoekprobes. Afgepaste grep wint op F1. Een probe is geen onderhoudstaak. |
| §154 | Tokens-to-success. LSP tegen grep; die vergelijking niet als hoofdvraag. |
| §150 | Aparte explorer die zelf grep, glob en read gebruikt. |
| §151 | Getrainde retriever vóór een bevroren agent. |
| §157 | Lokalisatie als fase buiten de agentlus. |
| §160 | Op SWE-bench Verified volstond grep voor de slaagkans. Geen tokenprotocol. Niveau B/C. |
| §162 | Ongeveer een derde minder API-tokens dan grep, op zoekvragen, met een apart zoekmodel. Geen patch. |
| §16 | Repo-map in de prompt. Al een arm in §158. Geen I3. |

Abstracts gelezen, met cijfers in [kernbronnen.md](kernbronnen.md): §156, §158, §159, §167, §168, §170, §173, §175, §81, §82. §170 meet al een structurele index aan of uit op resolve en kost; de vier lagen en de tokenuitsplitsing zitten daar niet in. §163 (*Is Grep All You Need?*) staat hier alleen als weekoverzicht; de PDF ontbreekt.

Context, geen alleenstaand bewijs: §152, §153, §155, §161, §164, §165. §164 geeft een volgorde (ripgrep, dan structuur, embeddings laatst) als hypothese voor de lagen.

Buiten de OV: §20, §71, §143–§148, §166, §169, §171, §172, §174 en §176–§192. §71 is de oude server-side embedding-pijplijn; §69 dekt het lokale pad.

## Kaart van `research/`

- [bronnen.md](bronnen.md) — Verwijzing; de teksten zijn `§n` in Agent_Engineering `bron/bronnen.md`
- [kernbronnen.md](kernbronnen.md) — Abstracts: waarop steunen, wat niet uitwerken
- [wantlist.md](wantlist.md) — Nog te verwerven / te lezen
- `experiments/` — Later: één verslag per experimentrun (`YYYY-MM-DD-<slug>.md`)

## Overwegingen (9 nov 2026)

De uitleg van de zoeklaag-reeks staat in Agent_Engineering `bron/bronnen.md` §149–§155; de papers zelf staan op §156–§162. Hier telt alleen wat ze voor deze proef doen.

Een kaart (§153, §161) mag een claim aanwijzen en hem niet dragen. De percentages daarin komen uit benches die iets anders meten: slaagkans, retrieval-rank, of tokens van een zoekprobe. Citeren doen we vanuit de § van de meting zelf.

Een tokencijfer telt alleen naast een juistheid. Xu (§154) noemt dat tokens-to-success: eerder falen is geen besparing. De forumdraad (§152) liet 75–82% “winst” zien zonder recall, en de auteur trok dat zelf in als resultaat. Sverklo (§149) zet beide in één tabel en dan wint afgepaste grep op F1, en op tokens per juist antwoord ligt grep (165) naast de graaf (203).

De auteur van de tool telt minder zwaar dan een paper die de tool niet verkoopt. Sverklo en de Jevgrep-posts (§155) zijn daarom context. De 30% van Jevgrep blijft liggen tot de tabel gelezen is: de titel zegt dat één taak 92% van die winst draagt.

Een ingreep die het zoeken oplost zonder de zoeklaag te vergelijken, is geen antwoord op de hoofdvraag. Dat zijn de controller (§158), de aparte explorer die zelf grep gebruikt (§150), de getrainde retriever vóór een bevroren agent (§151) en de LSP-tegen-grep-studie (§154).

## Nieuwe info

Wat de eerdere ronde toevoegt aan §19, §156, §158 en §159:

- Juistheid kan gelijk zijn terwijl de rekening uit elkaar loopt. De blog §153 geeft een 150-cel vergelijking door waarin grep, tree-sitter en LSP bijna gelijk scoren op grounding (0,97) en completeness (0,99), en grep op de zwaarste trede ongeveer 2,8× zoveel context verbruikt als tree-sitter.
- Op lokalisatie met een symboolnaam maakt een language server de rekening duurder (+6% en +118% op twee modellen) en laat een vrije agent hem links liggen. Op “vind elke aanroep” pakt die agent hem ongeveer de helft van de keren, koopt precisie, en bespaart nog steeds geen tokens (§154).
- Semantische referenties missen commentaar en strings. Een rename die door tests wordt gescoord, lost grep foutloos op waar een locatie-only LSP driekwart faalt (§154). Een exacte index moet die tekstuele treffers dus niet wegdefiniëren.
- Een graaf die volgens zichzelf compleet is, mist dynamische aanroepen. Het orakel mag geen tweede wandeling over diezelfde graaf zijn. Die gevallen horen in een aparte emmer (§152).
- Op zoekprobes is een afgepaste grep een sterke arm, niet een zwakke baseline (§149). De vierde laag moet dat kunnen verliezen.
- Een vaste laag wint niet op elke repo. §158 zag per repository besparing én meerprijs. Deelvraag 3 (zelfde volgorde op beide projectvormen?) is daarmee een verwacht antwoord, geen bijzaak.

## Conclusie

Het probleem is echt: een coding agent betaalt tokens om de plek te vinden vóór de patch. Het is niet onopgelost in het algemeen. Controller, explorer, retriever en — op sommige taken — grep zelf hebben daar al een antwoord op, elk met een andere ingreep.

Onopgelost blijft de vergelijking die [ADR 0002](../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md) vastzette: één agentlus, geen zoektool tegen live grep tegen een exact/regex-index die de agent zelf aanroept tegen on-demand embedding search, met tokens per geslaagde onderhoudstaak, op twee projectvormen en één model. Zoekprobes alleen zouden §149 overdoen. LSP tegen grep zou §154 overdoen. Een repo-map in de prompt zou §158 overdoen. Lokalisatie buiten de lus zou §157 overdoen, slaagkans zonder tokenprotocol §160, en tokens op zoekvragen §162.

§170 heeft een deel daarvan al gemeten: één harness, één model, een structurele index (semantisch + lexicaal + call-graph) aan of uit, met hogere lokalisatie en slaagkans en geen hogere kost per cel. De grep-arm is daar een andere harness, en de index is geen exact/regex-tool. De vier lagen in dezelfde lus en de uitsplitsing van de tokens blijven open. Cijfers en grenzen: [kernbronnen.md](kernbronnen.md). §81 en §82 houden de harness buiten de factoren.

De hoofdvraag meet een verschil tegenover live grep, geen verplichte daling. De controle is een slaagkansband tegenover die grep, niet een syntaxcheck van de index. I0 is de vloer en valt buiten de band. Dynamische aanroepen scoren apart. I3 is een bevroren embedding-bibliotheek die de agent aanroept, geen tweede redeneermodel en geen language server. Combinaties van zoeklagen horen niet in deze proef ([ADR 0008](../decisions/0008-combinaties-komen-pas-na-de-vier-aparte-zoeklagen.md)).

## Open keuzes (namen, geen nieuwe as)

- [x] Primaire meter: alle tokens gedeeld door het aantal geslaagde runs; slaagkansband na de pilot ([ADR 0007](../decisions/0007-mislukte-runs-blijven-in-de-teller-en-een-verschil-telt-binnen-een-slaagkansband.md))
- [x] Afbakening: vier aparte zoeklagen, twee projectvormen, één redeneermodel. Combinaties horen niet in deze proef ([ADR 0008](../decisions/0008-combinaties-komen-pas-na-de-vier-aparte-zoeklagen.md))
- [ ] Welke twee publieke repo’s, vóór de eerste meetrun en vóór 11 december
- [x] I3: on-demand embedding search ([ADR 0006](../decisions/0006-de-vierde-zoeklaag-is-on-demand-embedding-search.md)). Bibliotheek nog open. Een codegraaf wordt niet gedraaid
- [ ] Welk redeneermodel en welke plafondprijs, zodra er een eigen API-sleutel is
- [ ] Tests, timeout en maximum aantal toolcalls
- [ ] Harness-kandidaat (implementatie; geen tweede OV)
