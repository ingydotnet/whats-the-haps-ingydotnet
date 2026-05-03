SHELL := bash

M := .cache/makes
$(shell [ -d $M ] || git clone -q https://github.com/makeplus/makes $M)
include $M/init.mk

ifeq ($(wildcard ../whats-the-haps/plugin),)
HAPS := .cache/whats-the-haps
$(shell [ -d $(HAPS) ] || \
  git clone -q https://github.com/whats-the-haps/whats-the-haps $(HAPS))
else
HAPS := ../whats-the-haps
endif

CLAUDE-MODE := full

include $M/claude.mk

HAPS-PROMPT := Generate this week of the newspaper issue

CLAUDE-FLAGS := \
  --allowedTools 'Bash(gh:*)' \
  --allowedTools 'Bash(curl:*)' \
  --allowedTools Read \
  --allowedTools Write \
  --allowedTools Glob \
  --allowedTools Grep \
  --allowedTools WebFetch \

news: $(CLAUDE-READY)
	$(CLAUDE) $(CLAUDE-FLAGS) -p "$(HAPS-PROMPT)"

site:
	git worktree add -f site gh-pages

publish:
	cd site && \
	  git add -A && \
	  git diff --cached --quiet || \
	  ( git commit -q -m "Publish $$(date +%Y-%m-%d)" && \
	    git push origin gh-pages )

SERVE-PORT ?= 8000

serve:
	python3 -m http.server $(SERVE-PORT) -d site
