# 0012 — Het voorstel wordt als PoC-first toegepast onderzoek gepresenteerd

- **Status:** voorgesteld
- **Datum:** 2026-11-30
- **Raakt:** `docs/research/RESEARCH.md`, `docs/work/specs/voorstel.md`, `docs/deliverables/eerste-voorstel-v1..v4.md`, `docs/decisions/0002*`, `docs/decisions/0007*`, `docs/decisions/0008*`

## Samenvatting

In de context van de promotorfeedback “niet concreet genoeg op de technische kant” en “probleem van tokens zodat je deze BP niet gaat kunnen uitwerken”, geconfronteerd met een voorstel dat als een factorieel benchmark-experiment (mini-masterproef) leest, kozen we voor een PoC-first, toegepast-onderzoek-presentatie met de pluggable zoektool als middelpunt en een beperkte, haalbare validatie, en tegen een 144-run-studie als de kern van de thesis, om te voldoen aan de briefing “toegepast onderzoek: X werkt op D, succescriteria, getest”, en we aanvaarden dat de algemeenheid van het resultaat kleiner is en uitdrukkelijk beperkt blijft tot de situatie van Cardine op twee repositoryvormen.

## Context

De briefing `Briefing.BP-jaar-2627` zet toegepast tegenover wetenschappelijk onderzoek: toegepast geeft een concreet antwoord op een specifiek probleem en een demo, waar wetenschappelijk universele principes en “het hangt af van de specifieke situatie” oplevert. De ontvankelijkheidscriteria eisen een duidelijke technische component (PoC, niet louter theoretisch) en haalbaarheid (SMART). v1–v3 lezen als een factorieel experiment: vier zoeklagen als factor, twee projectvormen als variabele, “144 runs, mediaan, spreiding” als kernresultaat. Daaruit volgen beide promotor-klachten: het artefact is alleen dataverzamelaar (niet concreet technisch) en het meetwerk is tijden budgetzwaar (tokenzorg), waardoor de BP in een semester met één BP-dag per week onafwerkt kan blijven. De vier zoeklagen, het jarvis-aan/uit-vraagstuk en de tokenverdeling per onderdeel blijven waardevol en worden behouden, maar als ontwerp- en validatiekenmerk van de PoC, niet als statistische claim.

## Besluit

We presenteren het voorstel als PoC-first toegepast onderzoek en schrijven v4 dienovereenkomstig uit:

- **De PoC is het middelpunt:** één pluggable zoektool in de harness van Cardine met vier uitwisselbare backends (geen zoekhulp, live grep, exacte trigram-index, on-demand vectorsearch) achter één uniforme uitvoervorm en een verifieerbare tokenlogger. Demo: de agent voert een echte onderhoudstaak uit op twee publieke repositories met zichtbare tokenrekening per onderdeel.
- **De vier zoeklagen, het jarvis-vraagstuk en de tokenverdeling blijven** als validatiekenmerk en als basis voor het keuzeadvies voor Cardine.
- **De validatie blijft beperkt en haalbaar:** pilot eerst (één repo, twee taken, vier backends), daarna de meetronde op twee repositories met zes taken en drie runs per combinatie, met concurrent-expliciete token-plafonds. De 144 runs zijn een uitvoeringsamplitude, geen leidend resultaat.
- **De tokenzorg wordt met echte prijzen beantwoord** (uit `make which-model`, 2026-11-30): het werkmodel is DeepSeek V4-Flash-0731; de zwaarste case van het volledige rooster blijft binnen enkele tientallen dollars.
- **De conclusie is een concreet advies voor Cardine** over welke backend in zijn situatie per projectvorm het goedkoopst werkt, niet een universeel principe.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| v3 houden en alleen technischer uitwerken | Blijft een factorieel benchmarkvoorstel; de promotor-klachten over prioriteit en tokenzorg blijven bestaan |
| Alleen een PoC bouwen zonder vergelijking | Verliest de onderzoekscomponent (ontvankelijkheidseis: onderzoekend luik) en de vier zoeklagen die nog niet naast elkaar vergeleken zijn |
| Volledig meetrooster als kernresultaat behouden | Tijd- en budgetzwaar; geen toegepast-antwoordvorm voor de briefing |

## Gevolgen

- **Makkelijker:** een werkend artefact en demo lopen vooraan in het gesprek; de tokenzorg is met concrete cijfers ontkracht; het voorstel wordt SMART en binnen één semester haalbaar.
- **Moeilijker of risico:** de bewering is puntgebonden (Cardine, twee repositoryvormen), en de volgorde van de backends hangt aan dat specifieke model en die specifieke repositories; een indicatief patroon volgt pas na de pilot.
- **Te doen:** [RESEARCH.md](../research/RESEARCH.md) en [voorstel.md](../work/specs/voorstel.md) redeneren volgen dit besluit; feedback van promotor bepalen of de ADR van voorgesteld naar aanvaard gaat.