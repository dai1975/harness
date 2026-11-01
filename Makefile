#DAIK=./daik/daik
DAIK=./worktree-base/daik/daik

help:
	@echo "make <init | packs>"

init:
	$(DAIK) site init --lang ja --workflow standard --tracker github-issues

init-run: worktree-base
	$(DAIK) site init --lang ja --workflow standard --tracker github-issues --wet-run
	test -e AGENTS.md || cp .daik/daik-AGENTS.md.template AGENTS.md
	test -e worktree-base/daik || git submodule add -b main git@github.com:dai1975/daik worktree-base/daik

validate:
	$(DAIK) site validate
	$(DAIK) site doctor

worktree-base:
	mkdir worktree-base

packs:
	$(DAIK) site packs


     
