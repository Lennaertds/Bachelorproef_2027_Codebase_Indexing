# Antwoorden op mijn acht punten — voor de promotor

Uitwerking van wat na de eerste pitchversie opkwam. Waar iets nog niet vastligt, staat het als **open**, en dat zeg je ook zo tegen de promotor. De onderbouwing gebruikt `§n` ([bronnen.md](../research/bronnen.md) verwijst naar Agent_Engineering `bron/bronnen.md`); die nummers zijn dezelfde als in de pitch. Bestanden uit het Cardine-pack staan met hun naam, zonder link: het pack is een lokale kopie en gaat weg.

## 1. Is dit al gedaan?

Voor een deel. De pitch erkent dat al; de precieze vergelijking bestaat nog niet. Drie niveaus:

**Al gedaan, en niet overdoen:**

- Een vaste zoekhulp aan- of uitzetten in één agentopstelling, met kost en slaagkans: §170 (Bhola et al., 2026). Resolve 41,9% → 50,4%, geen hogere kost per taak. Hun grep-arm is een andere opstelling.
- Een controller die tijdens de run ingrijpt: §158 (Li et al., 2026).
- Een aparte zoekagent: §150 (FastContext), §151 (CodeGrep), §162 (ColGrep).
- Een codegraaf of graafagent: §168 (LocAgent), §174 (Jiang), §159 (Bellam). Die meten lokalisatie, niet tokens per geslaagde taak.

**Deels gedaan, maar op een andere taak:**

- §165 (GrepAI): −27,5% kost op 5 *exploratievragen* in één repo, gemeten door de maker van de tool, zonder correctheidsprotocol.
- §149 (Sverklo): zoekprobes. Afgepaste grep wint op F1 (0,67 tegen 0,58) en op tokens per juist antwoord (165 tegen 203).
- §162 (ColGrep): −34% tokens op zoekvragen tegenover grep, met een eigen 2B zoekmodel.
- §167 (*Better Call Grep*): lexicale retrieval voor code-completion, zonder agent.
- §19 (SWE-agent): verandert de vorm van de zoekuitvoer, niet de zoeklaag.

**Wat niet zo gemeten is** — en dat is de hele claim:

> Vier aparte zoeklagen (I0–I3) in **één vaste agentlus**, met **tokens per geslaagde onderhoudstaak** waar falen meetelt en tests het einde bepalen, met een **uitsplitsing van de tokens** en op **twee projectvormen**.

§163 noemt de paper *Is Grep All You Need?* (arXiv:2605.15184): grep tegen embeddings in coding agents, met de harness als grote bron van variantie, net als §81, §160 en §164. Wat ik daarvan heb, is de samenvatting. Zodra de PDF er is, lees ik hem; doet die paper dezelfde vergelijking, dan pas ik de claim aan.

**Zeg het zo:** “De dichtste is §170, en daarom bouw ik geen index-aan-of-uit-studie. Wat daar ontbreekt, zijn de vier aparte lagen met een uitsplitsing van de tokens.” Nooit “nog nooit gedaan”.

## 2. Hoe kies je de harness?

De harness is het enige stuk dat je **niet** mag laten meevariëren: de zoeklaag is de enige factor. §81 en §82 laten tot 40× tokensverschil per opgeloste taak zien tussen harnesses, terwijl de slaagkans bijna gelijk blijft. Sleutelwoorden: **vast, dun, geïnstrumenteerd, en zonder UI te starten**.

| Stap | Besluit |
|------|---------|
| 1. Lus | **DeepSeek Harness (DSH)**, upstream, via een eigen profiel, zonder fork. Je hebt het al op de Arch-lab staan, met sandbox en plugins. Vast: de harness die je al hebt; je bouwt er geen. |
| 2. Startmodus | Headless, zonder Zed. Elk run in een eigen git-werkmap op de vaste commit. **Open:** lukt dat met het `acp`-profiel, of is een apart headless profiel nodig? Dat test je vóór de pilot. |
| 3. Tools | Eén gelijke set per laag: `read`, `glob` en de zoektool van die laag. Zelfde uitvoervorm (pad, regel, fragment) en dezelfde lengtecap. Geen schrijftools in de lus. |
| 4. Instrumentatie | De **tokenlogger**: elke API-call met input- en outputtokens naar JSONL (Cardine `tokenlogger.md`). **Dat is nu een spec.** In `T01-token-logger.md` zijn sporen A, B en C nog open, en bwrap blokkeert `~/.dsh/`. Dit is het punt waarop je punt 3 hangt. |
| 5. Isolatie | De agent draait in de sandbox en ziet niets buiten zijn werkmap; de cage test (`test_prompt.md`) bewijst dat. De zoektool van de laag is de enige tool die verschilt. De orakeltests staan buiten de cage. |

