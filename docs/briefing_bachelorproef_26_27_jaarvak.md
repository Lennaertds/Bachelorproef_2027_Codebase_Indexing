# Bachelorproef 26-27: Briefing BP als jaarvak, verdediging EP2
*HOGENT - Toegepaste Informatica*

---

## 1. Hoe begin je eraan?

### Stap 1: Documentatie bestuderen
Bestudeer de tijdslijn en lees de BP-richtlijnen (*Bachelorproef Toegepaste Informatica Richtlijnen - Academiejaar 2026-2027*). Ook deze briefing is een must. De syllabus van *Research Methods (IT & taal)* is ook beschikbaar.
* **Locatie:** `Orion > Inhoud > Algemeen` en `Orion > Inhoud > BP als jaarvak`

### Stap 2: Begrijp wat gevraagd wordt (#toegepast onderzoek binnen IT)

| Kenmerk | Wetenschappelijk onderzoek | Toegepast onderzoek (BP) |
| :--- | :--- | :--- |
| **Doel** | Uitbreiden algemene kennis | Oplossen van concrete vragen en problemen |
| **Resultaat** | Universele principes, algemene theorieën en nieuwe inzichten. Aanbevelingen, maar geen concrete antwoorden of oplossingen (*"het hangt af van de specifieke situatie"*). | In de praktijk toepasbare kennis. Concrete antwoorden op specifieke problemen (*"dit is de beste oplossing in deze specifieke situatie"*). |

**Proces van toegepast onderzoek:**
1. **Er is een probleem!** (bv. App X werkt niet op device D / crasht steeds / is niet compatibel / is traag / ...)
2. **Analyseren:** Wat is het probleem specifiek? Welke informatie is relevant? Hoe kan ik het mogelijk oplossen? Welke technologieën zijn beschikbaar? Wat zijn de specifieke kenmerken en vereisten? Zijn er soortgelijke apps waarvoor aanpassingen reeds gedaan werden?
3. **Concrete oplossing!** (bv. Deze aanpassingen zijn nodig om X op D te laten werken. Demo: X werkt op D! Succescriteria? Getest?)
4. **Communiceren** over probleem, oplossing en over waarom en hoe.

**Verschil met projecten en stage:**
* **Projecten en stage (Uitvoerend):** Anderen identificeren het probleem en de gewenste/mogelijke oplossing voor jou. Jouw taak = opdracht uitvoeren op basis van IT-kennis en -vaardigheden.
* **Research Methods en bachelorproef (Vragend, analyserend, kritisch, objectief):**
  * Zelf probleem identificeren.
  * Zelf vragen stellen om het probleem beter te begrijpen en te beschrijven.
  * Zelf een geschikte oplossing zoeken. Deze daarna technisch uitwerken en testen.
  * Kunnen motiveren waarom de oplossing de meest geschikte is.

### Stap 3: LaTeX-sjabloon ophalen
Ga naar de GitHub-repository met het LaTeX-sjabloon voor het bachelorproefvoorstel en de bachelorproef:
* **URL:** https://github.com/HoGentTIN/latex-hogent-bachproef
* Maak een eigen (!) repo aan (`git init`).
* **Tip:** Lees ook de tips die via de commentaren in het sjabloon gegeven worden over werken met LaTeX, het structureren van je werk in hoofdstukken en subhoofdstukken, of soms ook de inhoud.

#### Structuur & Tips uit het LaTeX-sjabloon
* **Inhoud, lijst figuren, ...:**
  * Gebruik altijd een korte beschrijving voor de lijst van figuren: `\caption[short description]{elaborate description}`.
  * Voor tabellen of broncode: uncomment `\listoftables` en/of `\listoflistings`.
  * Voor een lijst van afkortingen of termen: gebruik bv. de `glossaries` package.
* **Kern (`\mainmatter{}`):**
  * `\input{inleiding}`
  * `\input{standvanzaken}`
  * `\input{methodologie}`
  * Eigen hoofdstukken die de "corpus" van je bachelorproef vormen (bv. hoofdstuk 4: resultaten, of per fase een apart hoofdstuk).
  * `\input{conclusie}`
