# Spec — voorstel

> **Rol:** Plan om het eerste HOGENT-bachelorproefvoorstel inhoudelijk rond te krijgen.  
> **Niet hier:** de onderzoekswaarheid zelf — die staat in [RESEARCH.md](../../research/RESEARCH.md) en [CONTEXT.md](../../context/CONTEXT.md).

- **Item:** [BACKLOG.md](../BACKLOG.md) · Nu
- **Status:** in uitvoering

## Doel

Een indientbaar voorstel: probleem → OV (tokens per geslaagde taak) → methode I0–I3 → afbakening → kernliteratuur. De afbakening staat in [ADR 0002](../../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md).

Eerst het Forms-formulier **[BP 26-27 jaarvak] Onderzoeksidee** (inleveren 12 november 2026): elk veld heeft een antwoord.

## Scope

- **In:** resterende namen (twee repo’s, model); antwoorden op alle formuliervelden; voorsteltekst (markdown of LaTeX-sjabloon); §19, §156, §158 en §170 uitlezen. I3 is on-demand embedding search ([ADR 0006](../../decisions/0006-de-vierde-zoeklaag-is-on-demand-embedding-search.md))
- **Buiten scope:** IDE-fork kiezen, harness bouwen, experimentruns, vendor-vergelijking, OS/IDE als factor

## Raakvlakken

- [RESEARCH.md](../../research/RESEARCH.md), [CONTEXT.md](../../context/CONTEXT.md), [assignment.md](../../context/assignment.md)
- [bronnen.md](../../research/bronnen.md), [wantlist.md](../../research/wantlist.md)
- Later: `docs/deliverables/` voor PDF/LaTeX
- Lab: `IDE_Agentic` — niet blokkeren op voorstel

## Slices

1. Open keuzes RESEARCH: meter en afbakening vast (ADR 0002). I3 is on-demand embedding search (ADR 0006). Nog: twee repo’s en modelnaam — in het formulier als methodekeuze, niet als blokkade voor 12/11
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

## Werkversie formulier (9 nov 2026)

Volgt [ADR 0002](../../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md), [ADR 0006](../../decisions/0006-de-vierde-zoeklaag-is-on-demand-embedding-search.md) en [ADR 0007](../../decisions/0007-mislukte-runs-blijven-in-de-teller-en-een-verschil-telt-binnen-een-slaagkansband.md). Dit is de tekst voor de promotor. Verwijzingen volgen APA 7: in de lopende tekst auteur en jaar, in de bronvelden de volledige referentie. Interne paragraafnummers blijven in [kernbronnen.md](../../research/kernbronnen.md). Plaktekst in `docs/deliverables/` volgt na akkoord.

### 1. Probleembeschrijving

AI-codeeragents die een bestaande codebase moeten onderhouden, besteden een groot deel van hun tokens aan discovery: het vinden van de bestanden die nodig zijn om de taak uit te voeren. Tamoyan et al. (2026) meten dat ongeveer de helft van de interactie en meer dan 320 000 tokens vóór de eerste patch zit.

Een kaart van de repository in de prompt, of semantische navigatie die aan blijft staan, haalt die kost er niet betrouwbaar af. Li et al. (2026) zien de rekening op de ene repository dalen en op de andere stijgen. Hun antwoord is een controller die tijdens de run ingrijpt. Hoe de agent code opzoekt, vergelijken zij niet.

Die vergelijking is de open vraag. Dezelfde agent, dezelfde taak, en alleen de manier van opzoeken verandert: geen zoektool, grep, een eigen exacte index, of embedding search. Bhola et al. (2026) komen het dichtst bij. Binnen één en dezelfde agentopstelling stijgen lokalisatie en slaagkans, de kost per uitgevoerde taak verschilt niet significant, en de kost per geslaagde taak ligt lager. Hun vergelijking met grep gebruikt een andere agentopstelling. Hun index is ook geen van die vier manieren apart: zoeken op betekenis, zoeken op de letterlijke tekst, en een overzicht van welke functie welke aanroept, staan tegelijk aan. Een uitsplitsing van de tokens zit er evenmin in.

### 2. Bronnen die de nood aan dit onderzoek staven

