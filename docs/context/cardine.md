# CONTEXT PACK: Cardine

> **Let op:** kopie van de Cardine-repo, lokaal in deze workspace en niet in git ([ADR 0010](../decisions/0010-het-cardine-pack-wordt-een-let-op-bundel-zonder-levende-links.md)). Het linkt naar bestanden die alleen in Cardine bestaan; die links zijn hier dood en de linkcheck slaat deze map over.

## 0. What I need from you

Read this pack, then explore the repo myself-directed (paths given per section). Then produce:
1. **A map** of which parts of this project are reusable for my thesis topic (with paths), and which are out of scope.
2. **A short gap analysis**: what already exists for measuring token cost vs. search strategy, and what is missing (concrete: files/specs to create).
3. **Open questions for me** (max 10) where the repo is ambiguous.
4. **Nothing else. No code changes, no file creation, no kit or standard edits** unless I explicitly ask in a later message.

---

## 1. The project in one paragraph

**Cardine** (Latin *cardo* = hinge; "whereby and from where everything hinges") is a single repo that contains three things side by side (this is deliberate; there is no sibling repo anymore):
- **The standard** for how any project should be structured so an AI coding agent (and a human) never has to guess where docs, decisions, data and status live: `kit/` (the actual template files), `standard/` (the rules), `sjablonen/` (fill-in guides), `new-project/` + `existing-project/` (step-by-step).
- **The knowledge base** `bron/` (Dutch; principles P1–P28, source summaries §1–§196, deep-dive curriculum in `bron/fundament/`).
- **The lab** `packages/` — an installable agent workstation on Arch Linux + Hyprland: **Zed** (IDE) + **DeepSeek Harness (`dsh`)** as agent loop + **Jarvis** (Zoekt + SCIP code index) exposed as **MCP** tools + **bwrap** sandbox. Also the **measurement kit** in `measurement/`.

Two npm packages ship from here: `@lennaertds/cardine-lab` (lab) and `@lennaertds/cardine-structure` (project structure). The repo root is the meta package `cardine`.

**My thesis topic sits exactly on the seam between "indexing/search" and "token cost".** The repo's own framing: the three levers to improve cost/quality without bigger models are **Model**, **Environment** (context, docs, harness, checks, tool choice), **Reasoning mode** (`bron/fundament/efficientie/drie-hefbomen.md`). My work is deliberately the **Environment** lever, with search/index strategy as the manipulated variable.

---

## 2. Architecture relevant to the thesis (how the pieces connect)

```
Zed (host, Agent Panel) --ACP--> dsh --profile acp (agent loop) --MCP--> jarvis (Zoekt + SCIP)
                                   |--> tools (bash under bwrap, read/glob/grep)
                                   |--> LLM provider (DeepSeek `deepseek-flash` via my own API key; Claude as second)
                                   |--> structure (thin AGENTS.md + hard `make check`)
Zed Agent + its own grep: dormant (must stay off; otherwise two indexes)
```

Key ADRs to read (all in `docs/decisions/`):
- **0002** — IDE shell is upstream Zed, pinned, no fork.
- **0003** — agent loop is upstream DeepSeek Harness, pinned ACP profile, no fork.
- **0004** — the standard is dual: thin `AGENTS.md` (map/intent) + hard `make check` (enforcement). Prose rules that can be automated become checks/hooks (§107/§115 "instructions ≠ enforcement").
- **0006** — **the agent searches via Jarvis (Zoekt text + SCIP symbols) over MCP; Zed's search and LSP stay with the human; no embeddings in v1; no own engine; no fork.** This is the central ADR for my thesis.
- **0007** — tool approval = workspace allowlist; shell runs under bwrap.
- **0008** — model `deepseek-flash` default, Claude second provider.
- Product docs: `docs/product/indexing.md` (the English version of §1 above), `docs/product/fs-events.md` (index freshness: git commit anchor + dirty-path overlay from `git status`; no second file watcher), `docs/product/harness.md`, `docs/product/llm.md`, `docs/product/totaalproduct.md` (the 9 parts: ide-shell, fs-events, indexing, tools, harness, llm, structure, agent-ui, session-spine).

