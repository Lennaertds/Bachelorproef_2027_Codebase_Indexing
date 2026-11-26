# Ontwerp en evaluatie van een modulaire index- en zoeklaag voor local-first AI-codeeragents: impact van indexeigenschappen en opbouwkost op het tokenverbruik

## 1. Probleembeschrijving en casus

AI-codeeragents verbruiken bij onderhoudstaken het grootste deel van hun tokens niet aan het schrijven van code, maar aan het zoeken naar de juiste bestanden en functies. Uit metingen van Tamoyan et al. (2026) blijkt dat ongeveer de helft van de interactie en meer dan 320.000 tokens worden verbruikt vóór de eerste codewijziging plaatsvindt. In local-first codeeromgevingen met eigen API-sleutels (BYOK) zoals mijn open-source project *Cardine* vertaalt die zoek-overhead zich direct in hoge API-kosten en wachttijden.

Bestaande aanpakken lossen dit niet eenduidig op. Li et al. (2026) tonen aan dat een statische repository-kaart het tokenverbruik op het ene project verlaagt, maar op het andere net verhoogt. Zij vangen dat op met een runtime-controller, maar onderzoeken niet welke onderliggende indexlaag achter het zoeken zit. Ook in studies naar codebase-indexering blijven index- en zoeklagen onvoldoende gescheiden. Bhola et al. (2026) zetten een structurele index aan en uit binnen één agentopstelling en zien de kost per geslaagde taak dalen, maar hun index bundelt tekstueel zoeken, embeddings en een call-graph in één geheel, terwijl ze hun grep-vergelijking op een andere agentopstelling draaien. Bellam (2026) vergelijkt grep, embeddings en codegrafen enkel op lokalisatie-accuraatheid, zonder het volledige tokenverbruik per geslaagde taak mee te rekenen.

Voor ontwikkelaars en toolbouwers ontbreken daardoor twee zaken: een modulaire zoekarchitectuur waarin verschillende indexbackends onder één uniforme interface draaien, en harde cijfers over welke indexlaag onder de streep de laagste tokenrekening oplevert per projectvorm.

## 2. Doelstelling

In deze bachelorproef ontwerp, bouw en evalueer ik een werkende Proof of Concept binnen mijn local-first AI-codeeragent **Cardine**, voortbouwend op bestaande zoek- en indexeringstools waaronder Jarvis en Zoekt. De PoC integreert vier afzonderlijke zoek- en indexconfiguraties: geen zoektool, live shell grep, een lokale exact/regex-index en een benaderende vector-index onder één uniforme tool-interface en meet hun gedrag door met een geïntegreerde token- en cache-logger.

Op basis van experimenten op twee uiteenlopende projectvormen levert dit onderzoek twee concrete resultaten op:

* **Een werkende PoC-module:** een modulaire zoekengine met uitwisselbare indexbackends en een ingebouwde token- en cache-logger.
* **Een beslissingskader:** concrete richtlijnen waarmee ontwikkelaars per projecttype bepalen welke indexlaag het meest rendabel is, rekening houdend met zowel het runtime-tokenverbruik en de slaagkans als de offline opbouwkost van de index.

## 3. Hoofdonderzoeksvraag

Hoe kan een modulaire index- en zoeklaag voor een local-first AI-codeeragent worden ontworpen en geïmplementeerd zodat verschillende indexconfiguraties: geen zoektool, live shell grep, een lokale exact/regex-index en een benaderende vector-index onder een uniforme uitvoervorm inzetbaar zijn, en in welke mate bepalen hun indexeigenschappen en offline opbouwkost het runtime-tokenverbruik en de slaagkans over twee contrasterende projectvormen?

## 4. Deelvragen probleemdomein