- Tamoyan, H., Narenthiran, S., Arakelyan, E., Mezini, M., & Ginsburg, B. (2026). *SHERLOC: Structured diagnostic localization for code repair agents*. arXiv. https://doi.org/10.48550/arXiv.2606.24820. Ongeveer de helft van de interactie en meer dan 320 000 tokens gaan naar lokalisatie vóór de eerste patch.
- Li, A. J., Xu, W., Singh, C., Chen, Z., Inala, J. P., Siska, C., Tamersoy, A., Yu, B., Stoica, I., Galley, M., & Gao, J. (2026). *TokenEconomizer: Experience-driven black-box cost control for coding agents*. arXiv. https://doi.org/10.48550/arXiv.2610.22732. Een kaart in de prompt of semantische navigatie verlaagt de rekening op de ene repository en verhoogt ze op de andere. De paper antwoordt met een controller die tijdens de run ingrijpt, en zet de manieren van opzoeken niet naast elkaar.
- Bhola, I., Krishnan, A., Kurmala, S., & Mukunda NS. (2026). *Code isn't memory: A structural codebase index inside a coding agent*. arXiv. https://doi.org/10.48550/arXiv.2606.22417. Binnen één agentopstelling stijgen lokalisatie en slaagkans, de kost per uitgevoerde taak verschilt niet significant, en de kost per geslaagde taak ligt lager. De grep-vergelijking is een andere opstelling. De index bundelt meerdere zoekmanieren. Vier aparte manieren in dezelfde lus, en een uitsplitsing van de tokens, zitten er niet in.
- Jimenez, C. E., Yang, J., Wettig, A., Yao, S., Pei, K., Press, O., & Narasimhan, K. (2024). SWE-bench: Can language models resolve real-world GitHub issues? In *Proceedings of the 12th International Conference on Learning Representations*. https://openreview.net/forum?id=VTF8yNQM66. Repository-level onderhoudstaken: een issue plus een codebase, en een patch die de tests haalt. Dat is de taakvorm.

### 3. Hoofdonderzoeksvraag

In welke mate verschilt het tokenverbruik per geslaagde onderhoudstaak tussen vier zoeklagen (geen zoektools, grep via de shell, een lokale exact/regex-index, on-demand embedding search), op twee vaste projectvormen en één vast model? Een verschil telt als de eigen index of de embeddinglaag goedkoper is dan live grep, terwijl de slaagkans in dezelfde band blijft als live grep. De laag zonder zoektool is de vloer en valt buiten die band.

### 4. Deelvragen probleemdomein

1. Hoe verdelen de tokens zich bij een onderhoudstaak zonder index over systeemprompt, geschiedenis, zoek-uitvoer, file-reads en de tekst van de wijziging?
2. Waar loopt het zoeken op: het aantal geopende bestanden, het aantal toolcalls, of de omvang van wat elke call teruggeeft?

### 5. Deelvragen oplossingsdomein

1. Hoe verschilt het tokenverbruik per geslaagde taak tussen de vier zoeklagen?
2. Blijft de slaagkans van de eigen index en van embedding search in dezelfde band als live grep? De laag zonder zoektool is de vloer en valt buiten die band.
3. Welk token-onderdeel verschilt per laag, en is die volgorde dezelfde op beide projectvormen? Dat blijft een beschrijving.

### 6. Bronnen bij het probleemdomein

| Bron | Wat ze dekt |
|------|-------------|
| Tamoyan, H., Narenthiran, S., Arakelyan, E., Mezini, M., & Ginsburg, B. (2026). *SHERLOC: Structured diagnostic localization for code repair agents*. arXiv. https://doi.org/10.48550/arXiv.2606.24820 | Ongeveer de helft van de interactie en meer dan 320 000 tokens zitten in lokalisatie vóór de edit |
| Li, A. J., Xu, W., Singh, C., Chen, Z., Inala, J. P., Siska, C., Tamersoy, A., Yu, B., Stoica, I., Galley, M., & Gao, J. (2026). *TokenEconomizer: Experience-driven black-box cost control for coding agents*. arXiv. https://doi.org/10.48550/arXiv.2610.22732 | Een kaart in de prompt of semantische navigatie verlaagt de rekening op de ene repository en verhoogt ze op de andere. De paper antwoordt met een controller, en vergelijkt de manieren van opzoeken niet |
| Jimenez, C. E., Yang, J., Wettig, A., Yao, S., Pei, K., Press, O., & Narasimhan, K. (2024). SWE-bench: Can language models resolve real-world GitHub issues? In *Proceedings of the 12th International Conference on Learning Representations*. https://openreview.net/forum?id=VTF8yNQM66 | De taak is een echt issue in een bestaande repository, afgesloten door tests |

### 7. Bronnen bij het oplossingsdomein

