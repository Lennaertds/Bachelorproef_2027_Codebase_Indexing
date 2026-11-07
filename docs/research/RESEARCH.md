# Onderzoek

> **Rol:** Onderzoeksvragen, methode, metriekenhiërarchie, en hoe bronnen tellen.  
> **Niet hier:** open werk ([BACKLOG](../work/BACKLOG.md)), schoolopdracht ([assignment](../context/assignment.md)), ruwe bronnenlijst ([bronnen.md](bronnen.md)).  
> Recentere beslissingen hier > oudere chats/docs in sibling-repos.

## Onderzoeksvragen

**Hoofd (werkversie):**

> In welke mate verbetert een lokale, exact/regex-first Project-Understanding-laag (geïndexeerde codebase-discovery als agent-tools) de *navigatie-efficiëntie* van AI-codeeragents bij onderhoudstaken, vergeleken met agent-gedreven verkenning zonder die laag?

**Deelvragen:**

1. Verkort indexed exact/regex-search het aantal stappen tot het **eerste relevante bestand** t.o.v. alleen shell-`rg` / blinde file walks?
2. Hoe bewegen **tokenkosten** mee bij die navigatieverandering?
3. *(Optioneel, beperkt:)* voegt een lichte semantic-laag iets toe waar exact match faalt — of niet?

**Titelrichtingen:**

1. *Lokale Project-Understanding voor AI-codeeragents: exact-first indexing versus ongeleide verkenning*
2. *Efficiënte codebase-discovery als agent-tooling: ontwerp en evaluatie van een indexinglaag*
3. *Van grep tot index: invloed van Project-Understanding op navigatie (en kosten) van coding agents*

## Positionering (domeinlaag)

```
IDE-shell (FS-events, buffers)     ← host; non-Electron
Project-Understanding / indexing   ← THESIS-KERN
Harness (loop, tools, …)           ← hergebruik (Pi-/DSH-achtig)
LLM-adapters + exec                ← BYOK; geen DeepInfer
Structure (rules, checks)          ← meenemen; geen BP-diepte
```

## Methode (schets)

Protocolvorm naar Agent_Engineering `meten/` (taken vóór variants vastleggen, ≥3 runs, blinde review waar nodig):

| Onderdeel | Keuze |
|-----------|--------|
| Taken | 8–10 onderhoudstaken; orakel + acceptatietest; één repo-snapshot |
| Testbed | Open: GymFreak vs neutrale mini-repo |
| Harness + model | Vast per experimentronde |
| Runs | ≥3 per taak×conditie, gemengde volgorde |

### Condities

| Code | Conditie |
|------|----------|
| **I0** | Geen PU-tools (read/list/shell-achtig) |
| **I1** | Standaard `rg`/grep via shell |
| **I2** | Eigen indexed exact/regex-first tools (**artefact**) |
| **I3** | *(later/optioneel)* I2 + lichte semantic retrieval |

### Metrieken — hiërarchie

Niet drie hoofdeffecten tegelijk (slaagkans ∧ navigatie ∧ tokens) in één OV-claim.

| Rol | Metriek | Rol in claim |
|-----|---------|--------------|
| **Primair** | Navigatie-efficiëntie: stappen tot eerste relevante bestand (± #toolcalls) | Hoofdeffect |
| **Secundair** | Tokenkosten | Deelvraag 2 |
| **Controle** | Slaagkans (acceptatietest + check) | Mag niet instorten |
| **Kwaliteit** | Blinde reviewscore 1–5 | Slechte “groene” fixes |

**Open:** formaliseer “relevant bestand” (= overlap met orakel-paden).

## Hoe we bronnen beoordelen

| Niveau | Wat telt | Gebruik |
|--------|----------|---------|
| A | Peer-reviewed paper, systematische bench (SWE-bench-achtig) | Mag methode/claim steunen |
| B | Gereputeerde engineering-studie / herhaalbare eval | Mag steunen met vermelding |
| C | Vendor-docs, blogs, forum | Context/hypothese; niet alleen bewijs |

## Kaart van `research/`

- [bronnen.md](bronnen.md) — Werkindex gecureerde bronnen (lokaal B1…)
- [wantlist.md](wantlist.md) — Nog te verwerven / te lezen
- `experiments/` — Later: één verslag per experimentrun (`YYYY-MM-DD-<slug>.md`)

## Open keuzes (vóór/in voorstel)

- [ ] Primaire meter finaliseren (alleen TTFR-stappen vs +toolcalls)
- [ ] Testbed: GymFreak vs neutrale repo
- [ ] I3 in eerste voorstel: alleen als “mogelijk vervolg” (aanbevolen) of weglaten
- [ ] Harness-kandidaat (implementatie; geen tweede OV)