**Twee vallen, beide noem je zelf in het gesprek:**

- **Prompt-caching.** Elke provider doet prefix-caching. Daardoor hangt een run af van of er een cache-hit was: koud en warm kosten anders. Vóór de eerste run beslis je één ding: caching aan of uit, en dat geldt voor alle lagen even hard. Staat het in het voorstel, dan kan niemand dat later een oneerlijke vergelijking noemen.
- **Wat je niet doet:** Pi, een eigen lus of een Zed-lus. Pi komt pas terug als DSH headless niet lukt.

**In de pitch:** “De harness is de DeepSeek Harness die ik al draai, headless, met in elke laag dezelfde tools en een tokenlogger per call. Alleen de zoektool verschilt.”

## 3. Moet ik de kost per onderdeel per run meten?

Ja, en dat is het lastigste bouwwerk van de proef. Er zijn drie niveaus:

| Niveau | Wat | Status |
|--------|-----|--------|
| **Verplicht** | Input- en outputtokens per call, uit de API-response, gesommeerd per run. Dat is de primaire meter: som over alle runs ÷ het aantal dat de tests haalt. | Tokenlogger-spec; er is een begin, maar de hook werkt nog niet (punt 2, stap 4) |
| **Te bouwen (analyse)** | Elk bericht dat de lus samenstelt, ook apart loggen: systeemprompt, geschiedenis, zoekuitvoer per toolcall, file-reads, tekst van de wijziging. | Nog niet gebouwd; je eigen lus maakt het mogelijk |
| **Niet nodig** | Een aparte hertelling per onderdeel. | Zie hieronder: je telt tekst per categorie met dezelfde tokenizer als het model |

**Waarom het kan:** de lus stuurt bij elke call de hele geschiedenis opnieuw mee (harness tax, §30). Elke inputtoken hoort dus bij precies één bericht, en dat bericht komt uit één categorie. Tel de tokens per categorie per call en sommeer per run. Dat is een **eisenlijst voor de logging in de pilot**, geen extra arm.

**Het risico:** de categorieën moeten samen de API-input herbouwd hebben. Als de som van de categorieën niet klopt met de `prompt_tokens` van de call, dan ontbreekt er een bericht in de logging en is dat een loggingfout, geen modelresultaat. Dat leg je zo vast. Mislukt het, dan blijven deelvragen 1 en 3 beperkt tot wat scheidbaar is; de hoofdvraag (het totaal) blijft staan.

## 4. Twee repo’s nog niet gekozen

Geen probleem voor dit gesprek; het staat als **open** in het voorstel. Het hoort vast te liggen vóór de eerste meetrun en in het voorstel van 11/12.

**Criteria om al te noemen:**

- Publiek, op een vaste commit, met een testsuite die lokaal in de cage draait.
- Genoeg issues met een sluitende patch; gouden patch en falende test liggen vast vóór de eerste agentrun.
- De patch moet klein genoeg zijn en de repo niet zo groot dat herindexeren een dag kost.
- Eén kleine repo met een enkelvoudige structuur, één grotere met meerdere packages.
- Taken gemengd: enkel bestand en meerdere bestanden.
- **Geen taken die zelf over zoeken gaan** (geen “verbeter grep-kleur”).
- Vermijd repo’s uit SWE-bench of andere bekende benches: de oplossing kan dan al in de training zitten.

**Wanneer:** de namen en commits in het voorstel van 11/12, of expliciet “na de pilot”. In het tweede geval draait de pilot op een wegwerprepo.

