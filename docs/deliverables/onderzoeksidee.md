# Onderzoeksidee — plaktekst

Formulier **[BP 26-27 jaarvak] Onderzoeksidee**. Inleveren 12 november 2026.

Kopieer per veld alleen de tekst onder het kopje. Titels van papers staan hier zonder cursief, omdat Forms platte tekst is. Aanpak, afbakening en nog open namen horen bij het schriftelijk voorstel van 11 december en staan in [voorstel.md](../work/specs/voorstel.md).

## 1. Probleembeschrijving

AI-codeeragents die een bestaande codebase moeten onderhouden, besteden een groot deel van hun tokens aan discovery: het vinden van de bestanden die nodig zijn om de taak uit te voeren. Tamoyan et al. (2026) meten dat ongeveer de helft van de interactie en meer dan 320 000 tokens vóór de eerste edit zit.

Een kaart van de repository in de prompt of semantische navigatie die aan blijft staan, haalt die kost er niet betrouwbaar af. Li et al. (2026) zien de rekening op de ene repository dalen en op de andere stijgen. Hun antwoord is een controller die tijdens de run ingrijpt. Hoe de agent code opzoekt, vergelijken zij niet.

Die vergelijking is de open vraag. Dezelfde agent, dezelfde taak en alleen de manier van opzoeken verandert: geen zoektool, grep, een eigen exacte index of embedding search. Bhola et al. (2026) komen hier het dichtst bij. Binnen één en dezelfde agentopstelling stijgen lokalisatie en slaagkans, de kost per uitgevoerde taak verschilt niet significant en de kost per geslaagde taak ligt lager. Hun vergelijking met grep gebruikt een andere agentopstelling. Hun index is ook geen van die vier manieren apart: zoeken op betekenis, zoeken op de letterlijke tekst en een overzicht van welke functie welke aanroept staan tegelijk aan. Een uitsplitsing van de tokens zit er evenmin in.

## 2. Bronnen die de nood aan dit onderzoek staven

Tamoyan, H., Narenthiran, S., Arakelyan, E., Mezini, M., & Ginsburg, B. (2026). SHERLOC: Structured diagnostic localization for code repair agents. arXiv. https://doi.org/10.48550/arXiv.2606.24820. Ongeveer de helft van de interactie en meer dan 320 000 tokens zitten in lokalisatie vóór de edit

Li, A. J., Xu, W., Singh, C., Chen, Z., Inala, J. P., Siska, C., Tamersoy, A., Yu, B., Stoica, I., Galley, M., & Gao, J. (2026). TokenEconomizer: Experience-driven black-box cost control for coding agents. arXiv. https://doi.org/10.48550/arXiv.2610.22732. Een kaart in de prompt of semantische navigatie verlaagt de rekening op de ene repository en verhoogt ze op de andere. De paper antwoordt met een controller en vergelijkt de manieren van opzoeken niet

Bhola, I., Krishnan, A., Kurmala, S., & Mukunda NS. (2026). Code isn't memory: A structural codebase index inside a coding agent. arXiv. https://doi.org/10.48550/arXiv.2606.22417. Binnen één agentopstelling: hogere lokalisatie en slaagkans, kost per uitgevoerde taak niet significant, kost per geslaagde taak lager. De grep-vergelijking is een andere opstelling. De index bundelt meerdere zoekmanieren

Jimenez, C. E., Yang, J., Wettig, A., Yao, S., Pei, K., Press, O., & Narasimhan, K. (2024). SWE-bench: Can language models resolve real-world GitHub issues? In Proceedings of the 12th International Conference on Learning Representations. https://openreview.net/forum?id=VTF8yNQM66. De taak is een echt issue in een bestaande repository, afgesloten door tests

## 3. Hoofdonderzoeksvraag

In welke mate verschilt het tokenverbruik per geslaagde onderhoudstaak tussen vier zoeklagen (geen zoektools, grep via de shell, een lokale exact/regex-index, on-demand embedding search), op twee vaste projectvormen en één vast model?

## 4. Deelvragen probleemdomein

1. Hoe verdelen de tokens zich bij een onderhoudstaak zonder index over systeemprompt, geschiedenis, zoek-uitvoer, file-reads en de tekst van de wijziging?
2. Waar loopt het zoeken op: het aantal geopende bestanden, het aantal toolcalls of de omvang van wat elke call teruggeeft?

## 5. Deelvragen oplossingsdomein

1. Hoe verschilt het tokenverbruik per geslaagde taak tussen de vier zoeklagen?
2. Blijft de slaagkans van de eigen index en van embedding search in dezelfde band als live grep? De laag zonder zoektool is de vloer en valt buiten die band.
3. Welk token-onderdeel verschilt per laag en is die volgorde dezelfde op beide projectvormen? Dat blijft een beschrijving.

## 6. Bronnen bij het probleemdomein

Tamoyan, H., Narenthiran, S., Arakelyan, E., Mezini, M., & Ginsburg, B. (2026). SHERLOC: Structured diagnostic localization for code repair agents. arXiv. https://doi.org/10.48550/arXiv.2606.24820. Ongeveer de helft van de interactie en meer dan 320 000 tokens zitten in lokalisatie vóór de edit

Li, A. J., Xu, W., Singh, C., Chen, Z., Inala, J. P., Siska, C., Tamersoy, A., Yu, B., Stoica, I., Galley, M., & Gao, J. (2026). TokenEconomizer: Experience-driven black-box cost control for coding agents. arXiv. https://doi.org/10.48550/arXiv.2610.22732. Een kaart in de prompt of semantische navigatie verlaagt de rekening op de ene repository en verhoogt ze op de andere. De paper antwoordt met een controller en vergelijkt de manieren van opzoeken niet

Jimenez, C. E., Yang, J., Wettig, A., Yao, S., Pei, K., Press, O., & Narasimhan, K. (2024). SWE-bench: Can language models resolve real-world GitHub issues? In Proceedings of the 12th International Conference on Learning Representations. https://openreview.net/forum?id=VTF8yNQM66. De taak is een echt issue in een bestaande repository, afgesloten door tests

## 7. Bronnen bij het oplossingsdomein

Bhola, I., Krishnan, A., Kurmala, S., & Mukunda NS. (2026). Code isn't memory: A structural codebase index inside a coding agent. arXiv. https://doi.org/10.48550/arXiv.2606.22417. Binnen één agentopstelling: hogere lokalisatie en slaagkans, kost per uitgevoerde taak niet significant, kost per geslaagde taak lager. De grep-vergelijking is een andere opstelling. De index bundelt meerdere zoekmanieren

Bellam, S. (2026). How do small coding agents use code graphs and embeddings? A depth-stratified study of issue localization on SWE-bench Verified, with tool ablations, a 0.6B–32B scale curve, downstream repair, and linear probes of the repository graph. arXiv. https://doi.org/10.48550/arXiv.2610.33958. Grep, embeddings en een codegraaf, gemeten op lokalisatie. Geen tokens per geslaagde taak

Yang, J., Jimenez, C. E., Wettig, A., Lieret, K., Yao, S., Narasimhan, K., & Press, O. (2024). SWE-agent: Agent-computer interfaces enable automated software engineering. arXiv. https://doi.org/10.48550/arXiv.2405.15793. De vorm van de zoekuitvoer verandert slaagkans en kost. Geen exacte index als tool

## 8. Specialisatie waaronder het idee valt

Dropdown. Kies **AI & data engineer**. Wijkt de spelling in de lijst af, dan die spelling.
