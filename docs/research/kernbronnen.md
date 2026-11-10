# Kernbronnen

> **Rol:** Leesnota, 9 nov 2026. Abstracts van de bronnen die deze proef dragen of begrenzen.  
> **Niet hier:** de onderzoeksvraag ([RESEARCH.md](RESEARCH.md)). De bibliotheek blijft [Agent_Engineering `bron/bronnen.md`](../../../Agent_Engineering/bron/bronnen.md); citeer `§n`.  
> Een cijfer komt uit de abstract of de openingspagina van de PDF. Waar “nota §n” staat, is de PDF deze ronde niet opnieuw geopend.

## In het kort

De kost is echt, en een vaste zoekhulp lost hem niet op. Ongeveer de helft van de interactie zit in het vinden van de plek vóór de eerste patch (§173). Een controller (§158), een aparte zoekagent (§150, §151, §162) en een diagnostische localizer (§173) hebben daar al een antwoord op. Die antwoorden niet herbouwen.

§170 komt het dichtst bij de vraag. In één harness en één model verhoogt een structurele index (semantisch + lexicaal + call-graph) lokalisatie en slaagkans, zonder hogere kost per cel. Wat daar niet in zit, en wat deze proef dus nog kan doen: vier zoeklagen in dezelfde lus, waarvan één een exact/regex-index is die de agent zelf aanroept, plus de uitsplitsing van de tokens. De grep-arm van §170 is een andere harness.

## Waar de proef op steunt

### §156 — Jimenez et al., SWE-bench (ICLR 2024)

2.294 echte GitHub-issues uit 12 Python-repo’s. Input is een codebase plus het issue; output is een patch die de bijbehorende tests haalt. De wijziging loopt vaak over functies, klassen en bestanden. Claude 2 lost in hun evaluatie 1,96% op.

**Steunen:** dit is het takenbeeld (issue, repo, patch, tests).  
**Niet uitwerken:** een nieuwe bench, en geen zoeklaag. De 1,96% is het plafond van 2024, niet onze baseline.

### §19 — Yang et al., SWE-agent (nota §19)

Het model blijft gelijk; de interface verandert. Zoeken geeft hoogstens 50 treffers, de viewer toont een venster, een foute edit wordt geweigerd. Op SWE-bench 12,5% met GPT-4 Turbo, tegen 3,8% voor het vorige niet-interactieve systeem. Op Lite: +10,7 procentpunt tegen een agent met alleen een shell.

**Steunen:** de vorm van de zoekuitvoer hoort in de meting, naast de slaagkans.  
**Niet uitwerken:** een nieuwe agent-computerinterface. Een exacte index als tool zit er niet in.

### §158 — Li et al., TokenEconomizer

Externe controller op Claude Code, Codex en Copilot CLI: micro-skills, ongebruikte tools weg, falende lussen stoppen. Gemiddelde kost op SWE-bench 18,4–30,9% lager; Pass@1 stijgt in 4 van 5 agent-model-settings. De besparing houdt in elke geteste repository.

Drie vaste strategieën op 60 taken in 6 repo’s doen dat niet: output comprimeren (RTK), semantische navigatie (Serena) en een Aider-repo-map in de prompt (§16). Elk heeft per repository een besparing én een meerprijs; het gepoolde effect is klein.

**Steunen:** de rekening is reëel, en een vaste kaart of vaste navigatie is geen betrouwbare verlaging. Deelvraag 3 (zelfde volgorde op beide projectvormen?) komt hier vandaan.  
**Niet uitwerken:** een adaptieve controller, een repo-map in de prompt, Serena.

### §173 — Tamoyan et al., SHERLOC

Over 5 modellen en 2 frameworks: gemiddeld 18,5 beurten (48% van de interactie) en meer dan 320k tokens per instantie vóór de eerste patch. Hun systeem is een redeneermodel met vier tools (bestand bekijken, string zoeken, boom, importgraaf) plus zelfherstel, zonder fine-tune. Het haalt 84,33% accuracy@1 op SWE-bench Lite en 81,27% recall@1 op Verified, en levert aan een repair-agent gemiddeld +5,95 procentpunt resolve. Lokalisatie-tokens −36,7%, totaal −23,1%.

**Steunen:** lokalisatie is een groot deel van de rekening, vóór de edit.  
**Niet uitwerken:** een diagnostische localizer. De besparing komt van diagnose-context, niet van een andere zoeklaag in dezelfde lus.

### §175 — Ouyang et al., TokenCast

