# 0002 — Tokens per geslaagde taak, vier zoeklagen, twee projectvormen, één model

- **Status:** aanvaard
- **Datum:** 2026-11-08
- **Raakt:** `docs/research/RESEARCH.md`, `docs/context/CONTEXT.md`, `README.md`, `docs/work/specs/voorstel.md`

Voorlopig vast voor het onderzoeksidee. Vervangbaar door een latere ADR als een promotorgesprek de afbakening schuift. De namen van de twee repo’s en het concrete model blijven open tot ze benoemd zijn. De vierde laag is daarna vastgezet in [ADR 0006](0006-de-vierde-zoeklaag-is-on-demand-embedding-search.md): on-demand embedding search. De berekening van de meter en de slaagkansband staan in [ADR 0007](0007-mislukte-runs-blijven-in-de-teller-en-een-verschil-telt-binnen-een-slaagkansband.md). De zin “de slaagkans mag niet dalen” hieronder is daarmee vervangen.

## Samenvatting

In de context van het onderzoeksidee, geconfronteerd met een te smalle drie-conditie-vraag en een factorial van modellen, IDE’s en projecten, kozen we voor tokens per geslaagde taak op vier zoeklagen, twee projectvormen en één zelf aangeroepen model, en tegen een vendor-vergelijking of Cursor als meetopstelling, om de proef in één semester te houden, en we aanvaarden dat het resultaat aan dat model en die harness hangt.

## Context

De briefing vraagt een concreet, zelf uitgevoerd geval, geen bedrijfsfactuur. Drie zoeklagen en navigatie als hoofdmeter dekten het tokenprobleem te dun. Modellen, context window, Hyprland, de IDE-schil en “representatief = GymFreak” tegelijk variëren past niet tussen februari en de draft van 3 mei 2027. Grok in Cursor levert geen usage per call en geen eigen tool-lijst. SWE-agent en Agentless meten kost al, maar op een andere scaffold.

## Besluit

We meten het tokenverbruik per geslaagde onderhoudstaak. De slaagkans is de controle en mag niet dalen. De zoeklaag is de enige experimentele factor, in vier niveaus: alleen lezen en listen; grep via de shell; een eigen exact/regex-index; één alternatief uit de literatuur (embedding-retrieval of een repo-map). Welke van die twee de vierde laag wordt, volgt na het lezen van Agentless en SWE-agent.

Dezelfde runs splitsen we uit naar systeemprompt, geschiedenis, uitvoer van zoek-tools, uitvoer van file-reads, en de tekst van de wijziging. Dat is analyse, geen extra factor.

We draaien twee benoemde projectvormen (een kleine enkelvoudige repo en een grotere met meerdere packages), ongeveer zes taken per vorm, minstens drie runs, gemengde volgorde. Ordegrootte: 2 × 6 × 4 × 3 = 144 runs. GymFreak is geen bewijs dat het resultaat voor alle software geldt.

Het model is er één, aangeroepen vanuit de harness met een eigen API-sleutel. Cursor-Grok is geen meetopstelling. OS, vensterbeheer, IDE-schil en context window blijven vast. `IDE_Agentic` is de host, geen factor. Een tweede model of een tweede tier is geen hoofdvraag; hooguit een kleine controle als de sleutel er is en de 144 runs rond zijn.

De vier lagen draaien we zelf. Papers dekken andere modellen en scaffolds; ze vervangen die runs niet.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Navigatie (stappen tot het eerste relevante bestand) als hoofdmeter | De praktijkvraag is de tokenkost; stappen verklaren hooguit welk onderdeel daalt |
| Drie lagen (geen index, grep, eigen index) | Te smal naast de literatuur, die retrieval en repo-maps al meeneemt |
| Meerdere vendors, context windows en IDE’s in het rooster | Vermenigvuldigt de runs en mengt oorzaken; Claude, Gemini, Kimi en DeepSeek zijn niet beschikbaar |
| Alleen GymFreak | Eén eigen project is geen representatieve casus |
| Bedrijfsfactuur als dataset | Geen toegang; de briefing vraagt een casus die je zelf kunt draaien |
| Gepubliceerde kosten als uitkomst | Andere scaffold; jouw index zit er niet in |

## Gevolgen

- **Makkelijker:** één hoofdmeter, één oorzaak, een rooster dat in het semester past, en een literatuurgat dat je kunt benoemen.
- **Moeilijker of risico:** het resultaat geldt voor dit model en deze harness. Zonder eigen API-sleutel zijn de runs niet te loggen. De vierde laag moet je nog bouwen of aansluiten.
- **Te doen:** [RESEARCH.md](../research/RESEARCH.md) en de werkversie in [voorstel.md](../work/specs/voorstel.md) volgen dit besluit. Agentless en SWE-agent nog uitlezen vóór de keuze van de vierde laag.
