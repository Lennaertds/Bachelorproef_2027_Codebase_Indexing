# Ontwerp en evaluatie van een modulaire zoekinterface voor local-first AI-codeeragents: impact van zoekbackends op het tokenverbruik

## Samenvatting

Local-first AI-codeeragents verbruiken bij onderhoudstaken het grootste deel van hun tokens vóór de eerste codewijziging, tijdens het lokaliseren van relevante bestanden en functies. Uit onderzoek van Tamoyan et al. (2026) en Bai et al. (2026) blijkt dat meer dan 320.000 tokens naar deze verkenningsfase gaan en dat het verbruik tussen runs meer dan een factor tien kan uiteenlopen. Deze overhead vertaalt zich rechtstreeks in hogere API-kosten. In deze bachelorproef wordt een uniforme, modulaire zoekinterface (pluggable search tool) ontworpen en geïmplementeerd die vier geïsoleerde zoekbackends aanstuurt: een nulmeting zonder zoektool, live grep, een lokale exacte trigram-index en on-demand vectorsearch. Daarnaast wordt een deterministische tokenlogger ontwikkeld die het verbruik per gespreks- en toolonderdeel registreert. Deze Proof of Concept wordt gevalideerd aan de hand van geautomatiseerde onderhoudstaken op twee contrasterende open-source repositories. De metingen resulteren in een onderbouwde architectuurkeuze per projectvorm, waarbij runtime-tokenverbruik, slaagkans en offline opbouwkost tegen elkaar worden afgewogen. Dankzij de inzet van efficiënte modellen en strikte tokenplafonds blijft de totale testkost beperkt tot enkele euros, wat de praktische uitvoerbaarheid van het onderzoek garandeert.

## 1. Probleemstelling en casus

AI-codeeragents die een bestaande codebase onderhouden, besteden het merendeel van hun tokenbudget niet aan het genereren van code, maar aan het opzoeken van de juiste bestanden en functies. Tamoyan et al. (2026) tonen aan dat de lokalisatiefase vóór de eerste codewijziging ongeveer de helft van het totale budget en meer dan 320.000 tokens in beslag neemt. Ook Bai et al. (2026) en Ouyang et al. (2026) bevestigen dat code-discovery het grootste aandeel in de tokenconsumptie vormt en dat het verbruik voor eenzelfde taak tussen verschillende uitvoeringen meer dan een factor tien kan variëren. Binnen Cardine, een open-source local-first codeeragent waarbij gebruikers hun eigen API-sleutel inzetten, leidt deze zoek-overhead rechtstreeks tot hogere API-kosten en langere wachttijden. Momenteel gebeurt de keuze voor een zoekstrategie zonder empirische onderbouwing: het ontbreekt aan fijnmazige metingen van wat elke zoekopdracht, elke bestandsleesbeurt en de groeiende gespreksgeschiedenis afzonderlijk aan tokens kosten.

Hoewel deelaspecten van code-retrieval reeds zijn onderzocht — waaronder in de overzichtsstudie van Sun et al. (2023) — ontbreekt een gecontroleerde vergelijking die rechtstreeks bruikbaar is voor een agentarchitectuur. Bhola et al. (2026) evalueren het in- en uitschakelen van een structurele index binnen één agentopstelling, maar hun index combineert tekstueel, semantisch en call-graph zoeken in één geheel, terwijl hun vergelijking met grep op een andere agent-harness draait. Liu et al. (2024) koppelen daarnaast taalmodellen aan codegrafen zonder een vergelijking met eenvoudigere lexicale indexen, terwijl Li et al. (2026) tokencontrol benaderen via een black-box runtime-controller zonder de onderliggende zoekindex te isoleren. Andere recente studies, zoals die van Bellam (2026) en het onderzoek naar Embeddings vs. Grep (2026), vergelijken lexicale en vectorgebaseerde zoekmethoden voornamelijk op lokalisatie-accuraatheid, zonder het volledige tokenverbruik per afgeronde onderhoudstaak te berekenen. Wang et al. (2026) analyseren daarnaast het effect van contextcompressie ten opzichte van het inlezen van volledige bestanden, maar vergelijken geen onderliggende zoekbackends. Deze afweging is echter niet nieuw: al vóór de hype rond codeeragents toonde de CodeSearchNet-benchmark (Husain et al., 2019) dat semantische zoekmethoden lexicale matching niet automatisch overtreffen, legde CodeBERT (Feng et al., 2020) de grondslag van code-embeddings, en stonden retrieval-in-agents op de Retrieval-Augmented Generation-lijn (Lewis et al., 2020) met actief, iteratief her-retrieven (Jiang et al., 2023). Waar die klassieke studies accuraatheid of recall maten, herkadert deze thesis diezelfde lexicale-tégenover-semantische afweging rondom het concrete kostenmeetbaar tokenverbruik per afgeronde onderhoudstaak.

