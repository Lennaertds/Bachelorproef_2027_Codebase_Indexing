# Bachelorproef 2026–2027 — Modulaire zoekinterface voor local-first AI-codeeragents

> **Rol:** SSOT voor de bachelorproef (onderzoeksvoorstel, benchmarkdesign, planning en besluitvorming).  
> **Niet hier:** kern-harness ([`cardine`](../cardine/)), standaard/skelet ([`cardine`](../cardine/)).  
> **Docs-indeling:** `cardine` `standaard/skelet.md` (solo + research).

**Student:** Lennaert De Schepper — Professionele bachelor Toegepaste Informatica (AI & Data Engineering), HOGENT  
**Promotor:** Hanne Dejonghe  
Recentere keuzes in deze repository hebben voorrang op oudere notities elders.

## Onderzoeksvraag

> *Hoe kan voor de local-first codeeragent Cardine een modulaire zoektool worden ontworpen en geïmplementeerd waarin vier zoekbackends een identieke uitvoervorm leveren en welke backend realiseert op twee contrasterende publieke repositories het laagste tokenverbruik per geslaagde onderhoudstaak met behoud van slaagkans?*

## Kern

| Onderdeel | Invulling |
| :--- | :--- |
| **Domein** | Code-discovery & token-observability voor local-first AI-codeeragents |
| **Artefact (PoC)** | Uniforme, modulaire zoektool in *Cardine* (4 backends achter één identiek uitvoerformaat) + deterministische tokenlogger |
| **Zoekbackends** | **I0** Geen zoektool (nulmeting) · **I1** Live `ripgrep` · **I2** Exacte trigram-index (*Zoekt* via MCP) · **I3** On-demand vectorsearch |
| **Benchmarkopzet** | 2 contrasterende open-source repositories (monolithisch vs. modulair) $\times$ 6 onderhoudstaken $\times$ 4 backends $\times$ 3 herhalingen = 144 runs |
| **Primaire metriek** | Totaal tokenverbruik per geslaagde taak (inclusief mislukte runs), met slaagkans (*pass-rate*) en offline opbouwkost als controlevariabelen |
| **Platform** | Vaste *Cardine*-harness + één vast redeneermodel (BYOK) binnen een geïsoleerde sandbox |

## Structuur & Docs

Startpunt: [docs/INDEX.md](docs/INDEX.md) · Open werk: [docs/work/BACKLOG.md](docs/work/BACKLOG.md)

| Onderdeel | Pad | Inhoud |
| :--- | :--- | :--- |
| **Voorstel & verslag** | `report/voorstel/` | LaTeX-broncode en gecompileerde PDF van het onderzoeksvoorstel |
| **Context / opdracht** | `docs/context/` | Afbakening, casus (*Cardine*) en HOGENT-vereisten |
| **Onderzoek / bronnen** | `docs/research/` | Literatuurstudie (lexicaal vs. embeddings vs. codegrafen) en referentie-analyse |
| **Status & specs** | `docs/work/` | `BACKLOG.md` en technische specificaties van zoekinterface, logger en benchmark |
| **Besluiten** | `docs/decisions/` | Architecture Decision Records (ADR's) |

## Make

```bash
make              # overzicht van beschikbare commando's
make check        # valideert links en docs-skelet
make spec s=…     # maakt nieuwe spec aan + voegt regel toe aan BACKLOG
make log          # voegt dag-log toe
make adr t="…"    # maakt nieuwe ADR aan
