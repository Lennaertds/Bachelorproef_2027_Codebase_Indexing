# Invloed van index- en zoeklagen op het tokenverbruik van AI-codeeragents bij software-onderhoud

## Probleem
* AI-agent die bestaand project onderhoudt gebruikt veel tokens voor code en bestanden te vinden vóór schrijven / aanpassen van code

## OV (Onderzoeksvraag)
> "In welke mate verschilt het runtime-tokenverbruik per geslaagde onderhoudstaak tussen 4 zoeklagen die elk één afzonderlijke indexconfiguratie gebruiken:
> - geen zoektool
> - live shell grep
> - lokale exact/regex-index: SCIP / (Zoekt)
> - benaderende vector-index (embedding)
> 
> elk met dezelfde uitvoervorm op 2 projectvormen en één model en hoe verhouden hun eigenschappen tot dat verbruik?"

## Probleemdomein
* Verdeling runtime-tokens per onderhoudstaak zonder zoektool over:
  * systeemprompts
  * gespreksgeschiedenis
  * zoekuitvoer
  * file-reads
  * codewijziging?
* Grootste tokenoverhead ongestructureerd zoeken toolcall logs:
  * `#` toolcalls
  * ruwe omvang zoekuitvoer
  * openen volledige bestanden

## Oplossingsdomein
* Verschil runtime-tokenverbruik per geslaagde taak over 4 zoek/indexconfigs
* Invloed eigenschappen onderliggende indexlaag op verhouding zoek-tokens en file-read-tokens
* Slaagkans lokale exact/regex-index en vector-index t.o.v. live shell grep
* Offline opbouw- en onderhoudskost elke indexconfig (rekentijd, opslag, embedding-calls) tot bespaarde runtime-tokens op beide projectvormen

---

## Methode
* 2 publieke repos / 2 projectvormen
* dsh + tokenlogger
  * ↳ tokens per toolcall
* Cache met cache hit-rate loggen
* 3 runs per taak per laag
* DeepSeek als model
  * `=` financieel haalbaar
* Eerst pilot (1 repo, 2 taken, alle lagen)

* **Geslaagde onderhoudstaak:**
  * `->` pytest of cargo test
  * `->` budget-/loop-limiet
* **Kwantificeren indexeigenschappen:**
  * granulariteit / return size
  * selectiviteit / ruis
    * ↳ precision/recall zoeklaag
  * vervolggedrag
    * file-reads per call / taak
* **Taakselectie / types:**
  * gelokaliseerde bugfixes
  * conceptuele / architecturale wijzigingen

## Cardine (= tokenoptimalisatie over het geheel)
* `->` **Lab:** Codeeromgeving: applicatie + infrastructuur
  * ↳ IDE shell
  * ↳ fs events
  * ↳ Agent UI
  * ↳ harness
  * ↳ tools
  * ↳ LLM
  * ↳ **Indexing** `->` nu Jarvis
  * ↳ **Structure** `->` *(verwijst door naar)* **Structure = projectstandaard**[cite: 8, 9]
