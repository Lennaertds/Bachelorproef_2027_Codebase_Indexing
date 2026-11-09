# Context

> **Rol:** Waarom dit project bestaat, voor wie, en wat succes is.  
> **Niet hier:** onderzoeksvraag/methode ([RESEARCH.md](../research/RESEARCH.md)), open werk ([BACKLOG.md](../work/BACKLOG.md)), techniek lab (`IDE_Agentic`).

## Gebruiker of klant

- **School:** HOGENT TI — bachelorproef (voorstel op korte termijn; uitvoering BA3 S2 2027).
- **Praktijkpubliek:** wie een AI-codeeragent onderhoudstaken laat doen en tokens betaalt voor het zoeken naar de juiste plek in de code.

## Probleem

AI-codeeragents besteden een groot deel van hun tokens aan codebase-discovery: verkeerde bestanden, te veel toolcalls, te grote tool-antwoorden. Vendors schuiven tussen semantic embeddings en exact/regex-first zoeken. Onduidelijk welke lokale zoeklaag het tokenverbruik per geslaagde onderhoudstaak verlaagt. De casus is zelf te draaien; een bedrijfsfactuur is daar niet voor nodig. Zie [ADR 0002](../decisions/0002-tokens-per-geslaagde-taak-vier-zoeklagen-twee-projectvormen-een-model.md).

## Doel en wat succes is

- Scherpe, haalbare onderzoeksvraag + methode in het HOGENT-voorstel.
- Artefact: lokale exact/regex-first zoeklaag als agent-tools, vergeleken met geen zoektools, shell-grep en on-demand embedding search (I0–I3, [ADR 0006](../decisions/0006-de-vierde-zoeklaag-is-on-demand-embedding-search.md)).
- Bijdrage = die laag + een herhaalbaar protocol op twee projectvormen en één model. Geen “wint van Cursor”, geen modelscore.

## Scope

- **In:** indexing / Project-Understanding; koppeling aan hergebruikte harness; evaluatie; literatuur.
- **Platform (geen thesis-diepte):** vaste harness in `IDE_Agentic`, één model via een eigen API-sleutel. Cursor-agent is geen meetopstelling.
- **BP los van stage.**

## Bewust niet

- Eigen IDE vanaf nul; Electron.
- Inference-/GPU-serving (DeepInfer ≠ coding harness).
- Volledige Cursor-kloon / agent-UI als onderzoeksclaim.
- OS, vensterbeheer, IDE-schil, context window of modelvendor als experimentele factor.
- Alleen GymFreak als bewijs dat het resultaat voor software in het algemeen geldt.
- Docs/AGENTS-ablatie als hoofd-OV (verlaten as; recentere keuzes winnen).
- BP-waarheid bijhouden in `IDE_Agentic` of AE `meten/bachelorproef.md`.

## Sibling-repos

| Repo | Relatie |
|------|---------|
| Deze repo | SSOT voor BP-vraag, scope, planning, research |
| `IDE_Agentic` | Lab/host (shell, harness-integratie, runtime) |
| `Agent_Engineering` | §-kennis, `meten/` als protocolvorm; oude OV’s over docs **niet** leidend |