### The five indexing layers the project distinguishes (`docs/product/indexing.md`)
```
1. Discovery   — paths + ignore + git
2. Lexical     — text/regex (Zoekt / Instant-Grep-like)
3. Structural  — defs/refs/symbols (SCIP / tree-sitter / LSP)
4. Map         — compact repo map (Aider §16)
5. (Later) Semantic — embeddings only after a lexical baseline
```
Hypothesis carried by the repo: **exact/lexical-first**, measure semantic later.

### Jarvis tool contract (from the 2026-11-16 Arch smoke test, ADR 0006)
| Tool | Input | Output | Known limitation |
|---|---|---|---|
| `searchCode` | query, optional repo | paths | 0 hits on empty index or `.gitignore`d path |
| `goToDefinition` | symbol | path+line (SCIP) | none in smoke test |
| `findReferences` | symbol | locations (SCIP) | none in smoke test |
| `getIndexStatus` | — | status | **claims "fresh" on a dirty file** — do not trust for freshness |

Smoke results (fixed questions + timings) are in `docs/product/indexing.md` § "Smoke result (lab `cardine`)": Q1–Q5, including **Q5: a just-changed tracked file is NOT in the index while the status says fresh** — this is the "wild goose chase" failure mode that costs tokens (Cursor §69 makes the same point about stale exact-search). Baseline against `ripgrep` is explicitly listed as a BACKLOG item ("Indexing baseline against `rg`") — **this is the core empirical comparison my thesis needs.**