## 5. Is *geen zoektool* (I0) nuttig, en wat zijn de lagen en de combinaties?

**I0 houd je, maar niet als kandidaat-winnaar.** Het is de **nulmeting**: hoeveel wint het überhaupt om een agent *iets* van zoeken te geven. Het test ook de oude aanname “een agent vindt het zelf wel”. De promotor zal naar de nulmeting vragen; een antwoord dat de vloer heeft, is sterker dan een dat hem heeft weggelaten. En §159 en §160 laten al zien dat grep voor kleine taken voldoende kan zijn, dus de vloer is geen dode arm.

**De lagen die iets kunnen opleveren:**

| Laag | Wat het is | Waarom dit een kandidaat is |
|------|------------|-----------------------------|
| **I1** | `rg`/grep via de shell | Sterke baseline (§149, §160, §163) |
| **I2a** | Exact/regex-index als tool (Zoekt-achtig) | Het artefact; Cursor-analogie (§69). De hypothese uit Cardine, geen bewijs |
| **I2b** | Structuur: definities en referenties (SCIP) | Op “vind elke aanroep” geeft het precisie (§154), maar het kan duurder zijn |
| **I3** | Embeddings, door de agent aangeroepen | Semantisch is een expliciete laag, geen default (§163, §164) |

Cardines `indexing.md` kent vier lagen (ontdekking, lexicaal, structuur, kaart) en noemt semantisch “later”. Dat is de hypothese exact-first; in deze proef is het een meting, geen aanname.

**Wat je nu uit de vier lagen haalt en wat erna komt:**

| Optie | Waarde | Past in het rooster van 144 runs? |
|-------|--------|-----------------------------------|
| **I2 splitsen in exact (I2a) en structuur (I2b)** | De twee sterkste exacte kandidaten naast grep; §154 stelt ze naast elkaar | Ja, als je het rooster herrekent: 2×6×5×3 = 180 runs. Dat is meer tijd en geld, maar de helderste vraag |
| Repo-map in de prompt | §158 laat zien dat een vaste kaart per repo dan eens wint en dan eens verliest | **Nee.** Al als arm gedaan; als laag zou het het rooster vervuilen |
| Lexicaal + semantisch (hybride) | De standaard in retrieval (§52), maar onduidelijk of het een *agent* helpt | **Nee:** combinaties na de aparte lagen ([ADR 0008](../decisions/0008-combinaties-komen-pas-na-de-vier-aparte-zoeklagen.md)) |
| Exact + structuur (één index) | §170 doet dat al | **Nee:** dat is de dichtste eerdere meting |

**Mijn advies:** de promotor beslist hier: vier lagen (I0–I3, zoals nu in ADR 0002) of vijf (I0, I1, I2a, I2b, I3). Combinaties blijven een vervolg. Alleen met aparte lagen kun je zeggen *waardoor* een verschil komt; met combinaties weet je dat niet meer.

## 6. DeepSeek als model

Goed idee. Je hebt al een sleutel, de prijs is laag, en in je lab is `deepseek-flash` de default (Cardine ADR 0008). Vul nog af:

- **Welk model-id precies:** `deepseek-flash`, of het nieuwere id dat de radar aanreikt. Eén bevroren id voor de hele proef; geen “latest”.
- **Plafondprijs blijft een noodrem,** geen onderzoeksvraag. Zeg niet dat hij wegvalt; zeg dat hij met DeepSeek ruim genoeg is en dat je de post na de pilot rekent. **Noem in de pitch geen bedrag dat je niet hebt nagerekend.**
- **Eén model, geen vendor-rooster.** Dat staat al in ADR 0002, en een tweede model is een vervolg.

**In de pitch:** “Eén model, DeepSeek, via een eigen sleutel. De prijs houdt het rooster haalbaar; het model is geen onderzochte factor.”

## 7. Embedding-bibliotheek: meer dan één?

Eén **bevroren** embedding-bibliotheek is genoeg voor de hoofdvraag. Meer dan één is een *tweede factor*, en die hoort niet in hetzelfde rooster. Dat zeg ik zo, niet als “nee”.

