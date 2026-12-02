# KAIST AI Technical Report Template

A LaTeX template for KAIST AI technical reports on arXiv.

## Usage
1. Upload this repository to Overleaf (or clone it locally).
2. Set the compiler to **pdfLaTeX**.
3. Edit the title block in `paper.tex` and write the content in `sections/`.

Title block commands:

| Command | Shown at |
|---|---|
| `\title{...}` | Title, and header of later pages |
| `\author[1,*]{...}`, `\affil[1]{...}` | Authors and affiliations ([authblk](https://ctan.org/pkg/authblk)) |
| `\correspondingauthor{...}` | First page, bottom left |
| `\reportnumber{...}` | First page, bottom right |
| `\paperurl{...}` | First page, top right |

## Files
| File | Role |
|---|---|
| `kaist-ai.cls` | Theme: fonts, layout, header/footer, title and section style |
| `paper.tex` | Portable preamble (packages), title block, section list |
| `macro.tex` | Custom macros |
| `sections/` | Content |
| `paper.bib` | References |
| `AGENTS.md` | Rules for LLM agents editing this paper |

## Migrating to NeurIPS / ICML / ICLR
1. Download the conference template.
2. Copy `sections/`, `paper.bib` and `macro.tex`.
3. In the conference `.tex`, replace its `\usepackage` lines with the portable preamble block of `paper.tex`.
4. Rewrite the title and author block in the conference syntax.

Notes:
- `natbib` is not in the portable block because conference styles load it themselves.
- ICML ships `algorithmic`, which conflicts with `algpseudocode`; remove the `algorithmic` line.
- ICML is two-column: use `figure*` / `table*` for wide floats.
- `\correspondingauthor`, `\reportnumber`, `\paperurl` and `\email` exist only in this class.

## License
`kaist-ai.cls` is derived from the UC Berkeley RAIL tech report template, itself based on the
Google DeepMind tech report template, and is released under
[CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
