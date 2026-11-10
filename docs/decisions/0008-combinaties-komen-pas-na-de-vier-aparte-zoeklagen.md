# 0008 — Combinaties komen pas na de vier aparte zoeklagen

- **Status:** aanvaard
- **Datum:** 2026-11-09
- **Raakt:** [ADR 0002](0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md), [RESEARCH.md](../research/RESEARCH.md), [voorstel.md](../work/specs/voorstel.md)

## Samenvatting

In de context van grep, een exact/regex-index en embedding search, geconfronteerd met de vraag of die ook samen in één run moeten, kozen we ervoor eerst de vier lagen apart te meten en combinaties pas daarna uit te diepen, en tegen een mix in het rooster van 144, om een verschil aan één laag te kunnen toeschrijven, en we aanvaarden dat een product dat twee zoektools tegelijk aanzet buiten deze meting valt.

## Context

Een run met grep én embeddings laat niet zien welk van de twee de rekening veranderde. Bellam (2026, §159) zette alleen grep, plus embeddings, plus een graaf, of alles, op lokalisatie. Bhola et al. (2026, §170) bundelen semantiek, lexicale treffers en een call-graph in één index. Elke extra arm is 36 runs. Drie paren plus alle drie samen verdubbelen het rooster, en meten mee of de agent de tool pakt.

## Besluit

Het rooster blijft vier aparte armen. Lezen blijft in elke arm. Grep, de exact/regex-index en embedding search zitten niet samen in één run. Het rooster van 144 runs is de bachelorproef.

Combinaties horen niet in dit voorstel. Een combinatie kan afwijken terwijl de aparte armen dat niet doen, en omgekeerd. Die poort vervalt. Ze staan bij wat deze proef niet doet.

## Alternatieven

| Optie | Waarom niet |
|-------|-------------|
| Mixen in het hoofdrooster | Het verschil is niet meer aan één laag toe te schrijven |
| Alle paren meteen inplannen | 288 runs, en deels een herhaling van Bellam (2026) op een andere meter |
| Geen vervolg noemen in het formulier | Klopt voor deze proef. Het rooster van 144 is de bachelorproef. Een aangekondigde tweede proef leest de promotor mee |

## Gevolgen

- **Makkelijker:** 144 runs blijven de casus. De vervolgstap heeft een naam.
- **Moeilijker of risico:** een agent in het echt kiest vaak uit meerdere tools. Die situatie dekt deze meting niet.
- **Te doen:** [voorstel.md](../work/specs/voorstel.md) en [RESEARCH.md](../research/RESEARCH.md) noemen de volgorde.
