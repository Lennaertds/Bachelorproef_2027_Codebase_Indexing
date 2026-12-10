# Bachelorproef 2027 — Codebase Indexing. `make` toont alle targets.
# Patroon: Agent_Engineering kit/kern/Makefile (docs/research-repo, nog zonder apps/).

SHELL := bash
.SHELLFLAGS := -eu -o pipefail -c
.DEFAULT_GOAL := help
MAKEFLAGS += --no-print-directory

TODAY := $(shell date +%F)
SLUG = iconv -f utf-8 -t ascii//TRANSLIT | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+|-+$$//g'

TOOLS := git make bash
CHECK := check-docs
CLEAN :=

-include $(sort $(wildcard apps/*/app.mk))
-include local.mk

.PHONY: help doctor check check-full links check-docs docs-health \
	adr spec log experiment report clean

##@ Starten
help: ## dit overzicht
	@awk 'BEGIN {FS = ":[^#]*## "} /^##@/ {printf "\n%s\n", substr($$0, 5)} /^[a-zA-Z0-9_-]+:.*## / {printf "  %-18s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

doctor: ## nagaan of basis-tools aanwezig zijn
	@missing=0; for tool in $(sort $(TOOLS)); do \
	  if command -v $$tool >/dev/null; then echo "ok    $$tool"; else echo "MIST  $$tool"; missing=1; fi; \
	done; exit $$missing

##@ Controleren
check: links $(CHECK) ## dode links + docs-skelet; moet groen zijn vóór afronden
	@echo "make check: groen"

check-full: check ## nu gelijk aan check; later + eval/pilot-checks
	@echo "make check-full: groen"

# Mappen die bewust buiten de linkcheck vallen: de sibling-symlinks bestaan alleen naast de sibling-repo's.
# (Het Cardine-pack valt binnenkort weg; zie ADR 0010.)
# Mappen die bewust buiten de linkcheck vallen: de sibling-symlinks bestaan alleen naast de sibling-repo's.
# Daarnaast worden links naar de siblings zelf stilzwijgend overgeslagen; ze zijn correct op de ontwikkelmachine.
LINK_IGNORE := --exclude bron --exclude IDE_Agentic --exclude Agent_Engineering
LINK_IGNORE += --ignore-link ../Agent_Engineering/ --ignore-link ../IDE_Agentic/

links: ## dode relatieve links in alle Markdown-bestanden
	@echo "Uitgesloten mappen en genegeerde linkprefixen (siblings): bron, IDE_Agentic, Agent_Engineering"
	@bash scripts/check-links.sh . $(LINK_IGNORE)

check-docs: ## kernbestanden, BACKLOG-koppen, geen verouderde docs-paden
	@bash scripts/check-docs.sh

docs-health: links ## onderhoud: dode links, AGENTS-lengte, oudste docs
	@echo "AGENTS.md (richtlijn: root ≤ 70 regels):"
	@find . -name AGENTS.md -not -path '*/.git/*' -exec wc -l {} + | sort -n
	@echo
	@echo "Docs die het langst niet gewijzigd zijn:"
	@git ls-files 'docs/*.md' 'docs/**/*.md' 2>/dev/null | while read -r file; do \
	  echo "$$(git log -1 --format=%cs -- "$$file" 2>/dev/null || echo onbekend)  $$file"; \
	done | sort | head -n 15 || true

##@ Docs en werk
adr: ## nieuwe ADR: make adr t="Exact-first is de default retrieval"
	@test -n "$(t)" || { echo 'gebruik: make adr t="besluit als zin"' >&2; exit 1; }
	@mkdir -p docs/decisions
	@last=$$(ls docs/decisions 2>/dev/null | grep -oE '^[0-9]{4}' | sort | tail -n 1 || true); \
	number=$$(printf '%04d' $$((10#$${last:-0} + 1))); \
	file="docs/decisions/$$number-$$(printf '%s' "$(t)" | $(SLUG)).md"; \
	sed -e "s|^# NNNN — .*|# $$number — $(t)|" -e "s|YYYY-MM-DD|$(TODAY)|" docs/decisions/_template.md >"$$file"; \
	echo "$$file"

spec: ## nieuwe spec + BACKLOG-regel: make spec s=takenlijst
	@test -n "$(s)" || { echo 'gebruik: make spec s=<slug>' >&2; exit 1; }
	@test -d docs/work/specs || { echo "Geen docs/work/specs/." >&2; exit 1; }
	@file="docs/work/specs/$(s).md"; \
	test ! -e "$$file" || { echo "bestaat al: $$file" >&2; exit 1; }; \
	sed "s|<slug>|$(s)|g" docs/work/specs/_template.md >"$$file"; \
	sed -i -e '/^## Nu/,/^## /{/^|-/a\' -e '| [$(s)](specs/$(s).md) | <categorie> | open |' -e '}' docs/work/BACKLOG.md; \
	echo "$$file"

log: ## dag-log van vandaag (als hij nog niet bestaat) en pad tonen
	@test -d docs/work/logs || { echo "Geen docs/work/logs/." >&2; exit 1; }
	@file="docs/work/logs/$(TODAY).md"; \
	test -e "$$file" || sed "s|YYYY-MM-DD|$(TODAY)|" docs/work/logs/_template.md >"$$file"; \
	echo "$$file"

experiment: ## experimentverslag: make experiment s=i0-vs-i2-pilot
	@test -n "$(s)" || { echo 'gebruik: make experiment s=<slug>' >&2; exit 1; }
	@mkdir -p docs/research/experiments
	@test -f docs/research/experiments/_template.md || { echo "Geen experiments/_template.md." >&2; exit 1; }
	@file="docs/research/experiments/$(TODAY)-$(s).md"; \
	test -e "$$file" || sed -e "s|YYYY-MM-DD|$(TODAY)|g" -e "s|<slug>|$(s)|g" docs/research/experiments/_template.md >"$$file"; \
	echo "$$file"

##@ Bachelorproef-PDF
report: ## bachelorproef compileren met latexmk -xelatex in report/voorstel/
	@cd report/voorstel && latexmk -xelatex DeSchepperLennaert-BPvoorstel.tex

##@ Opruimen
clean: $(CLEAN) ## tmp/ leegmaken (geen docs of research wissen)
	rm -rf tmp report/output
	mkdir -p tmp
	@echo "tmp/ leeg"