Dezelfde taak kan meer dan een orde van grootte in tokens schelen tussen runs, omdat de agent op toolfeedback stuurt en eerdere context bij elke latere call opnieuw meerekent.

**Steunen:** minstens drie runs. Een enkel traject is geen meting.  
**Niet uitwerken:** een voorspeller van tokenverbruik.

### §81 — Zhang et al. · §82 — Vats & Golev

§81: bij vergelijkbare frontier-modellen verklaart de harness (context, tools, orkestratie, verificatie) vaak meer van de score dan het model. Zelfde model, andere harness: Terminal-Bench 2 van 69,7% naar 77,0% pass@1.  
§82: op 50 taken van Terminal-Bench Pro, twee modellen en drie harnesses, tot 40× tokens per opgeloste taak, terwijl het verschil in slaagkans binnen één model 0–8 procentpunt blijft.

**Steunen:** één scaffold, één model. De zoeklaag is anders niet te lezen.  
**Niet uitwerken:** een harness-vergelijking.

## Al gedaan, met een andere ingreep

### §159 — Bellam

Lokalisatie-agent op SWE-bench Verified, kleine open modellen. Toolset: alleen grep, plus embeddings, plus graaf, of alles. Hoofdmeter is lokalisatie, niet tokens per geslaagde taak. Gestructureerde tools verdubbelen de grep-only accuraatheid bij Qwen3-8B en Gemma 4 E4B. De winst piekt op 17–21 punten bij 1,7–4B en zakt naar 4–5 punten bij 32B. Vanaf 8B is ongeveer de helft van die winst de vorm van het antwoord, niet het vinden van het doel. Een lexicale baseline haalt AUC 0,99 op directe call-edges; de graafprobe 0,74.

**Steunen:** voor kleine modellen veranderen graaf en embeddings de lokalisatie, en die winst krimpt met de modelgrootte. Grep is geen zwakke arm.  
**Niet uitwerken:** dezelfde lokalisatie-ablatie. Er is geen tokenprotocol per geslaagde onderhoudstaak.

### §151 — Chen et al., CodeGrep

Een 30B OpenHands-agent doet op SWE-bench Verified gemiddeld 23 rondes en 631k tokens per opgeloste issue, grotendeels grep, glob en view. CodeGrep is een 14B retriever, getraind met GRPO, die kandidaatbestanden aan een bevroren agent geeft. Op alle 500 instanties: resolve 25,8% → 27,0% (+1,2 procentpunt), −15% rondes en −19% tokens op opgeloste instanties. BM25 (precisie 0,375) verslechtert de agent, Jina (0,445) is neutraal, CodeGrep (0,677) haalt de drempel.

**Steunen:** het zoeken domineert de rekening van een agent die zelf grep. Slechte retrieval maakt de agent slechter.  
**Niet uitwerken:** een tweede, getraind zoekmodel vóór een bevroren oplosser.

### §150 — Zhang et al., FastContext (nota §150)

Aparte explorer (4B–30B) die alleen read, glob en grep gebruikt en paden plus regelbereiken teruggeeft. De oplosser ziet de zoekgeschiedenis niet. Tot 5,5 procentpunt meer opgeloste taken en tot 60% minder tokens bij de hoofdagent.

**Niet uitwerken:** een tweede model dat het zoeken doet. De zoekprimitief blijft grep.

### §157 — Xia et al., Agentless (nota §157)

Drie fasen — lokalisatie, repair, validatie — waarin het model de volgende actie niet zelf kiest. Lokalisatie is hiërarchisch (LLM plus klassieke retrieval). Op SWE-bench Lite 32% bij gemiddeld $0,70.

**Niet uitwerken:** een pijplijn buiten de agentlus.

### §154 — Xu (nota §154, abstract)

Meter: tokens-to-success. Eerder falen telt niet als besparing. Op lokalisatie met een symboolnaam kost een language server tokens (+6% en +118% op twee modellen) en een vrije agent pakt hem zelden. Op “vind elke aanroep” koopt de LSP precisie en geen tokens. Een rename die door tests wordt gescoord lost grep foutloos op waar een locatie-only LSP driekwart faalt, omdat commentaar en strings buiten de symboolgraaf vallen.

**Steunen:** de meter, en de eis dat een exacte index tekstuele treffers niet wegdefiniëert.  
**Niet uitwerken:** LSP tegen grep als hoofdvraag.

### §149 — Sverklo (nota §149)

60 zoekprobes, geen patch. Afgepaste grep wint op F1 (0,67 tegen 0,58 voor de graaf en 0,35 voor naïeve grep). Tokens per juist antwoord, op de subset met F1 ≥ 0,8: afgepaste grep 165, graaf 203, naïeve grep 3.557.

