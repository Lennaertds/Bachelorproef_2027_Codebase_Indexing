# Context

> **Rol:** Waarom dit project bestaat, voor wie, en wat succes is.  
> **Niet hier:** onderzoeksvraag/methode ([RESEARCH.md](../research/RESEARCH.md)), open werk ([BACKLOG.md](../work/BACKLOG.md)), techniek lab (`IDE_Agentic`).

## Gebruiker of klant

- **School:** HOGENT TI — bachelorproef (voorstel op korte termijn; uitvoering BA3 S2 2027).
- **Praktijkpubliek:** teams/developers die AI-codeeragents inzetten en worstelen met trage of dure codebase-discovery.

## Probleem

AI-codeeragents besteden veel van hun loop aan codebase discovery: verkeerde bestanden, te veel toolcalls, hoge tokenkosten, trage “time to first relevant file”. Vendors schuiven tussen semantic embeddings-indexen en exact/regex-first zoeken. Onduidelijk welke **Project-Understanding-laag** agents meetbaar beter laat navigeren — lokaal, met lage overhead.

## Doel en wat succes is

- Scherpe, haalbare onderzoeksvraag + methode in het HOGENT-voorstel.
- Artefact: lokale exact/regex-first Project-Understanding als agent-tools, empirisch vergeleken (I0/I1/I2).
- Bijdrage = laag + herhaalbaar protocol; niet “wint van Cursor” of modelscore.

## Scope

- **In:** indexing / Project-Understanding; koppeling aan hergebruikte harness; evaluatie; literatuur.
- **Platform (geen thesis-diepte):** lichte non-Electron IDE-host, harness hergebruik (Pi-/DSH-achtig), BYOK-LLM.
- **BP los van stage.**

## Bewust niet

- Eigen IDE vanaf nul; Electron.
- Inference-/GPU-serving (DeepInfer ≠ coding harness).
- Volledige Cursor-kloon / agent-UI als onderzoeksclaim.
- Docs/AGENTS-ablatie als hoofd-OV (verlaten as; recentere keuzes winnen).
- BP-waarheid bijhouden in `IDE_Agentic` of AE `meten/bachelorproef.md`.

## Sibling-repos

| Repo | Relatie |
|------|---------|
| Deze repo | SSOT voor BP-vraag, scope, planning, research |
| `IDE_Agentic` | Lab/host (shell, harness-integratie, runtime) |
| `Agent_Engineering` | §-kennis, `meten/` als protocolvorm; oude OV’s over docs **niet** leidend |