## 2. Doelstelling

Het doel van deze bachelorproef is een concrete software-oplossing te ontwikkelen en te valideren die het tokenverbruik van local-first AI-codeeragents tijdens code-discovery structureel verlaagt en beheersbaar maakt. Concreet levert dit onderzoek twee resultaten op:

1. **Een werkende zoek- en observability-module voor Cardine (de applicatie):** Een herbruikbare, modulaire zoektool binnen de harness van Cardine die zoekresultaten strikt begrensd en in één gestandaardiseerd formaat aanlevert, live inzicht geeft in het token- en cacheverbruik per gespreksonderdeel via een verifieerbare tokenlogger, en per projecttype de meest geschikte zoekbackend (geen zoektool, live grep, een lokale trigram-index of on-demand vectorsearch) kan inschakelen.
2. **Validatie en kalibratie via gecontroleerde metingen:** Een empirische evaluatie over twee contrasterende publieke repositories (een klein monolithisch project en een groter modulair project) om aan te tonen dat de gebouwde applicatie het tokenverbruik per geslaagde onderhoudstaak effectief verlaagt bij gelijke slaagkans, en om de beslissingsregels (welke backend bij welk projecttype past, rekening houdend met offline opbouwkost) scherp te stellen.

Dit onderzoek is nadrukkelijk toepassingsgericht: het resultaat is geen losstaande vergelijkingstabel, maar een integreerbare softwarecomponent die het tokenprobleem in Cardine in de praktijk oplost, onderbouwd met reproduceerbare metingen op echte codebases.

## 3. Hoofdonderzoeksvraag

Hoe kan voor de local-first codeeragent Cardine een modulaire zoektool worden ontworpen en geïmplementeerd waarin vier zoekbackends een identieke uitvoervorm leveren, en welke backend realiseert op twee contrasterende publieke repositories het laagste tokenverbruik per geslaagde onderhoudstaak met behoud van slaagkans?

## 4. Deelvragen

### 4.1 Probleemdomein

1. Hoe verdelen de input- en outputtokens zich tijdens een onderhoudstaak zonder zoekondersteuning over systeemprompt, gespreksgeschiedenis, zoekuitvoer, bestandsleesbeurten en de uiteindelijke patchtekst?
2. Welk zoekpatroon hangt het sterkst samen met een hoge token-overhead: het aantal uitgevoerde zoekaanroepen, de omvang van de teruggegeven zoekresultaten, of het frequent inlezen van volledige bestanden?

### 4.2 Oplossingsdomein

1. In welke mate verschilt het totale tokenverbruik per geslaagde onderhoudstaak tussen de vier zoekbackends op dezelfde repositories en onder hetzelfde taalmodel?
2. Welke invloed hebben de eigenschappen van de onderliggende indexlaag (granulariteit, determinisme tegenover benadering en het type datastructuur) op de verhouding tussen zoek-tokens en bestandslees-tokens?
3. Blijft de slaagkans van de exacte trigram-index en de vectorsearch binnen een aanvaardbare marge ten opzichte van live grep?
4. Hoe weegt de offline opbouwkost van de voorgebouwde indexen (rekentijd, schijfgebruik en aantal embedding-aanroepen) op tegen de bespaarde runtime-tokens?
5. Verschilt de optimale volgorde van de zoekbackends tussen een klein monolithisch project en een groter modulair project, en welke projectkenmerken verklaren dat verschil?

## 5. Technische uitwerking van de Proof of Concept

Om een zuivere vergelijking te garanderen, worden de vier zoekbackends en de tokenlogger gebouwd als geïsoleerde, uitwisselbare componenten achter één vaste interface. Tijdens de metingen wijzigt uitsluitend de actieve zoekbackend, terwijl het taalmodel, de systeemprompt, de bestandslees-tool en de sandbox-omgeving constant blijven.

### 5.1 Uniforme zoekinterface en gestandaardiseerde uitvoervorm

