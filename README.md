# Bachelorproef 2027 — Codebase Indexing / Project-Understanding

> **Rol:** SSOT voor de bachelorproef (vraag, research, planning).  
> **Niet hier:** lab-runtime ([`IDE_Agentic`](../IDE_Agentic/)), kit/standaard ([`Agent_Engineering`](../Agent_Engineering/)).  
> Docs-indeling: Agent_Engineering `standaard/skelet.md` (solo + research).

**Student:** Lennaert De Schepper — TI HOGENT, AI & Data Engineering.  
Recentere keuzes in deze repo winnen van oudere notities elders.

## Kern

| | |
|--|--|
| **Domein** | Project-Understanding / codebase indexing voor AI-codeeragents |
| **Artefact** | Lokale exact/regex-first discovery-laag als agent-tools |
| **Primary metric** | Tokens per geslaagde taak (slaagkans controle; uitsplitsing per onderdeel) |
| **Platform** | Vaste harness + één eigen API-model; geen Cursor-agent als meetopstelling |

## Docs

Start: [docs/INDEX.md](docs/INDEX.md) · open werk: [docs/work/BACKLOG.md](docs/work/BACKLOG.md)

| Soort | Pad |
|-------|-----|
| Context / opdracht | `docs/context/` |
| Onderzoek / bronnen | `docs/research/` |
| Status (BACKLOG + specs) | `docs/work/` |
| Besluiten | `docs/decisions/` |

## Make

```bash
make              # help
make check        # links + docs-skelet (moet groen)
make spec s=…     # nieuwe spec + BACKLOG-regel
make log          # dag-log
make adr t="…"    # ADR
```