**Steunen:** een zoeklaag die duurder is dan afgepaste grep kan de vergelijking verliezen. Tokens en trefzekerheid horen in dezelfde tabel.  
**Niet uitwerken:** een probe-bench. De auteur meet zijn eigen product.

### §162 — ColGrep (nota §162)

Lokaal 2B zoekmodel tussen een frontier-agent en de repo. Op 52 zoekvragen: −34% API-tokens tegenover grep, zonder significante accurateschade.

**Niet uitwerken:** tokens op zoekvragen. Er is geen onderhoudstaak die eindigt in een patch.

### §168 — Chen et al., LocAgent

Graafgeleide agent voor issue → code. Met een gefinetunede Qwen-2.5-Coder-32B tot 92,7% file-level lokalisatie, vergelijkbaar met propriëtaire modellen. De ongeveer 86% lagere kost hoort bij dat model tegenover die propriëtaire SOTA, niet bij grep tegen een graaf. Downstream issue-resolutie +12% bij meerdere pogingen.

**Niet uitwerken:** een graafagent voor lokalisatie. De 86% niet citeren als tokenwinst van een zoeklaag.

### §167 — Wang et al., Better Call Grep

Repository-level code completion, niet een agent die een issue patcht. Index-vrije ripgrep, door het model zelf geformuleerd, haalt een prestatie in de buurt van graaf-baselines. Hun nabewerking (GrepRAG) haalt 7,04–15,58% relatief meer exact match dan de beste baseline op CrossCodeEval.

**Steunen:** lexicaal zoeken komt ver, op een andere taak.  
**Niet uitwerken:** een completion-bench, en geen index-vrije RAG als hoofdingreep.

### §160, §152, §155, §69, §70

Niveau B/C, alleen als context. §160: op SWE-bench Verified volstond grep voor de slaagkans; geen tokenprotocol. §152: 75–82% minder tokens zonder recall; de auteur trok dat in als resultaat. §155: de 30% van Jevgrep niet citeren zolang de tabel niet gelezen is. §69: Cursor’s lokale exact/regex-index is de analogie voor I2, geen bewijs. §70: +12,5% accuracy voor semantisch zoeken, offline, zonder tokenprotocol.

## Dichtste meting — §170 Bhola et al.

Vraag in de abstract: in een vaste harness en een vast model, verandert een structurele codebase-index de kost of de slaagkans? Drie armen, Claude Opus 4.7, drie seeds, 91 instanties (Go, Java, Python) uit SWE-PolyBench Verified en SWE-bench Pro:

| Arm | Wat |
|-----|-----|
| SC-ON | SuperCoder-harness met de index |
| SC-OFF | Dezelfde harness, de twee engine-tools weg |
| OpenCode | Andere harness, agentic grep |

De index is semantisch + lexicaal + call-graph, niet een exact/regex-tool.

Binnen één harness: View B acc@5 van 44,3% naar 84,5%, resolve van 41,9% naar 50,4%, lagere kost per geslaagde taak, en geen statistisch onderscheid in kost per cel. Tegen OpenCode: 50,4% tegen 45,3% resolve en 84,5% tegen 75,3% acc@5, met p = 0,087 en 0,080. Die p-waarden gaan over resolve en acc@5, niet over de kost. $2,30 tegen $2,92 is het gemiddelde per geslaagde taak; een p-waarde voor dat kostverschil staat niet in het gelezen deel. Zij laten open of de winst aan multi-file wijzigingen hangt.

**Niet opnieuw doen:** “een structurele index aan of uit, in één harness, op resolve en kost.” Dat is gemeten.

**Wat blijft liggen voor deze proef:**

1. Vier lagen in dezelfde lus: geen zoektool, live grep, een exact/regex-index die de agent zelf aanroept, on-demand embedding search. §170 bundelt drie signalen in één index, en de grep-arm is een andere harness.
2. Tokens uitgesplitst naar systeemprompt, geschiedenis, zoekuitvoer, file-reads en de tekst van de wijziging.
3. Twee projectvormen en onderhoudstaken waarvan het orakel niet die index is.

## Nog geen cijfer

§163 (*Is Grep All You Need?*) staat alleen als weekoverzicht; de PDF ontbreekt. §19, §154 en de pagina’s na de abstract van §156, §158 en §170 zijn nog niet regel voor regel gelezen. Een getal dat niet in deze nota of in de bibliotheeknota staat, niet in het formulier zetten.