1. Hoe verdelen de runtime-tokens zich bij een onderhoudstaak zonder zoektool (de nulmeting) over systeemprompt, gespreksgeschiedenis, zoekuitvoer, `file_reads` en de uiteindelijke codewijziging?
2. Welke patronen in ongestructureerd zoeken gaan gepaard met de grootste token-overhead in de toolcall-logs: het aantal toolcalls, de omvang van de zoekuitvoer, of het moeten openen van volledige bestanden via `file_reads`?

## 5. Deelvragen oplossingsdomein

1. **Architectuur en PoC-ontwerp:** Hoe moeten de zoekinterface (`Jarvis`) en het gestandaardiseerde uitvoerformaat worden opgebouwd om de vier indexconfiguraties geïsoleerd en uitwisselbaar te laten werken binnen één agentopstelling?
2. **Runtime-verbruik:** Hoe verschilt het runtime-tokenverbruik per geslaagde onderhoudstaak tussen de vier zoek- en indexconfiguraties op twee contrasterende projectvormen?
3. **Effect van indexeigenschappen:** Welke invloed hebben de eigenschappen van de onderliggende indexlaag (granulariteit, determinisme tegenover benadering, en het type datastructuur) op de verhouding tussen zoek-tokens, `file_read`-tokens en de prompt-cache hit-rate?
4. **Slaagkans:** Blijft de slaagkans van de lokale exact/regex-index en de benaderende vector-index binnen een aanvaardbare marge ten opzichte van live shell grep?
5. **Offline opbouwkost:** Hoe weegt de offline opbouw- en onderhoudskost van elke indexconfiguratie (rekentijd, schijfopslag en embedding-calls, afzonderlijk gerapporteerd) op tegen de bespaarde runtime-tokens op beide projectvormen?

## 6. Onderzoeksmethode en aanpak

Het onderzoek combineert de bouw van een werkende softwarecomponent met een gecontroleerde, kwantitatieve evaluatie:

1. **Vereistenanalyse en architectuurontwerp:** Definiëren van de abstractielaag tussen de agent-harness (`dsh`) en de zoeklaag (`Jarvis`), inclusief een uniform uitvoerformaat zodat elk zoekresultaat op dezelfde manier bij het taalmodel terechtkomt.
2. **Ontwikkeling van de Proof of Concept (`Jarvis` + meetinstrumentatie):** Bouwen van de modulaire zoekservice met vier pluggable backends (geen zoektool, live shell grep, een lokale trigram-index via Zoekt, en een vector-index), gekoppeld aan een tokenlogger (per toolcall en cache-hit rate) en een profiler voor de offline bouwtijd, opslag en embedding-calls.
3. **Pilotstudie:** Validatie van de volledige PoC-pipeline op één publieke repository met twee onderhoudstaken over alle vier de lagen, inclusief geautomatiseerde testvalidatie (`pytest` of `cargo test`) en loop-limieten.
4. **Evaluatie en analyse:** Uitvoeren van de volledige benchmark op twee publieke open-source repositories met contrasterende schaal en structuur (klein/monolithisch tegenover groot/modulair), met drie runs per taak-laag-combinatie op één vast taalmodel (DeepSeek). Op basis van deze data volgt een concreet beslissingskader voor *Cardine* en vergelijkbare local-first agents.

## 7. Bronnenlijst

- Bellam, S. (2026). *How do small coding agents use code graphs and embeddings?* [Paper]. arXiv. https://arxiv.org/abs/2610.33958
- Bhola, I. (2026). *Code isn’t memory: A structural codebase index inside a coding agent* [Paper].
- *Embeddings vs. Grep: Rethinking the dense advantage in code search* (2026). [Paper]. arXiv. https://arxiv.org/abs/2611.20455
- Li, A. J. (2026). *TokenEconomizer: Experience-driven black-box cost control for coding agents* [Paper]. arXiv. https://arxiv.org/abs/2610.22732
- Tamoyan, H. (2026). *SHERLOC: Structured diagnostic localization for code repair agents* [Paper]. arXiv. https://arxiv.org/abs/2606.24820