* **Belangrijk bij Methodologie (`methodologie.tex`):**
  * Geef een korte toelichting over hoe je te werk bent gegaan (fasen, doelstelling, deliverables, onderzoeksmethoden en verantwoording).
  * **LET OP:** Het is uitdrukkelijk **NIET** de bedoeling dat je het grootste deel van de corpus van je bachelorproef in dit hoofdstuk verwerkt! Dit hoofdstuk is eerder een kort overzicht van je plan van aanpak. Maak voor elke fase (behalve het literatuuronderzoek) een **NIEUW HOOFDSTUK** aan.

### Stap 4: Leg je onderwerp vast
Er zijn 2 mogelijkheden voor reguliere studenten:
1. **Je werkt verder met je voorstel van Research Methods:**
   * Hou rekening met de gegeven feedback! Vaak is verder afbakenen en concretiseren nog nodig.
2. **Je werkt een nieuw onderzoeksvoorstel uit:**
   * Identificeer een concreet probleem uit het werkveld.
   * Ga na of het probleem nog niet eerder opgelost werd en er wel degelijk een probleem is dat een oplossing vraagt.
   * Formuleer een bijhorende hoofdonderzoeksvraag en deelvragen die betrekking hebben op het probleem en een mogelijke oplossing. Baseer je op degelijke bronnen.
   * *Tips:* Laat je inspireren door je stage(bedrijf), netwerk, ... Denk ook aan het snijvlak tussen IT en andere domeinen!

**Wat als je de BP moet hernemen?**
> **! Let op:** Je moet het volledige proces opnieuw doorlopen! Deadlines van dit AJ gelden. Alle deliverables moeten ingediend worden.
* **Indien finale BP niet ingediend of niet afgewerkt:** Werk verder op basis van je goedgekeurde (ontvankelijke) voorstel van vorig jaar.
* **Indien ingediend, maar niet geslaagd:** Verwerk de feedback grondig en zorg voor een duidelijke verbetering van de werkpunten. De wijzigingen moet je kort opsommen en toelichten in een **extra bijlage** wanneer je de BP finaal indient!
* **Nieuw onderwerp:** Je mag ook met een volledig nieuw onderwerp aan de slag.

### Stap 5: Indienen en bespreken onderzoeksidee
Eens je een onderwerp hebt:
1. **Dien je onderzoeksidee in via een formulier:** Bevat probleembeschrijving, bron die nood aan onderzoek staaft, hoofdonderzoeksvraag, deelvragen probleem, deelvragen oplossing, kwalitatieve bronnen relevant voor probleem en mogelijke oplossing. Op basis van je inzending wordt een promotor toegewezen.
2. **Licht je onderzoeksidee mondeling toe** aan (bespreek het met) je toegewezen promotor (kort & bondig) en beantwoord eventuele vragen. Noteer eventuele feedback schriftelijk en verwerk die achteraf.
3. **Schrijf een onderzoeksvoorstel uit** volgens het meegegeven LaTeX-sjabloon dat je indient via Orion (bevat literatuurstudie en voorstel methodologie, verwachte resultaten, verwachte conclusie).

---

## 2. Begeleiding & Slaagkansen

### Promotor
* **Wie:** Een lector van de opleiding (niet noodzakelijk expert in het vakdomein van de BP).
* **Toewijzing:** Lijst met voorstellen wordt gedeeld met collega's; lectoren kiezen onderwerpen die ze willen begeleiden. De lector van wie je feedback krijgt, is je promotor. *Je kiest niet zelf.*
* **Rol (zie BP-richtlijnen sectie 2.2):**
  * Observeert en begeleidt het onderzoeksproces.
  * Gaat na of je zelf eigenaar bent van je werk, de materie beheerst, het domein door en door kent, kritisch benadert en gemaakte keuzes onderbouwt.
  * Evalueert het voorstel op ontvankelijkheid en is eindverantwoordelijke voor toekenning van de punten.

### Co-promotor
* **Wie:** Vaak (maar niet noodzakelijk) iemand van je stagebedrijf.
* **Rol (zie BP-richtlijnen sectie 2.3):**
  * Expert in het vakdomein; staat je inhoudelijk bij.
  * Op vrijwillige basis (vormt je BP-onderzoek een meerwaarde?).
  * Ondertekent de intentieverklaring (opladen op Orion).

