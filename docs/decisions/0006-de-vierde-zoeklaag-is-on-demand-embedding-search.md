# 0006 — De vierde zoeklaag is on-demand embedding search

- **Status:** aanvaard
- **Datum:** 2026-11-09
- **Raakt:** [ADR 0002](0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md), [RESEARCH.md](../research/RESEARCH.md), [voorstel.md](../work/specs/voorstel.md)

## Samenvatting

In de context van de vierde zoeklaag, geconfronteerd met embeddings, een codegraaf, BM25 en een gebundelde structurele index, kozen we voor on-demand embedding search die de agent zelf aanroept en tegen een graaf of een tweede zoekmodel, om de tegenhanger van de exact/regex-index één arm te houden, en we aanvaarden dat een graaf in deze proef niet gedraaid wordt.

## Context

ADR 0002 laat de vierde laag open tussen embedding-retrieval en een repo-map. De repo-map is daarna gemeten door Li et al. (2026, §158) en slaat per repository om. Een language server bespaart op lokalisatie geen tokens bij gelijke slaagkans (§154). Bhola et al. (2026, §170) zetten semantiek, lexicaal zoeken en een call-graph samen aan. Bellam (2026, §159) ablateert grep, embeddings en een graaf op lokalisatie, niet op tokens per geslaagde taak. Sverklo (§149) ziet afgepaste grep winnen op zoekprobes. Een vijfde arm of twee retrieval-varianten tegelijk past niet in het rooster van 144 runs.

## Besluit

De vierde zoeklaag (I3) is on-demand embedding search. De agent roept die tool zelf aan in dezelfde lus. Het is geen tweede model, geen repo-map in de prompt en geen language server.

Een codegraaf blijft het benoemde alternatief dat we niet draaien. Tree-sitter of ast-grep komt alleen in beeld als een promotor een vijfde laag eist.

De twee repo’s en de modelnaam blijven open.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Codegraaf als I3 | Dicht bij de exacte index en bij de bundel van §170. Op probes wint afgepaste grep (§149). |
| BM25 | Gerankte lexicale search; valt bijna samen met de exact/regex-index. |
| Embeddings én een graaf meten | Verandert de vraag in welke retrieval wint. Bellam (2026) deed die ablatie al op lokalisatie. |
| Vijfde laag (tree-sitter / ast-grep) | Alleen als een promotor die laag eist (§153, §164). |
| Repo-map of LSP als I3 | Al gemeten, en niet consistent goedkoper (§158, §154). |

## Gevolgen

- **Makkelijker:** de vierde laag in het formulier is een naam, en het contrast met de exact/regex-index is betekenis tegenover letterlijke tekst.
- **Moeilijker of risico:** de embedding-tool moet lokaal of via dezelfde API aanroepbaar zijn, zonder een tweede redeneermodel. Welk embedding-model dat is, volgt met de modelnaam.
- **Te doen:** [RESEARCH.md](../research/RESEARCH.md) en [voorstel.md](../work/specs/voorstel.md) noemen I3 on-demand embedding search. De hoofdvraag blijft vier lagen, twee projectvormen, één model.
