# CHANGELOG

The notes of the versions after 1.4.0 are in [Releases](https://github.com/maumneto/TemplateBeamerUFC/releases).

## [1.0.0] - 2021-01-04
### Added
- It added the `libs` folder that have this files:
  - code-style.tex
  - emblemufc.pdf
  - logoUFCbackground.png
  - preamble.tex
  - ufc_format.cls
- It added the `code` folder with some example codes
  - helloworld.java
  - index.html
  - main.py
  - source.c
- It was add the `.gitignore` file

## [1.1.0] - 2021-01-10
### Fixed
- Fixed the bug of multi-columns.
- Algorithms colors

### Added
- It added the command `\source{}` in the figures.

## [1.2.0] - 2021-01-15
### Fixed
- Adjustment of the documentation
- Adjustment of the `code_styles.tex` file

## [1.3.0] - 2021-01-22
### Added
- It added a new command: `\email{}`
- It added a new default slide (the last slide)

### Fixed
- Adjustment the 'Sumario' slide for two columns
- Fixed the reference's slide bug

## [1.3.1] - 2024-02-26
### Added
- Added a CITATION.cff file [suggested by Joao Pedro Holanda - https://github.com/Joao-Pedro-P-Holanda]
- Added the `.github/release.yml` file

## [1.4.0] - 2026-12-27
### Added
- Options `square` (4:3) and `widescreen` (16:9) to choose the shape of the slides
- Type `aula`, with its own title slide, blocks for objectives, exercises and solutions that can be hidden, and the example `aula.tex`
- Type `seminario`, with its own title slide and the example `seminario.tex`
- Type `defesa` (TCC, master's and doctorate), with its own title slide and the example `defesa.tex`
- Beamer options (`aspectratio=169`, `12pt`, `handout`, ...) can be given in `\documentclass`
- `\emph` and `\example` accept overlays, such as `\emph<2>{...}`

### Changed
- Color palette extracted from the UFC coat of arms, also used in the codes
- The background image is lighter, and `\backgroundopacity` sets its opacity
- New flat design: title slide, slide titles, footer with progress bar, blocks, boxes and codes
- Fira Sans and Fira Mono fonts when they are installed, otherwise Helvetica
- The section is shown above the slide title, in place of the navigation bar

### Fixed
- Logo position in the footer in any aspect ratio
- Accented characters in codes (`listings`) with pdfLaTeX
- The `example` environment of Beamer works again
- Contrast of the text over the yellow background in the footer
- Mistakes in the example, in the DOI of `references.bib` and in the pseudocode of the README