Tool surface available to the agent in this session (I'm running under DSH, so I see it directly): `searchCode`, `semanticSearch` (needs the repo indexed with the semantic extra — **not installed**, deliberately), `goToDefinition`, `findReferences`, `callHierarchy`, `typeHierarchy`, `documentSymbols`, `getIndexStatus`, `blastRadius`, `indexRepo` (⛔ see §9).

Install facts (Arch, `uv tool install --python 3.13 jarvis-mcp` → jarvis 0.10.0; Zoekt pin `33f1f18af292`; patched `scip` fork `v0.9.0-dev`; `scip-python` 0.6.8 via `npm -g --prefix ~/.jarvis`). Cold first search ~2 s (Zoekt webserver on :6070), warm ~7–10 ms. Commands: `make index` (= `jarvis index "$(pwd)" --no-semantic`), `make jarvis-check`, `make env-status`.

---

## 3. What the repo already knows about search vs. cost (my literature base lives here)

### `bron/bronnen.md` — source summaries, canonical numbers used as `§n` (Dutch; never rewrite, only add)
The ones that matter for token-cost × search:
- **§69 Cursor Instant Grep** — the anchor source. Local *inverted index of sparse n-grams* selects candidate files, then a **real regex re-match** on those files (deterministic, never false positive at the final match); index anchored to a **git commit** with edits layered on; two on-disk files (postings + mmapped hash lookup); under `.git/cursor/`; **semantic embeddings removed from the search path**; privacy: on-device build/query, no codebase upload; motivation includes *freshness — a stale exact index causes a wild goose chase + token waste*. Also explains the classic trigram → Zoekt lineage and its trade-offs. "Explore subagent" pattern: separate context window, parallel searches, summary returned instead of raw dump.
- **§70/§71** — Cursor's *previous* semantic-search era (own embeddings, Context Bench +12.5%, Merkle sync) — **historical**, context not current path.
- **§72** — dynamic context discovery (files primitives; MCP −46.9% tokens).
- **§16 Aider repo map** — tree-sitter + dependency graph + ranking within a token budget (idea to borrow, not fork).
- **§30 Why Harness is SO Expensive** — "harness tax": system prompt 8k–30k tokens per request, roundtrip multiplication, per-roundtrip full history re-sent. Chat vs harness cost can be 30–150×.
- **§25, §33, §81–§85, §133** — harness cost/matrix evidence: binding constraint (§81: disclose harness with model), ranking transfer ≈0 (§83), HarnessTax cost-dominance (§85), PKU Harness-Bench 106×6×8, NanoBot 76.2 vs OpenClaw 52.4 same model pool, NanoBot also fewest tokens (§133).
- **§74** — Cursor harness improvements: static→dynamic context, Keep Rate, tool-error taxonomy (relevant metric design).
- **§8, §10, §17, §18, §194, §196** — context rot / context as finite resource / lost-in-the-middle / recency bias / token compression.
- **Local PDFs in `bron/pdfs/`** (166 MB, not in git) — the baseline I plan to cite includes: *Better Call Grep* (Wang), *CodeGrep* (Chen), *LocAgent* (Chen), *SpIDER* (Chaudhari), *Code Isn't Memory* (Bhola), *SweRank* (Reddy), *LLM Agents Can See Code Repositories* (Ma), *SHERLOC* (Tamoyan), *Jiang — iterative code graph*, *TokenEconomizer* (Li: adaptive cost controller; **a fixed repo-map is not consistently cheaper**), *How Do AI Agents Spend Your Money* (Bai), *Jain — code retrieval techniques*, *CodeR*, *FastContext/Zhang* & *CodeGrep* (§150/§151), *Agentless* (Xia, §157), *SWE-bench* (Jimenez, §156).
- `bron/bronnen-index.md` — the searchable table of contents by theme (this is where I look first).

### `bron/principes.md` — P1–P28 (the rules the kit enforces)
Most relevant to the thesis: **P2** (small always-on router, JIT details), **P4** (relevant reading > minimal reading; context rot is irrelevant/misleading tokens), **P5** (don't document what's derivable — a repo tree/overview in a context file provably did **not** help agents navigate, §20), **P7** (one fact one place), **P13/P14** (verifiable feedback / deterministic enforcement), **P21** (measure, don't assume), **P24** (isolate context via sub-agents), **P25** (*count the harness tax*), **P26** (right model per task). Also the "two readers, one truth" model: the agent reads the same `docs/` as the human but only the file the task needs.

### `bron/fundament/` (Dutch, opt-in curriculum)
- `efficientie/drie-hefbomen.md` — thesis backbone (Model / Environment / Reasoning-mode); explicitly says the bachelor should hold the model constant while ablating the environment.
- `efficientie/optimalisatie.md`, `inference/caching.md` (KV/prefix cache — stable prefix = higher cache hit; ties AGENTS.md size to cache economics), `inference/engines.md`.
- `retrieval/embeddings.md` and `retrieval/rag.md` are **stubs** ("Te schrijven" lists) — i.e. the embedding/RAG theory chapter is *not written yet*; that's a gap I might fill for the thesis (dense vs sparse, bi- vs cross-encoder, chunking, RAG failure modes, RAG vs fine-tune vs JIT docs).
- `kenniskaart.md` + `kenniskaart-outline.md` — navigable concept map with explicit "edges to upgrade" (e.g. "Harness → Checks: replaces"; "Always-on rules → JIT: prunes"). `make mindmap` exports HTML.
- `agents/protocollen.md` — MCP / A2A / ACP / ANP (the transport of the index is MCP, of the IDE↔harness link ACP).
- `brug.md` — the "bridge": how a knowledge lesson (§) is allowed to change the standard/kit (spoor 2 → spoor 1). Thesis/theory can reference fundamentals; empirical evaluation lives in `measurement/`.

---

## 4. Measurement infrastructure that already exists (`measurement/`)

**Index:** `measurement/INDEX.md` — method follows SWE-agent (§19) and ETH's AGENTS.md evaluation (§20). Pilot for a bachelor thesis.

**Measures already defined** (this is my starting vocabulary for the thesis; keep or extend):
| Measure | How | Why |
|---|---|---|
| **Pass rate** | acceptance test passes + `make check` green | objective |
| **Review score** | blind 1–5 rubric (`4-review-and-analysis.md`) | objective tests miss bad architecture |
| **Cost** | input/output tokens or price per run | ETH found +20% cost from context files |
| **Steps** | number of tool calls | more exploration ≠ better |
| **First relevant file** | steps until the agent opens a file the real solution changed | **navigation quality metric — very close to my thesis DV** |
| **Rule violations** | count | guardrail effectiveness |
| **Time** | wall clock | practical |

**Steps:** `1-taken.md` (10 tasks for pilot / 20–30 for thesis, from own git history, mix: bugfix 30%, feature 30%, refactor 15%, question 15%, boundary 10%; oracle test restored *after* the run), `2-condities.md` (**C0** no agent context, **C1** current, **C2** new skeleton, **C3** C2 − index map, **C4** C2 − `make check`, **C5** C2 + folder tree, **C6** no docs), `3-protocol.md` (≥3 runs per task×condition, random order, clean session, own git worktree on base commit, no human intervention, step/time limit; headless mode so token usage lands in a log file), `4-review-and-analysis.md` (McNemar for pass rate, Wilcoxon for tokens/steps; per-task paired table; trace analysis), `5-validiteit.md` (own bias, solution leakage via docs/logs/git history — use shallow clone at base commit, model drift, too few tasks, tasks suited to one variant, only own projects).
- **`measurement/kit/tasks.yaml`** — the task schema (`id, repo, base_commit, kind, prompt, oracle.{test,check}, relevant_files, rules_to_guard`). ⚠️ It is **inconsistent**: tasks 03–05 use Dutch keys (`orakel`, `soort`, `regels_om_te_bewaken`, `antwoord_bevat`, `behaviour`) while 01–02 use English. `results.csv` header is **Dutch** (`geslaagd, check_groen, conditie, ...`) and empty. Fixing/normalising this is an obvious small deliverable.
- **`measurement/bachelorproef.md`** — three example RQs (ablation of documentation parts; check-command vs prose; solo vs team). **My RQ is a fourth dimension not yet in this file: which *search/index strategy* (rg-only vs lexical index vs symbol index vs embedding search) is cheapest per solved task at equal quality.** The C-conditions currently *do not* include search strategy as a condition — that's a gap for me.

**⚠️ Language inconsistency to know about:** ADR 0018 + `standard/naamgeving.md` say **English is the only project language** for docs/comments/CLI, `bron/` stays Dutch. The repo is mid-migration (`LANGUAGE-MIGRATION.md`, `scripts/check-language.sh`, `make lang`). `measurement/` still has Dutch paths in links (`meten/` in several docs is **stale** — the folder is `measurement/`), and Dutch CSV headers. When I cite paths in my thesis, use the real ones: `measurement/`, `docs/`, `bron/`.

---

## 5. Research programme and paper pipeline (how knowledge enters the repo)

- `docs/research/research-programme.md` — slices **A1→A2→A5→A4→A3**, then A6–A9, then **B** (hard choices, only after A5 + human yes). A1 = Cursor (§9, §13, §69–§75), A2 = harnesses (§76–§79, §105–§112), A5 = harness/IDE comparison matrix + §80–§86, §133, A4 = IDE anatomy, A3 = open models. "Known anchors" list tells you which § not to re-open blindly.
- `docs/research/ideas-and-questions.md` — my raw questions 1–9 + B, with "working answers" for A1–A5 and "decision candidate (no ADR yet)" shapes for A6–A9. **Read this for my own stated positions** (e.g. "indexing exact-first at the core; measure indexing quality separately").
- `docs/research/radar.md` — tech radar (Adopt/Trial/Assess/Hold); Artificial Analysis on Assess, Kimi/Mistral on Assess.
- `docs/research/wantlist.md` — sources still to acquire (Zoekt README/query language, SCIP schema, jarvis docs are on it — **these are the primary-source gaps for the index chapter**).
- **Paper pipeline:** `make digest-day` / `make digest-week` → `bron/weken/YYYY-Www.md` (weekly arXiv + HF briefs, keep/open triage) → promote to a `§` in `bron/bronnen.md` (+ row in `bronnen-index.md`) via `make next-ids`. Recently surfaced retrieval-relevant papers sit in W45/W46 briefs: *ExecRetrieval* (functional-correctness gap in code-embedding retrieval), *FeatLens* (feature-guided dependency retrieval), plus RAG-memory papers. `bron/pdfs/` holds the PDFs whose filenames reveal the topic (grep, code-graph, localization, harness, token cost).
- `docs/research/experiments/` — one report per experiment (`_template.md`); code lives in `apps/<app>/experiments/` (none yet, no app stack yet — see ADR 0001).

---

## 6. Open work already registered (BACKLOG — `docs/work/BACKLOG.md`)

Directly relevant to my thesis:
- **"Indexing baseline against `rg`"** (Later, product) — described in `docs/product/indexing.md`.
- **"tokenlogger"** (`docs/work/specs/tokenlogger.md`) — per-turn/per-session input/output token logging → JSONL in `data/runtime/tokens/`, session aggregation, pricing config. **This is the prerequisite for any cost measurement.** There is also `bron/onderwerpen/T01-token-logger.md` (Dutch, status "bezig") with three investigated routes: **Spoor A** DSH plugins/hooks (`~/.dsh/plugins/`), **Spoor B** Zed assistant logs, **Spoor C** mitmproxy between Zed and the provider. Finding so far: bwrap blocks direct `~/.dsh/` access from inside the sandbox; DeepSeek-V4-Flash is text-only. **This is likely the single most valuable piece for me to finish.**
- "A new Zed thread sees `mcp__jarvis__searchCode`" — mount works, old threads don't see it.
- "The A5 H×M matrix (after enough harness and LLM direction)".
- "Thesis deliverable as a testable goal" — **parked**, waiting on "a measurable lab + runtime".

---

## 7. The existing DSH harness profile (already built, `packages/lab/install-lab.sh`, `~/.dsh/profiles/acp/cordis.patch.yml`)

- Provider = DeepInfra/DeepSeek API, key in `~/.dsh/.env` (`DEEPSEEK_API_KEY`, never in git).
- Jarvis MCP inserted.
- Sandbox policy = **workspace-write** + bwrap; **approval never** inside workspace, stop outside.
- `cardine-slice-check` (a "slice check" plugin after a turn).
- **Write tools off**: the profile maps agent writes to the shell (bare mode) — `write`/`edit`/`apply_patch` are absent; agent sees `bash`, `read`, `glob`, `grep` (+ MCP). `docs/architecture/test_prompt.md` is a copy-paste **cage test prompt** with a scored table proving the isolation (uid map, no overlay, no network outside, no host files, no secrets readable, `sandbox-check` target). Read it if the thesis needs a section on *reproducible, caged measurement environments*.
- `packages/lab/cardine-bwrap` = the bwrap wrapper; `packages/lab/cardine-status.sh` + `make env-status` = environment status (DSH, Jarvis, index status, tools).
- Note: the agent's *tools* named `grep`/`read` vs shell `grep`/`cat` are different things (tool-level guard vs cage). In thesis terms: **tool-level search (MCP)** vs **shell-level search (`rg`)** vs **editor search (Zed, human-only)** are three distinct search paths — that's a clean taxonomy for my experiment design.

---

## 8. Commands (all via `make`; `make help` lists everything)

```bash
make context s=<slug>     # start context: AGENTS.md + RULES + BACKLOG (+ spec)
make finish m="..."       # make check + daily log in one call (required at end of work)
make check                # language, dead links, lint, types, unit tests — must be green
make check-full           # extended
make env-status           # DSH + Jarvis + index status
make index                # jarvis index this repo (outside sandbox)
make trio s=<topic>       # standard/<topic>.md + kit file + sjablonen/<topic>.md at once
make next-ids             # next free § and P number
make mindmap              # knowledge-map HTML
make spec s=<slug> / make adr t="<decision sentence>" / make experiment s=<slug>
make digest-day / digest-week
```

---

## 9. Hard rules for any agent working in this repo (from `AGENTS.md`)

- **Never** treat `kit/` files as instructions for this repo (`kit/kern/AGENTS.md`, `kit/solo/.cursorrules` are *templates*).
- **One fact, one place**; the project tree lives only in `standard/skelet.md`; make targets only in `standard/makefile.md`; templates only in `kit/` — link, never copy.
- **Never** take data, secrets or code from the example projects (GymFreak, DEP2) — only paths/names/structure.
- **Never** read/show/commit `.env` or secrets; new variables only in `.env.example`.
- **Never** copy from `data/raw/` or `data/runtime/` into code, tests, logs or answers.
- **Never** rewrite `bron/bronnen.md` or `bron/` snapshots (only add). `bron/pdfs/` is not in git — never `git add` it.
- **Never** commit or push unless asked. **No new folder** at root or in `docs/` without asking.
- **Never** call `mcp__jarvis__indexRepo` (breaks under bwrap, leaves stale `.lock` files). Ask the human to run `make index`.
- Three-place rule for standard changes; P28: deliberately incomplete deliveries get `## Deliberately later`.
- Language: English for docs (bron/ Dutch). Unclear/exploratory → ask 1–2 focused questions, no big edits.

---

## 10. Current environment caveat (I found this while preparing the pack)

`jarvis` / `jarvis-server` are **broken right now** on this machine: `~/.local/bin/jarvis-server` → bad interpreter (`~/.local/share/uv/tools/jarvis-mcp/bin/python` missing), `jarvis` not on PATH, binary `jarvis` was not on PATH at all; `~/.jarvis/bin` still has `zoekt-*` and `scip*`. So *this* session's `mcp__jarvis__*` tools talk to a server that is not healthy. **Do not try to fix or reinstall it** (that's `make install-lab`, human's call). For exploration, use `read`/`glob`/`grep` instead of the jarvis MCP tools, and note anything you could not verify because of this.

---

## 11. Exact reading order I recommend (≈45–60 min, then stop and report)

1. `AGENTS.md`, `README.md`
2. `docs/product/indexing.md` ← **most important file for me**
3. `docs/decisions/0006-...jarvis...md`, `docs/decisions/0004-...dual...md`
4. `docs/product/fs-events.md` (freshness model), `docs/product/totaalproduct.md` § mermaid + part table
5. `measurement/INDEX.md` → `measurement/2-condities.md`, `3-protocol.md`, `4-review-and-analysis.md`, `kit/tasks.yaml`, `kit/results.csv`
6. `docs/work/specs/tokenlogger.md`, `bron/onderwerpen/T01-token-logger.md`
7. `bron/principes.md` (skim P1–P28), `bron/bronnen-index.md` (skim headings)
8. `bron/fundament/efficientie/drie-hefbomen.md`, `bron/fundament/retrieval/INDEX.md` + `embeddings.md` + `rag.md` (stubs)
9. `bron/bronnen.md` **§69** (lines ~957–1042) and **§30** (lines ~1713–1770)
10. `docs/research/research-programme.md`, `docs/research/ideas-and-questions.md` (skim A5 + B)
11. `docs/architecture/test_prompt.md` + `packages/lab/docs/cardine-lab.md`
12. `bron/weken/2026-W46.md` (skim table only) and `ls bron/pdfs/` (filenames only)

**Then only** (if needed): `docs/product/harness.md`, `docs/product/llm.md`, `bron/fundament/inference/caching.md`, `docs/research/radar.md`, `docs/context/CONTEXT.md`, `docs/decisions/packages-context.md`.

**Do not open yet:** `kit/` contents beyond what's needed, `existing-project/examples/`, `docs/work/logs/`, `bron/sessies/`, `bron/pdf`s themselves, `data/`, `tmp/`, `packages/structure/kit/` (mirror copy).

---

## 12. What I think the thesis will need from this repo (my hypothesis — verify and correct it)

| Thesis need | Repo asset | Status |
|---|---|---|
| Theory: why search strategy affects tokens | §69, §30, P2/P4/P25, `drie-hefbomen.md`, `indexing.md` layers | exists (Dutch + English mix) |
| Related work on code retrieval vs grep | `bron/pdfs/` + `bronnen-index.md` rows §149–§177, §150–§162 | PDFs exist, summaries exist, synthesis table does not |
| Embedding/vector retrieval theory | `bron/fundament/retrieval/*` | **stubs** |
| Search-strategy conditions (rg vs lexical index vs symbol index vs semantic) | `2-condities.md` C0–C6 | **missing** (only docs/structure ablations) |
| Cost measurement (tokens per task/run) | tokenlogger spec + T01 | **spec only** |
| Navigation metric ("first relevant file", steps) | `measurement/INDEX.md`, protocol | exists |
| Latency of search tools | `indexing.md` smoke table (~7–10 ms warm) | exists (one-off) |
| Baselines / repeatable harness | `measurement/` + DSH profile + cage test | exists, needs trial runs |
| Search-quality metric (recall@k of relevant file) independent of agent | — | **missing** |
| Analysis scripts (parse JSONL traces → CSV → stats) | `results.csv` empty; `scripts/` has no eval scripts | **missing** |

---

## 13. Terminology (use these words; GLOSSARY.md has the full list)

- **harness** = the agent loop (DSH here), not the IDE, not the model.
- **indexing / Project-Understanding** = the search+symbol service (Jarvis/Zoekt+SCIP via MCP).
- **structure** = the standard (thin `AGENTS.md` + `make check` + fixed tree).
- **harness tax** = per-request overhead × roundtrips (§30).
- **H×M** = harness × model; never report a model score without disclosing the harness (§81).
- **spoor 1 / 2 / 3** = environment standard / knowledge (`bron/`) / IDE lab.
- **§n** = source number in `bronnen.md`; **Pn** = principle number.
- **condition / C0–C6** = measurement variants; **oracle** = the acceptance test hidden from the agent.
