# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Community opinion paper by de-RSE e.V. (Society for Research Software in Germany) on "AI in Research Software Engineering". This is a collaborative LaTeX paper, not a software project.

## Build Commands

Generate contributor list from YAML metadata:
```
python3 contributors.py
```

Build the paper PDF:
```
latexmk -pdflatex paper.tex
```

Build everything (contributors + paper):
```
make
```

Clean build artifacts:
```
make clean
```

Python dependencies (jinja2, pyyaml) are in `requirements.txt`. A `.venv` exists in the repo root.

## CI

- **paper.yml**: Builds contributors, compiles PDF on every push/PR to main.
- **SpellCheck.yml**: Runs `typos` spell checker on `paper.tex` for PRs. Config in `.typos.toml` (British English locale).

## Architecture

- `paper.tex` — Main LaTeX document. All paper content goes here.
- `contributors.yml` — Author metadata (name, affiliations, ORCID, tier). Add new authors here.
- `contributors.py` — Generates `contributors.tex` from `contributors.yml` + `contributors.tex.j2` (Jinja2 template). Sorts authors by tier then last name.
- `contributors.tex` — **Auto-generated, do not edit directly.** Run `python3 contributors.py` to regenerate.
- `bibliography.bib` / `positionpaper.bib` — BibLaTeX references.
- `rorlink.sty` — Custom LaTeX package for ROR (Research Organization Registry) links.

## Writing Conventions

- **British English** (e.g. "synergise" not "synergize").
- Add a **line break after each sentence** in the LaTeX source.
- Use `\eg` and `\ie` macros instead of raw "e.g." / "i.e.".