De agent roept tijdens zijn uitvoering één gestandaardiseerde tool aan. Elke backend vertaalt zijn interne zoekresultaten naar exact hetzelfde uitvoerformaat: een lijst van treffers bestaande uit het relatieve bestandspad, het regelnummer en een tekstfragment met een vaste maximale lengte (bijvoorbeeld 80 tekens), begrensd tot een vast maximumaantal treffers per aanroep (bijvoorbeeld 20). Door deze uniforme uitvoervorm ontvangt het taalmodel per zoekopdracht een vergelijkbare hoeveelheid context, waardoor gemeten verschillen in tokenverbruik aantoonbaar voortkomen uit de zoekstrategie en niet uit de opmaak van de tool-uitvoer. Het openen en lezen van volledige bestanden verloopt via een afzonderlijke tool die in alle testcondities identiek blijft.

### 5.2 De vier zoekbackends

| Code | Backendtype | Technische werking in de PoC |
| --- | --- | --- |
| **I0** | Geen zoektool | De zoektool is uitgeschakeld; de agent beschikt uitsluitend over mappenlijsten en bestandsleesbeurten. Deze configuratie dient als nulmeting. |
| **I1** | Live grep | De zoektool voert rechtstreeks een zoekopdracht uit via ripgrep op de werkmap, zonder vooraf opgebouwde index. |
| **I2** | Exacte trigram-index | Een voorgebouwde trigram inverted index waarin elk document wordt opgesplitst in tekenreeksen van lengte drie (trigrams) met een postingslijst van bestand en positie. Zoekopdrachten worden omgezet naar verplichte trigrams om niet-matchende bestanden vooraf uit te sluiten. Dit wordt geïmplementeerd via de open-source zoekengine Zoekt, ontsloten als lokale MCP-tool. |
| **I3** | On-demand vectorsearch | De codebase wordt opgesplitst in overlappende tekstblokken (chunks) van vaste grootte en omgezet naar vectorrepresentaties via één vast embeddingmodel (zoals CodeBERT-gebaseerde representaties; Feng et al., 2020). Bij een zoekopdracht berekent de backend de cosinusgelijkenis en geeft de best matchende fragmenten terug in de standaard uitvoervorm. Embedding-aanroepen worden afzonderlijk geregistreerd. |

### 5.3 Tokenlogger en validatie van metingen

De tokenlogger onderschept elke aanroep naar het taalmodel en wijst de gerapporteerde input- en outputtokens toe aan de bijhorende categorie (systeemprompt, gespreksgeschiedenis, zoekuitvoer, bestandsleesbeurten of codewijziging). Omdat de agent-harness bij elke beurt de volledige gespreksgeschiedenis meestuurt, controleert de logger na elke aanroep of de som van de gecategoriseerde inputtokens exact overeenkomt met het totaal aantal prompt_tokens dat de API-provider rapporteert. Enkel runs die deze integriteitscontrole doorstaan, worden opgenomen in de dataset. Prompt-caching wordt over alle testcondities op identieke wijze geconfigureerd en gelogd (inclusief cache-hit rate), zodat caching-effecten transparant zijn en geen vertekend beeld geven tussen de backends.

### 5.4 Metrieken en koppeling aan de deelvragen

De primaire evaluatiemaatstaf is het totale tokenverbruik van het redeneermodel per geslaagde onderhoudstaak, berekend over alle uitgevoerde runs (waarbij de tokens van mislukte runs worden meegerekend in de totale kost per succesvolle oplossing). De slaagkans (pass-rate) en het aantal bestandsleesbeurten dienen als controlevariabelen. De offline opbouwkost van backends I2 en I3 (rekentijd, schijfruimte en aantal embedding-aanroepen) wordt afzonderlijk gemeten en gerapporteerd, zodat deze niet vermengd raakt met het runtime-tokenverbruik.

| Deelvraag | Meetmethode en analyse | Metriek |
| --- | --- | --- | 
| Probleem 1 | Uitsplitsing van alle tokens per onderdeel binnen de nulmeting (I0). | Tokens per onderdeel per run | 
| Probleem 2 | Correlatieanalyse tussen zoekgedrag en totale token-overhead over alle runs. | Aantal zoekaanroepen, uitvoerbytes, aantal leesbeurten | 
| Oplossing 1 | Berekening van mediaan en spreiding van het tokenverbruik per backend, taak en repository. | Tokens per geslaagde taak | 
| Oplossing 2 | Vergelijking van het aandeel zoek-tokens tegenover bestandslees-tokens per backend. | Ratio zoek- vs. lees-tokens | 
| Oplossing 3 | Vergelijking van het slagingspercentage van I2 en I3 ten opzichte van live grep (I1). | Slaagkans (pass-rate) in % | 
| Oplossing 4 | Meting van de voorbereidingskost vóór de benchmarkruns tegenover de runtime-besparing. | Bouwtijd, opslag (MB), embedding-calls | 
| Oplossing 5 | Vergelijking van de rangorde van de backends tussen beide projectvormen. | Volgorde van medianen per repo |

## 6. Onderzoeksmethode en stappenplan

Het onderzoek volgt een gefaseerde, iteratieve aanpak die haalbaar is binnen één semester (één vaste bachelorproefdag per week):

1. Fase 1 — Ontwikkeling Proof of Concept en pilotstudie: Implementeren van de uniforme zoektool, de vier backends en de tokenlogger binnen Cardine. Deze opstelling wordt gevalideerd in een pilot op één repository met twee onderhoudstaken. Hierbij worden de maximale lengte van zoekfragmenten, de timeout- en toolcall-limieten en de nauwkeurigheid van de tokenlogger definitief vastgelegd.
2. Fase 2 — Gecontroleerde experimenten: Uitvoeren van de benchmark op twee publieke open-source repositories met een duidelijke structuur- en schaalverschil: een klein, enkelvoudig project en een groter, modulair project met meerdere packages. Per repository worden zes realistische onderhoudstaken geselecteerd waarvoor vooraf een gouden patch en een falende geautomatiseerde test beschikbaar zijn. Elke combinatie van taak en zoekbackend wordt driemaal uitgevoerd op één vast taalmodel binnen dezelfde sandbox (2 * 6 * 4 * 3 = 144 runs).
3. Fase 3 — Data-analyse en advieskader: Verwerken van de logbestanden tot statistische overzichten (mediaan en interkwartielafstand per backend) en het formuleren van een concreet keuze-advies voor de standaardconfiguratie van Cardine.

Succescriteria: De Proof of Concept is geslaagd wanneer alle vier de backends dezelfde gestandaardiseerde uitvoervorm respecteren, de tokenlogger voor elke run sluitend aansluit op de gerapporteerde API-tokens, de geautomatiseerde testsuites objectief slagen of falen registreren, en alle deelvragen aantoonbaar vanuit de verzamelde meetdata beantwoord kunnen worden.

## 7. Haalbaarheid van het tokenbudget

Om te garanderen dat de experimentele fase financieel en technisch beheersbaar blijft zonder afhankelijkheid van dure cloud-credits, wordt gewerkt met een efficiënt redeneermodel en strikte budgetplafonds per run. Voor de kostenraming wordt uitgegaan van DeepSeek V4-Flash-0731 (€0,060 per miljoen inputtokens en €0,181 per miljoen outputtokens) als primair werkmodel, waarbij elke run automatisch wordt afgebroken zodra een vooraf ingesteld tokenplafond wordt overschreden.

| Cost-scenario | Geschat verbruik per run | Totale kost (144 runs) |
| --- | --- | --- |
| Primair werkmodel, typisch scenario (warme cache) | 300k input / 20k output | €1,30 |
| Primair werkmodel, zwaar scenario (koude cache) | 700k input / 40k output | €7,00 |
| Zwaarder controlemodel (V3.2), zwaar scenario (koude cache) | 700k input / 40k output | €29,00 |

Bovenstaande raming betreft het redeneermodel. Eventuele embedding-aanroepen voor backend I3 worden afzonderlijk gelogd als onderdeel van de offline opbouwkost en kunnen desgewenst volledig lokaal worden gedraaid om externe API-kosten verder te beperken. Op basis van de pilotstudie in Fase 1 wordt een harde bovengrens per run vastgelegd, zodat de volledige benchmark ruim binnen een budget van enkele euros uitvoerbaar is.

## 8. Verwachte resultaten en conclusie

Verwachte resultaten: Het onderzoek levert een herbruikbare, modulaire zoektool en tokenlogger op binnen Cardine, aangevuld met een volledige dataset van 144 gecontroleerde runs. Deze data wordt gepresenteerd in overzichtelijke tabellen met het mediane tokenverbruik per geslaagde taak, de uitsplitsing naar tokenonderdeel, de slaagkans per backend en een afzonderlijk overzicht van de offline opbouwkost.