**Waarom één in de hoofdproef:** met drie bibliotheken wordt “I3” drie cellen, en dan meet je ook *welke embedder* in plaats van *welke zoeklaag*. De chunkgrootte, het model en top-k bepalen bovendien meer van een embedding-zoekopdracht dan *dat* het embeddings zijn. Zulke keuzes liggen vast vóór de runs.

**Als je het uitbreidt, doe het zo:**

1. **Hoofdproef:** één bibliotheek, één configuratie, bevroren.
2. **Robuustheidscheck na de hoofdproef:** een tweede embeddingmodel op een deel (één repo, twee taken). Dat rapporteer je apart, **niet** als extra arm in de hoofdtabel.
3. **Keuzecriterium vooraf opschrijven:** één lokaal model (past bij het privacy-argument van §69) en eventueel één groter, met hetzelfde chunk- en top-k-beleid.

**In de pitch:** “Ik kies één embedding-bibliotheek voor de hoofdvraag; of een tweede als robuustheidscheck kan, hangt van de pilot af.”

## 8. Cardine als steun

Ja, maar met een grens. Cardine is je eigen repo (standard, kennisbibliotheek `bron/`, lab). Gebruik hem zo, en houd de bronnen **in Agent_Engineering**, niet in deze repo:

| Wat je nodig hebt | Waar het staat | Hoe je het gebruikt |
|-------------------|----------------|---------------------|
| Literatuur en mechanisme achter de lagen | Agent_Engineering `bron/bronnen.md` + `bronnen-index.md` | De `§n` in de pitch en in de literatuurlijst |
| De indexlagen en exact-first | Cardine `indexing.md`, `bron/fundament/efficientie/drie-hefbomen.md` | Kader voor I1–I3; een hypothese, geen bewijs |
| Lus, sandbox, toestemmingen | Cardine `harness.md`, `test_prompt.md` (cage test) | De harness-keuze en de isolatie |
| Meten | Cardine `INDEX_measurement.md`, `1-taken.md`, `2-condities.md`, `3-protocol.md` | Taken, condities, protocol |
| Tokenlog per call | Cardine `tokenlogger.md` (spec), `bron/onderwerpen/T01-token-logger.md` | Punt 3. **Meld wat er nog niet werkt** |
| Embeddings- en RAG-leerstof | Cardine `bron/fundament/retrieval/*` | Stubs: niet citeren alsof ze af zijn |
| Eigen kijkpunten | Cardine `ideas-and-questions.md` | Jouw positie, geen onderzoeksresultaat |

**Wat je zelf moet leveren** (Cardine `cardine.md` §12 noemt dat al): de zoeklaag als **conditie** (de condities C0–C6 dekken alleen docs en structuur), een zoekmaat los van de agent, en een synthesetabel over §149–§177. Dat is je eigen bijdrage. Zeg het zo: “Cardine levert de bibliotheek en het lab; de vergelijking is de proef.”

**Wat je niet doet:** Cardine citeren als bewijs dat exact-first werkt (dat is een hypothese in `indexing.md`), of getallen overnemen uit `ideas-and-questions.md` zonder de `§`.

**Praktisch:** het Cardine-pack hoort niet in de BP-repo. Werk er lokaal in Cardine, en schrijf hier alleen de conclusie met de `§`-verwijzing. In deze repo staat de kennistabel al in [RESEARCH.md](../research/RESEARCH.md) en [kernbronnen.md](../research/kernbronnen.md); die dekken de pitch.

## Als de promotor vandaag één besluit wil

1. **Vier of vijf lagen.** Vier: I0, I1, I2 (exact), I3 (embeddings), plus I0 als vloer. Vijf: I2 splitsen in exact (I2a) en structuur (I2b). In beide gevallen blijven combinaties buiten het rooster ([ADR 0008](../decisions/0008-combinaties-komen-pas-na-de-vier-aparte-zoeklagen.md)).
2. **DSH headless** als vaste lus, met de tokenlogger als eerste bouwtaak: kan dat met de tijd tot 11/12?
3. **Co-promotor** en de intentieverklaring vóór 22/01/2027.