| Bron | Wat ze dekt |
|------|-------------|
| Bhola, I., Krishnan, A., Kurmala, S., & Mukunda NS. (2026). *Code isn't memory: A structural codebase index inside a coding agent*. arXiv. https://doi.org/10.48550/arXiv.2606.22417 | Binnen één agentopstelling: hogere lokalisatie en slaagkans, kost per uitgevoerde taak niet significant, kost per geslaagde taak lager. De grep-vergelijking is een andere opstelling. De index bundelt meerdere zoekmanieren |
| Bellam, S. (2026). *How do small coding agents use code graphs and embeddings? A depth-stratified study of issue localization on SWE-bench Verified, with tool ablations, a 0.6B–32B scale curve, downstream repair, and linear probes of the repository graph*. arXiv. https://doi.org/10.48550/arXiv.2610.33958 | Grep, embeddings en een codegraaf, gemeten op lokalisatie. Geen tokens per geslaagde taak |
| Yang, J., Jimenez, C. E., Wettig, A., Lieret, K., Yao, S., Narasimhan, K., & Press, O. (2024). *SWE-agent: Agent-computer interfaces enable automated software engineering*. arXiv. https://doi.org/10.48550/arXiv.2405.15793 | De vorm van de zoekuitvoer verandert slaagkans en kost. Geen exacte index als tool |

### 8. Specialisatie

**AI & data engineer.**

Dat is het keuzetraject van de bachelor toegepaste informatica aan HOGENT, en het label voor dit formulier. Het dekt agents, retrieval en evaluatie. De opleiding zet geen afstudeerrichting op het diploma; promotoren zitten op dit keuzetraject. Wijkt de spelling in de dropdown af, dan die spelling overnemen en hier nazetten.

### Aanpak

Geen veld op het formulier van 12 november. Het schriftelijk voorstel van 11 december neemt dit mee.

Tokenverbruik per geslaagde taak is de som van de tokens van het redeneermodel over alle runs, gedeeld door het aantal runs dat de tests haalt. Mislukte runs blijven in de teller. Bij nul geslaagde runs rapporteer je het tokentotaal en nul geslaagd, en vul je geen kostengetal in. In die meter zitten alleen de tokens van het redeneermodel in de lus. De bouw van een index, exact of embedding, gebeurt één keer per repo vóór de runs en telt in geen van beide armen mee. Het aantal embedding-calls log je apart, zodat een daling van redeneertokens geen verplaatsing is naar een zoekopdracht die niet meetelt. De harness stelt elk bericht zelf samen en logt per call de tokens van systeemprompt, geschiedenis, zoekuitvoer, file-reads en patchtekst. Lukt die logging in de pilot niet, dan blijven de vragen over de verdeling beperkt tot wat scheidbaar is, en de hoofdvraag blijft op het totaal.

Het artefact is die exact/regex-index als tool in een vaste, dunne agentlus. Het retrieval-alternatief is on-demand embedding search: één bestaande bibliotheek achter dezelfde uitvoervorm (pad, regel, fragment, zelfde lengtecap), geen tweede redeneermodel. Het embeddingmodel is bevroren: dezelfde gewichten op elke run. Een codegraaf wordt niet gedraaid.

De casus is zelf uit te voeren, op één redeneermodel via een eigen API-sleutel. Twee projectvormen, allebei uit een repo die we niet zelf schreven: een kleine enkelvoudige en een grotere met meerdere packages, elk ongeveer zes taken, gemengd enkel bestand en meerdere bestanden. De concrete repo’s, de bibliotheek en de modelnaam liggen vast vóór de eerste meetrun. De werkomgeving en het contextvenster blijven vast. Eerst een pilot van één repo, twee taken en vier lagen. Het rooster van 144 runs is de bachelorproef: een casus op die twee repo’s, geen steekproef van alle software.

### Niet in deze proef

- Combinaties van zoeklagen. Het rooster van 144 runs is de bachelorproef. Een combinatie kan afwijken terwijl de aparte armen dat niet doen, en omgekeerd.

### Bewust nog open

Deze namen blokkeren het formulier van 12 november niet. Ze liggen vast vóór de eerste meetrun, en in het schriftelijk voorstel van 11 december.

- Twee publieke repo’s die we niet zelf schreven, op een vastgelegde commit, met een bestaande testsuite. Eén kleine enkelvoudige, één grotere met meerdere packages.
- Vierde laag: on-demand embedding search ([ADR 0006](../../decisions/0006-de-vierde-zoeklaag-is-on-demand-embedding-search.md)). Welke bibliotheek, nog open. Een codegraaf wordt niet gedraaid.
- Model: één redeneermodel, zodra er een eigen API-sleutel is, plus een plafondprijs voor het rooster.
- Wanneer een run slaagt: welke tests, welke timeout, welk maximum aantal toolcalls. Dat maximum ligt vast.
- De slaagkansband ligt tegenover live grep en krijgt een getal na de pilot ([ADR 0007](../../decisions/0007-mislukte-runs-blijven-in-de-teller-en-een-verschil-telt-binnen-een-slaagkansband.md)). De vloer valt erbuiten.
- “Relevant bestand” is een toelichting achteraf. De orakelpaden liggen vast in de taak vóór de runs. De overlap daarmee reken je na de run. Die score stuurt de agent niet en is geen tweede hoofdmeter.
