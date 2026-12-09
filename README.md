<p align="center">
  <img src="./assets/banner.jpg" alt="texcraft — LaTeX Templates & Style Packages" width="100%" />
</p>

# texcraft

Personal collection of LaTeX templates, style packages, and helper scripts for lecture notes, problem sets, and papers.

## What is inside

Each directory separates reusable packages from starter files and upstream archives:

- **texmf/tex/latex**: TDS-compliant packages (`cmt`, `academic-math`, `bmc`, `cookie-beamer`)
- **starters**: minimal `.tex` starting points (`notes`, `pset`, `paper`, `cmt-report`, `skeleton`)
- **bin**: helper scripts (`newtex` and `buildtex`) for Windows PowerShell
- **collections**: upstream template bundles (`SeniorMars`, `BMC-docs`, `Soham`)
- **docs**: writing protocols and KaTeX/LaTeX macro notes

## Set up global package access

Registering `texmf` lets `pdflatex`, `lualatex`, and `xelatex` resolve `\usepackage{cmt}`, `\usepackage{academic-math}`, `\documentclass{bmc}`, and `\usetheme{cookie}` from any directory without copying style files.

- **Linux / macOS (TeX Live):** symlink `texmf/tex/latex` into `$(kpsewhich -var-value=TEXMFHOME)/tex/latex/` and run `mktexlsr`.
- **Windows (MiKTeX):** run from the repository root, then add `$PWD\bin` to your User `PATH`:

```powershell
initexmf --register-root="$PWD\texmf"
initexmf --update-fndb
```

## Create and build documents

Run `newtex` from any project directory to copy a starter, then compile it with `buildtex`:

```powershell
# List available starters
newtex

# Create a problem set or lecture note in the current directory
newtex pset Sheet01
newtex notes Lecture02

# Compile in two passes and remove auxiliary files
buildtex Sheet01.tex
buildtex Lecture02.tex -Engine lualatex
```

Pass `-KeepAux` to `buildtex` when you want to inspect `.aux` or `.log` files after a run.

## Credits

The `collections/` and `texmf/` packages build on open-source work from these repositories:

- **CMT & Cookie Beamer** by SeniorMars: [SeniorMars/dotfiles (`latex_template`)](https://github.com/SeniorMars/dotfiles/tree/main/latex_template), itself drawing on [tecosaur/BMC](https://github.com/tecosaur/BMC) and [lambdasolver/LaTeX](https://github.com/lambdasolver/LaTeX)
- **BMC (Bespoke, Multifunctional Class)** by tecosaur: [tecosaur/BMC](https://github.com/tecosaur/BMC), inspired by [HarveySheppard/yLaTeX](https://github.com/HarveySheppard/yLaTeX)
- **LaTeX-Works** by Soham Chatteerjee (MIT License, 2023): curated `Homework_Template`, `Beamer`, `Book` (including `LatHex Forta`), and `CV` (including `autoCV`) templates