### Slaagkansen (Cijfers)
* **Bron onderwerp:** 57% Eigen onderwerp vs. 43% Stagebedrijf.
* **Slaagkansen onderwerp aangereikt door stagebedrijf:** 85% geslaagd / 15% niet geslaagd.
* **Slaagkansen eigen onderwerp:** 84% geslaagd / 16% niet geslaagd.

---

## 3. Tijdslijn en To-Do's per mijlpaal

* **Combinatie Stage en BP:** Per werkweek heb je **4 dagen stage** en **1 vaste BP-dag**.
* **Algemeen:** Alle schriftelijke deliverables gaan via Orion (en sommige via bijkomende tools). Tussen deadlines neem je zelf het initiatief voor contactmomenten.

### Lesweek 3
* Doornemen richtlijnen en tijdslijn BP.
* Infosessie bijwonen.
* Nagaan of je een bachelorproefovereenkomst moet afsluiten (zie BP-richtlijnen).

### 12/11/2026: Indienen onderzoeksidee (via formulier)
Verwacht wordt:
* Probleembeschrijving van een concreet probleem; nood aan onderzoek staven met een kwalitatieve bron.
* Hoofdonderzoeksvraag (geformuleerd als vraag).
* Deelvragen die helpen het probleem beter te begrijpen en de context in kaart te brengen.
* Deelvragen die je dichter brengen bij een mogelijke oplossing.
* Minstens 2 kwalitatieve bronnen voor het probleem en 2 voor de oplossing.

### 18/11/2026 - 27/11/2026: Mondelinge bespreking met promotor
* Licht je onderzoeksidee toe; toon aan dat je goed weet wat je wil doen en welke inzichten relevant zijn.
* Beantwoord vragen van je promotor.
* Noteer zelf (schriftelijk) de feedback en verwerk deze achteraf in je schriftelijke voorstel.

### 11/12/2026: Schriftelijk onderzoeksvoorstel indienen
* Uitgeschreven voorstel volgens het **LaTeX-sjabloon**.
* Indienen via `Orion > BP als jaarvak > BP-voorstel`.
* Feedback uit de mondelinge bespreking is hierin verwerkt.
* Ontvankelijkheidscriteria zijn gecontroleerd.

### 14/12/2026 - 08/01/2027: Promotor toetst op ontvankelijkheid
* **Ontvankelijk:** Super, je kan verder met de BP.
* **Ontvankelijk onder voorwaarden:** Voldoende. Je kan verder, maar moet rekening houden met de aandachtspunten en deze verder verbeteren.
* **Niet ontvankelijk:** Voldoet niet aan de minimumcriteria. Herwerk dit voorstel op basis van de feedback!

#### Checklist Ontvankelijkheid Voorstel
* **Onderwerp (IT):**
  * Vertrekpunt is een concreet, specifiek probleem dat met naam benoemd wordt.
  * Expliciete hoofdonderzoeksvraag als open vraag (geen ja/nee-vraag, geen opzoekvraag).
  * Open en specifieke deelvragen voor zowel probleemdomein als oplossingsdomein.
* **Onderzoekend luik (IT):** Duidelijke onderzoekende component (geen loutere toepassing, geen stageopdracht).
* **Technische component (IT):** Duidelijke praktische/technische component (bv. uitwerken PoC), niet louter theoretisch.
* **Haalbaarheid (IT):** Voorstel is SMART (Specific, Measurable, Achievable, Realistic/Relevant, Time-bound).
* **Methodologie (IT):** Stappenplan bevat onderzoeksmethoden om deelvragen van zowel probleem- als oplossingsdomein te beantwoorden.
* **Bronnen:** Terugvindbare bronnen die de **CRAAP-test** doorstaan (Current, Relevant, Accurate, Authoritative, Purpose). Kwalitatieve bronnen opgenomen in de literatuurstudie voor zowel probleem- als oplossingsdomein.
* **Abstract (Taal):** Bevat: (1) inleiding algemeen thema/uitdaging, (2) concrete schets specifiek probleem, (3) hoofdonderzoeksvraag, (4) algemene beschrijving methodologie (2-3 zinnen), (5) verwachte (geen verzonnen!) resultaten, (6) verwachte conclusie.
* **Taalgebruik (Taal):** Verzorgd (formeel, nagenoeg spel- en tikfoutenvrij, goed gevormde zinnen).
* **Lay-out (Vorm):** Gebruik van het LaTeX-sjabloon.
* **Co-promotor:** Er is een co-promotor.

