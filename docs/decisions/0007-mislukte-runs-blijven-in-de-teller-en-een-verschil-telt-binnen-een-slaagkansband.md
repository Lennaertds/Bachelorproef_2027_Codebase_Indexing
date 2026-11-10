# 0007 — Mislukte runs blijven in de teller en een verschil telt binnen een slaagkansband

- **Status:** aanvaard
- **Datum:** 2026-11-09
- **Raakt:** [ADR 0002](0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md), [RESEARCH.md](../research/RESEARCH.md), [voorstel.md](../work/specs/voorstel.md)

## Samenvatting

In de context van de hoofdmeter, geconfronteerd met een vraag die een daling veronderstelt en met een slaagkans die op drie runs te hard “niet dalen” eist, kozen we voor een verschilmeting waarbij alle tokens in de teller blijven en een lagere rekening alleen telt binnen een slaagkansband, en tegen een eis dat de laag zonder zoektool even vaak slaagt als de index, om een bachelorresultaat toe te laten waarin een laag duurder uitvalt, en we aanvaarden dat de band pas na een pilot een getal krijgt.

## Context

Li et al. (2026, §158) zagen een vaste zoekhulp de rekening de ene repository verlagen en de andere verhogen. Alleen gelukte runs middelen maakt een laag goedkoop zodra ze de dure taken laat mislukken. Drie herhalingen schommelen. De API levert een prompt-totaal en een completion-totaal; de vijf onderdelen bestaan alleen als de harness elk stuk logt vóór de call. Yang et al. (2024, §19) maten al het effect van de vorm van de zoekuitvoer. Bhola et al. (2026, §170) laten open of hun winst aan wijzigingen over meerdere bestanden hangt. 144 runs zijn een casus, geen steekproef van alle software.

## Besluit

Tokenverbruik per geslaagde taak is de som van alle tokens van het redeneermodel in de lus, over alle runs op die taak, gedeeld door het aantal runs dat de tests haalt. Mislukte runs blijven in de teller. Bij nul geslaagde runs rapporteer je het tokentotaal en nul geslaagd, en vul je geen kostengetal in. De bouw van een index, exact of embedding, gebeurt één keer per repo vóór de runs en telt in geen arm mee. Embedding-calls log je apart.

De hoofdvraag meet in welke mate het tokenverbruik per geslaagde taak verschilt tussen de vier lagen. Een verschil telt als de eigen index of de embeddinglaag goedkoper is dan live grep, terwijl de slaagkans in dezelfde band blijft als live grep. Die band krijgt een getal na de pilot. De laag zonder zoektool is de vloer en valt buiten die band.

De harness stelt elk bericht zelf samen. Elke laag geeft het model dezelfde velden met dezelfde lengtecap: pad, regel, fragment. Het embeddingmodel is bevroren: dezelfde gewichten op elke run. Dat gaat over het model, niet over de rekening. Het redeneermodel blijft één.

Lukt de uitsplitsing in de pilot niet, dan blijven de deelvragen over de verdeling en over welk onderdeel welke laag verschuift beperkt tot wat scheidbaar is. De hoofdvraag blijft op het totaal.

Het rooster van 144 runs is een casus. Per taak komen de vier lagen naast elkaar: mediaan, spreiding, en hoe vaak een run het maximum aantal toolcalls raakt. Dat maximum ligt vast. Een significantietoets over alle software beloven we niet. Of de volgorde op beide projectvormen dezelfde is, blijft een beschrijving.

De taken komen uit twee publieke repo’s die we niet zelf schreven, op een vastgelegde commit, met een bestaande testsuite. Binnen de zes taken per vorm zitten enkel-bestands- en meerbestands-wijzigingen. Dat is geen extra arm. De gouden patch en de falende test liggen vast vóór de eerste agentrun. Eerst een pilot: één repo, twee taken, vier lagen.

Repo’s, model, embedding-bibliotheek, timeout en het maximum aantal calls liggen vast vóór de eerste meetrun, en in het schriftelijk voorstel van 11 december. Het formulier van 12 november mag die namen nog open laten.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Alleen gelukte runs in het gemiddelde | Een laag oogt goedkoop door de dure taken te laten mislukken |
| “De slaagkans mag niet dalen” als harde eis | Drie runs schommelen. De vloer zonder zoektool hoeft de index niet te evenaren |
| Een hoofdvraag die een daling veronderstelt | Li et al. (2026) vonden beide richtingen. De proef mag op een stijging uitkomen |
| Zoekuitvoer waarvan de vorm per laag verschilt | Dat herhaalt de meting van Yang et al. (2024) |
| 144 runs als steekproef van alle software | Twee repo’s zijn een casus |

## Gevolgen

- **Makkelijker:** de hoofdvraag en deelvraag 5.1 meten hetzelfde, en een promotor ziet de berekening in het formulier.
- **Moeilijker of risico:** de band is leeg tot de pilot. Zonder logging van de vijf onderdelen vallen twee deelvragen terug op het totaal.
- **Te doen:** [voorstel.md](../work/specs/voorstel.md) en [RESEARCH.md](../research/RESEARCH.md) volgen dit besluit.
