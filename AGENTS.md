# Rules for editing this paper

This template must stay easy to migrate to NeurIPS, ICML and ICLR templates.
Content written here should compile there after copying `sections/`, `paper.bib`,
`macro.tex` and the portable preamble block of `paper.tex`.

## Where things go
- `kaist-ai.cls`: theme only (fonts, page layout, header/footer, title and section style, natbib).
  Do not add packages or macros here that the content depends on.
- `paper.tex`, portable preamble block: every package the content needs.
  Add new packages there, with a short comment on the right.
- `macro.tex`: the few macros the content uses. Prefer standard LaTeX over new macros.
- `sections/*.tex`: the content.

## Writing content
- Use only standard LaTeX and packages from the portable preamble.
- Do not use class-only commands (`\correspondingauthor`, `\reportnumber`, `\paperurl`, `\email`)
  outside the title block of `paper.tex`.
- Cite with `\citet` / `\citep`; reference with `\cref` / `\Cref`.
- Size figures and tables with `\linewidth`, not `\textwidth` (ICML is two-column).
- Use `algorithm` + `algpseudocode`, not `algorithmic`.
- Do not change fonts, margins, spacing or caption style inside the content.
- Compile with pdfLaTeX (arXiv does not support XeLaTeX); do not use packages that need
  `-shell-escape` (e.g., `minted`).