### Tijdens EP1 & Deadline 22/01/2027
* Feedback verwerken na afspraak met promotor.
* **22/01/2027 (Uiterste deadline):**
  * Verbeterd voorstel (minstens *ontvankelijk onder voorwaarden*) opladen via `Orion > BP als jaarvak > Finaal BP-voorstel`.
  * Ondertekende **intentieverklaring** van co-promotor opladen via Orion.
  * Indien van toepassing: **bachelorproefovereenkomst** ingevuld en opgeladen op Orion.
  * *Let op:* Is je voorstel op 22/01 niet minstens 'ontvankelijk onder voorwaarden', dan kan je niet verder in 1e zittijd en word je doorverwezen naar 2e zittijd.

### 01/03/2027: Indienen draft BP
* PDF-versie van LaTeX-sjabloon BP op Orion met:
  * Uitgeschreven inleiding (probleem, OV + deelvragen, doelstellingen).
  * Degelijk uitgewerkte literatuurstudie (incl. bronverwijzingen).
  * Geüpdatet stappenplan methodologie (op basis van nieuwe inzichten uit literatuurstudie).
  * Referentielijst.

### 01/03/2027 - 19/03/2027: Mondelinge toelichting aan promotor
* Licht toe welke inzichten je geselecteerd hebt uit de vakliteratuur (voor probleem en oplossing), waarom ze relevant zijn en hoe ze bijdragen.
* Licht je werkwijze toe en beantwoord vragen.
* Noteer feedback en verwerk deze zelfstandig.

### 03/05/2027: Indienen finale draft BP
* PDF-versie van de BP die **zo goed als volledig** is.
* Wanneer onderdelen ontbreken (bv. ontbrekende hoofdstukken, geen resultaten, geen bibliografie) is de draftversie niet ontvankelijk.

### 28/05/2027: Definitief indienen BP
* PDF-versie van je BP opladen op **Orion**.
* BP opladen via de **bachelorproefapplicatie**.
* Invullen **formulier extra informatie BP**.

### Tijdens EP2: Verdediging
* Nodig je co-promotor uit (in samenspraak met promotor).
* Pitch je onderzoek a.d.h.v. een degelijke **onderzoeksposter** + **ondersteunende slides** (extra slides rond resultaten, discussie) en/of **demo** van je technische uitwerking.
* Verdedig je werkwijze en gemaakte keuzes, en beantwoord kritische vragen van de jury grondig maar bondig.

---

## 4. Evaluatie & Taal

### Evaluatie a.d.h.v. 4 categorieën
1. **Inhoud:** Onderwerp, *related work* (literatuurstudie), werkwijze (methodologie), technische uitwerking.
2. **Ownership & kritische verwerking:** Kennis van onderzoeksdomein, kennis van eigen onderwerp en uitwerking, onderbouwing werkwijze en technische uitwerking, kadering resultaten binnen bredere context (onderzoeksdomein, maatschappij).
3. **Proces:** Verwerking feedback, contactmomenten, initiatief.
4. **Vorm:** Taalgebruik, lay-out, gebruik LaTeX.

