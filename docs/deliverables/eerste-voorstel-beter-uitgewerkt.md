# Eerste voorstel — beter uitgewerkt

Werkschrift na [voorstel.md](../work/specs/voorstel.md); dezelfde inhoud, opgemaakt. Formuliervelden 1–7, daarna pitch en openhangende keuzes.

## 1. Probleembeschrijving

AI-codeeragents die een bestaande codebase onderhouden, besteden een groot deel van hun tokens aan discovery: het lokaliseren van relevante code vóór de eerste wijziging. Tamoyan et al. (2026) meten dat ongeveer de helft van de interactie en meer dan 320 000 tokens vóór de eerste edit plaatsvindt (§173).

Een statische kaart van de repository of ongestuurde semantische navigatie verlaagt die kost niet betrouwbaar: Li et al. (2026) zien de rekening op de ene repository dalen en op de andere stijgen, en lossen dat op met een runtime-controller (§158). Zij vergelijken echter niet welke indexerende datastructuur achter het zoeken zit.

Bhola et al. (2026) zetten binnen één agentopstelling een structurele index aan en uit: de slaagkans stijgt en de kost per geslaagde taak daalt (§170). Hun index bundelt echter tekstueel, semantisch en call-graph zoeken in één entiteit, en hun grep-vergelijking gebeurt binnen een andere agentopstelling. Bellam (2026) ablateert grep, embeddings en een graaf op lokalisatie-accuraatheid, maar niet op het volledige tokenverbruik per geslaagde taak (§159).

Daarom ontbreekt een gecontroleerde vergelijking waarin één agent, één model en dezelfde taken over aparte armen lopen die elk één zoeklaag boven één gedefinieerde indexconfiguratie draaien (ADR 0008), met runtime-tokens per geslaagde taak als primaire meter en de offline opbouwkost als aparte kolom (ADR 0007).

## 2. Doelstelling

Het doel van deze bachelorproef is een gecontroleerde, kwantitatieve vergelijking op te zetten van vier geïsoleerde zoek- en indexconfiguraties bij software-onderhoudstaken door een AI-codeeragent. Hiermee wordt vastgesteld hoe de structurele eigenschappen van de onderliggende indexlaag (exact-paarsgewijs, voorgebouwd lexicaal via trigrams, en benaderend semantisch via vectoren) het runtime-tokenverbruik, de slaagkans en het vervolggedrag (zoals aanvullende file-reads) beïnvloeden.

Het eindresultaat is een onderbouwd beslissingskader voor ontwikkelaars en toolbouwers waarmee per projectvorm en taaktype kan worden bepaald welke index- en zoeklaag het meest token-efficiënt is, rekening houdend met zowel het runtime-verbruik als de afzonderlijk gerapporteerde offline opbouwkost.

## 3. Hoofdonderzoeksvraag

In welke mate verschilt het runtime-tokenverbruik per geslaagde onderhoudstaak (ADR 0007) tussen vier zoeklagen die elk één afzonderlijke indexconfiguratie gebruiken — geen zoektool, live shell grep, een lokale exact/regex-index (Zoekt) en een benaderende vector-index, elk met dezelfde uitvoervorm — op twee projectvormen en één model, en hoe verhouden hun indexeigenschappen zich tot dat verbruik?

## 4. Deelvragen probleemdomein

1. Hoe verdelen de runtime-tokens zich bij een onderhoudstaak zonder zoektool over systeemprompt, gespreksgeschiedenis, zoekuitvoer, file-reads en de uiteindelijke codewijziging?

2. Welke patronen in ongestructureerd zoeken vallen samen met de grootste token-overhead in de toolcall-logs: het aantal toolcalls, de ruwe omvang van de zoekuitvoer, of het moeten openen van volledige bestanden via file-reads?

## 5. Deelvragen oplossingsdomein

1. Hoe verschilt het runtime-tokenverbruik per geslaagde taak tussen de vier onderzochte zoek- en indexconfiguraties binnen een identieke agentopstelling en uitvoervorm?

2. Welke invloed hebben de eigenschappen van de onderliggende indexlaag (waaronder granulariteit, determinisme versus benadering, en de aard van de datastructuur) op de verhouding tussen zoek-tokens en file-read-tokens?

3. Blijft de slaagkans van de lokale exact/regex-index en de vector-index binnen de aanvaarde marge ten opzichte van live shell grep (ADR 0007)?

4. Hoe verhoudt de offline opbouw- en onderhoudskost van elke indexconfiguratie (rekentijd, opslag en eventuele embedding-calls, afzonderlijk gerapporteerd conform ADR 0007) zich tot de bespaarde runtime-tokens op beide projectvormen?

## 6. Onderzoeksmethode en experimentele opzet

Het onderzoek volgt een experimenteel, kwantitatief onderzoeksontwerp met strikte isolatie van onafhankelijke variabelen (ADR 0008):

- Gecontroleerde omgeving (constanten): Eén vaste AI-codeeragent, één vast taalmodel, een gestandaardiseerd uitvoerformaat van zoekresultaten over alle armen heen, en een vaste set realistische onderhoudstaken (bugfixes en feature-aanpassingen) verdeeld over twee contrasterende projectvormen.