Verwachte conclusie: Op basis van de bevindingen van Husain et al. (2019), Bhola et al. (2026) en Embeddings vs. Grep (2026) wordt verwacht dat er geen universele winnaar bestaat, maar dat de optimale keuze afhangt van de projectvorm. Bij een klein, monolithisch project weegt de opbouwkost van een index wellicht niet op tegen de directe snelheid en lage overhead van live grep. Bij een groter, modulair project ligt de verwachting dat een exacte trigram-index de hoeveelheid ruis en bestandsleesbeurten terugdringt (in lijn met Wang et al., 2026), terwijl vectorsearch vooral meerwaarde biedt bij conceptuele zoekopdrachten zonder exacte trefwoorden, zij het tegen een hogere offline opbouwkost. Deze hypothesen worden in het eindverslag getoetst en vertaald naar een aanbevolen standaardconfiguratie voor Cardine.

## 9. Referenties

* Bai, L. (2026). *How do AI agents spend your money?* arXiv. [https://arxiv.org/abs/2604.22750](https://arxiv.org/abs/2604.22750)
* Bellam, S. (2026). *How do small coding agents use code graphs and embeddings?* arXiv. [https://arxiv.org/abs/2610.33958](https://arxiv.org/abs/2610.33958)
* Bhola, I., Krishnan, A., Kurmala, S., & Mukunda, N. S. (2026). *Code isn't memory: A structural codebase index inside a coding agent*. arXiv. [https://doi.org/10.48550/arXiv.2606.22417](https://doi.org/10.48550/arXiv.2606.22417)
* Li, A. J., Xu, W., Singh, C., Chen, Z., Inala, J. P., Siska, C., Tamersoy, A., Yu, B., Stoica, I., Galley, M., & Gao, J. (2026). *TokenEconomizer: Experience-driven black-box cost control for coding agents*. arXiv. [https://doi.org/10.48550/arXiv.2610.22732](https://doi.org/10.48550/arXiv.2610.22732)
* Ouyang, C. (2026). *TokenCast: Forecasting token consumption during LLM agent execution*. arXiv. [https://arxiv.org/abs/2609.35760](https://arxiv.org/abs/2609.35760)
* Tamoyan, H., Narenthiran, S., Arakelyan, E., Mezini, M., & Ginsburg, B. (2026). *SHERLOC: Structured diagnostic localization for code repair agents*. arXiv. [https://doi.org/10.48550/arXiv.2606.24820](https://doi.org/10.48550/arXiv.2606.24820)
* Wang, B. (2026). *Skip the compressor: Coding agents fix more issues when they pick whole files*. arXiv. [https://arxiv.org/abs/2610.21073](https://arxiv.org/abs/2610.21073)
* *Embeddings vs. Grep: Rethinking the dense advantage in code search*. (2026). arXiv. [https://arxiv.org/abs/2611.20455](https://arxiv.org/abs/2611.20455)
* Husain, H., Wu, H.-H., Gazit, T., Allamanis, M., & Brockschmidt, M. (2019). *CodeSearchNet Challenge: Evaluating the State of Semantic Code Search*. arXiv. [https://arxiv.org/abs/1909.09436](https://arxiv.org/abs/1909.09436)
* Feng, Z., Guo, D., Tang, D., et al. (2020). *CodeBERT: A Pre-Trained Model for Programming and Natural Languages*. arXiv. [https://arxiv.org/abs/2002.08155](https://arxiv.org/abs/2002.08155)
* Lewis, P., Perez, E., Piktus, A., et al. (2020). *Retrieval-Augmented Generation for Knowledge-Intensive NLP Tasks*. arXiv. [https://arxiv.org/abs/2005.11401](https://arxiv.org/abs/2005.11401)
* Jiang, Z., Xu, F. F., Gao, L., et al. (2023). *Active Retrieval Augmented Generation*. arXiv. [https://arxiv.org/abs/2305.06983](https://arxiv.org/abs/2305.06983)
* Sun, W., Fang, C., Ge, Y., et al. (2023). *A Survey of Source Code Search: A 3-Dimensional Perspective*. arXiv. [https://arxiv.org/abs/2311.07107](https://arxiv.org/abs/2311.07107)
* Liu, X., Lan, B., Hu, Z., et al. (2024). *CodexGraph: Bridging LLMs and Code Repositories via Code Graph Databases*. arXiv. [https://arxiv.org/abs/2408.03910](https://arxiv.org/abs/2408.03910)