### De taal van de BP
* **Nauwkeurig:** Concreet, specifiek, precies. *(Valkuilen: vage/algemene woorden en twijfelwoorden).*
* **Formeel:** Objectief, neutraal, correct, schrijftaal. *(Valkuilen: persoonlijk/subjectief taalgebruik, spreektaal, tussentaal, spel- en tikfouten).*
* **Helder en vlot leesbaar:** *(Valkuilen: omslachtige zinnen, kettingzinnen, staccato-effect door te korte zinnen, dubbelzinnige verwijzingen, dubbele negatie, te veel passieve zinnen).*
* **Samenhangend (cohesie):** Strakke interne structuur. *(Valkuilen: gebrek aan signaal- en verwijswoorden, letterlijke herhaling, te weinig of te veel alinea's).*
* **Hulpmiddelen:** `woordenlijst.org`, `schrijfassistent.be`, LLM's, *Scoren met je scriptie* (Leen Pollefliet), `Scribblr.nl` (vermijd 'ik', 'wij', en schrijf nooit 'jij'!).

---

## 5. FAQ (Veelgestelde Vragen)

* **Wat kan je vinden op Orion?**
  BP-richtlijnen, tijdslijn, syllabus Research Methods, evaluatierubric, beoordelingschecklist ontvankelijkheid, documenten (bachelorproefovereenkomst, intentieverklaring co-promotor, formulier vertrouwelijkheid) en aankondigingen.
* **Mag ik AI-tools gebruiken?**
  Ja, maar enkel als hulpmiddel (inspiratie, zoeken/verwerken van inzichten, structureren, spellingcontrole, LaTeX-hulp). Jij blijft de auteur en moet aantonen dat je de materie beheerst, keuzes kunt motiveren en je werk kunt verdedigen. *(Zie BP-richtlijnen 1.4).*
* **Moet LaTeX gebruikt worden?**
  Ja, verplicht (conform de voorziene template). Het is niet toegelaten wijzigingen aan te brengen aan de vormgeving (voorblad, paragraafstijl, bibliografiestijl...). *(Zie BP-richtlijnen 7.3).*
* **Mag de BP in het Engels?**
  Enkel na motivatie en goedkeuring door de BP-coördinator.
* **Kan ik uitstel krijgen?**
  Neen. Enkel bij uitzonderlijke omstandigheden via schriftelijke vraag met motivatie aan het opleidingshoofd (`thomas.desmedt@hogent.be`) met de BP-coördinator in cc (`bachelorproef.TI@hogent.be`).
* **Moet ik een co-promotor hebben?**
  Ja, dit is een van de ontvankelijkheidscriteria.
* **Kan ik de BP in 2de zittijd afleggen (verdedigen in EP3)?**
  * *Wel een ontvankelijk voorstel in 1e zittijd, maar BP niet afgewerkt:* Ja, je kan indienen in 2e zittijd met hetzelfde voorstel.
  * *Voorstel ingediend, maar niet ontvankelijk:* Je moet het voorstel tegen midden mei opnieuw indienen ter beoordeling.
  * *Geen voorstel ingediend tijdens het semester:* Je dient een voorstel in tegen midden mei ter beoordeling door een toegewezen promotor.
* **Moet de BP afgedrukt worden?**
  Neen.
* **Wat als de BP niet gepubliceerd mag worden?**
  Stuur het *Formulier vertrouwelijkheid BP* (op Orion) naar `sofie.moreau@hogent.be` met BP-coördinator en promotor in cc.
* **Kan ik zelf een promotor kiezen?**
  Neen, maar je mag een lector contacteren en proberen warm maken voor jouw voorstel.
* **Hoe lang moet het onderzoeksvoorstel zijn?**
  Meestal zijn **3 tot 5 pagina's** voldoende (incl. referentielijst en figuren/tabellen). Voorbeelden vind je op `bib.hogent.be` (verfijn op `type=eindwerk`, het voorstel zit in de bijlage).
* **Hoe stel ik een goede onderzoeksvraag op?**
  Vertrek vanuit een specifiek probleem uit het werkveld/concrete casus. Deel complexe vragen op in meetbare deelvragen (voor probleem- en oplossingsdomein) en pas het **SMART-principe** toe (Specifiek, Meetbaar, Acceptabel, Realistisch, Tijdsgebonden).
* **Is de plagiaatcontrole beschikbaar voor studenten?**
  Neen.
* **Hoe lang moet de uiteindelijke BP zijn?**
  Zachte ondergrens: **minstens 10.000 woorden** (zie richtlijnen 7.3). Veel belangrijker is dat alle onderdelen voldoende uitgewerkt en inhoudelijk solide zijn.
* **Vragen over figuren/tabellen in LaTeX?**
  Raadpleeg de syllabus *Research Methods (IT-component)*. *(Let op: co-auteur Thomas Aelbrecht werkt niet langer bij HOGENT, contacteer hem niet).*
* **Wat wordt verwacht van de poster?**
  Weerspiegelt de 'highlights' van je BP. Er staat een template op GitHub, maar deze is niet verplicht (laat je creativiteit de vrije loop). Hier is na het indienen van de BP nog voldoende tijd voor.