- Experimentele armen (onafhankelijke variabele, ADR 0006):

  1. Arm 1 — Geen zoektool (Baseline/Vloer): De agent beschikt enkel over bestandsstructuur-navigatie en file_read.

  2. Arm 2 — Live lexicale zoeklaag: On-the-fly zoeken zonder pre-indexatie via live shell grep (exact-paarsgewijze matching op regelniveau).

  3. Arm 3 — Lokale exact/regex-index: Voorgebouwde lexicale trigram-index via in-box Zoekt (deterministische matching zonder runtime-embedding- of compiler-overhead). (Optionele uitbreiding tot 5e arm met een structurele SCIP-symboolindex indien vereist na overleg met de promotor).

  4. Arm 4 — Benaderende vector-index: Voorgebouwde dense embedding-index voor probabilistische semantische matching op chunkniveau.

- Datacollectie en meting (ADR 0007):

  - Primaire metrische eenheid: Runtime-tokens per geslaagde taak (gevalideerd via geautomatiseerde test-suites), uitgesplitst per rol en toolcall (systeemprompt, conversatiehistoriek, zoekuitvoer, file_reads en edits) via een deterministische tokenlogger.

  - Secundaire kwaliteitsmaatstaf: Slaagkans (pass-rate) per arm ten opzichte van de aanvaarde marge rond live shell grep.

  - Afzonderlijk gerapporteerde systeemkost: Offline indexopbouw- en onderhoudskost (wall-clock rekentijd, schijfopslag en aantallen embedding-calls), geregistreerd in een aparte rapportagekolom zonder deze rekenkundig te vermengen met runtime-tokens.

## 7. Bronnenlijst (APA 7 — aan te vullen met exacte publicatiegegevens uit je literatuurmap)

- Bellam, ... (2026). [Titel van de studie over ablatie van grep, embeddings en codegrafen voor codelokalisatie]. [Bron/ArXiv/Conferentie]. (Geciteerd als §159).

- Bhola, ... (2026). [Titel van de studie over structurele codebase-indexering en kost per geslaagde taak]. [Bron/ArXiv/Conferentie]. (Geciteerd als §170).

- Li, ... (2026). [Titel van de studie over runtime-controllers voor repository-navigatie en tokenverbruik]. [Bron/ArXiv/Conferentie]. (Geciteerd als §158).

- Tamoyan, ... (2026). [Titel van de studie over tokenverbruik in de discovery-fase vóór de eerste code-edit]. [Bron/ArXiv/Conferentie]. (Geciteerd als §173).

> **Opmerking voor indiening:** vervang de tijdelijke ... en [Titel] placeholders door de exacte auteursnamen, titels en arXiv/DOI-links uit je bronnenbestand, en verwijder de interne (§...) en (ADR ...) verwijzingen indien het Forms-sjabloon van HOGENT enkel lopende tekst zonder interne documentcodes verwacht).

## Pitch (60–75 seconden)

- **De pijn:** “AI-codeeragents die een bestaande codebase onderhouden, verbruiken ongeveer de helft van hun interactie en meer dan 320.000 tokens aan het zoeken naar code vóór ze één edit doen.”

- **Het gat:** “Bestaande studies bundelen meerdere zoektechnieken in één index of vergelijken verschillende agentopstellingen met elkaar. Daardoor weten we niet hoe de eigenschappen van de onderliggende indexlaag zelf — zoals exacte versus benaderende matching en granulariteit — het tokenverbruik sturen.”

- **De opzet:** “Ik laat één agent en één model op dezelfde taken draaien over vier geïsoleerde armen met een gelijke uitvoervorm: geen zoektool, live grep, een lokale exact/regex-index en een benaderende vector-index. Ik meet de runtime-tokens per geslaagde taak, de slaagkansband en rapporteer de offline opbouwkost van elke index apart.”

- **De waarde:** “Zo krijg je een helder beslissingskader voor welke indexlaag loont per projectvorm.”

## Twee keuzes waar alles op rust

Als je nu de definitieve tekst in je onderzoeksvoorstel en pitch vastlegt, zijn dit de twee keuzes waar alles op rust:

### Exact/regex (Zoekt, ADR 0002/0006) vs. SCIP (vijfde laag)

- Blijf je bij Zoekt (trigram-gebaseerde exact/regex-index), dan blijf je 100% binnen ADR 0006 en houd je je as zuiver op geen index → live line-by-line grep → voorgebouwde trigram-index (Zoekt) → benaderende vector-index. Je test dan exact het effect van indexstructuur en voorbereiding bij gelijke uitvoervorm, zonder een compiler-laag binnen te halen.

- Wil je SCIP erbij als symboollaag (definities en referenties), maak er dan expliciet een 5e arm van (onder voorbehoud van een ADR-herziening met je promotor) of vervang Zoekt pas nadat dat als ADR is vastgelegd.

### In-box Zoekt vs. eigen index

- Met in-box Zoekt isoleer je de architecturale eigenschap van de indexlaag (trigram-lookup vs. live grep vs. vector) zonder dat de kwaliteit van je eigen index-implementatie de meting vertroebelt:
