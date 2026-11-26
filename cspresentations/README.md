---
title: README
aliases: README
linter-yaml-title-alias: README
date created: Monday, October 12th 2026, 12:22:57 am
date modified: 2026-11-26
---

<!-- @format -->

## cspresentation 4.1.0

A flat Nord theme for Beamer. Select `dark` for Polar Night slides with Beamer’s native sans-serif text, Computer Modern Sans mathematics, and full-width Frost rules below titles. The default uses Snow Storm slides with Inter. Blocks use typography and spacing for hierarchy, and the footer shows the frame number.

### Quick start

Copy `cspresentation.sty` beside the deck or install it in a personal TEXMF tree. Load it after the Beamer class.

```latex
\documentclass[aspectratio=169,t]{beamer}
\usepackage[dark]{cspresentation}

\title{Random Walks on Finite Graphs}
\subtitle{Stationarity and mixing}
\author{Agni Datta}
\date{}

\begin{document}
\maketitle

\begin{frame}{A walk as a matrix}
    The transition matrix \(P\) describes one step of the walk.
    \[
        P(u,v)=\frac{1}{\deg(u)}
        \qquad \text{when } u\sim v.
    \]
    \begin{block}{Stationarity}
        A distribution \(\pi\) is stationary if \(\pi P=\pi\).
    \end{block}
\end{frame}

\end{document}
```

Use `latexmk -pdf slides.tex` for the example. In the dark theme, pdfLaTeX uses Computer Modern Sans for text, while LuaLaTeX and XeLaTeX use Latin Modern Sans. The `sansmathfonts` package supplies the math fonts for all three engines.

Omit `dark` to use Inter. Use `latexmk -lualatex slides.tex` for the OpenType build. XeLaTeX and pdfLaTeX are also supported.

- LuaLaTeX and XeLaTeX use the Inter OpenType faces, with regular and semibold text weights. Inter also supplies ordinary mathematical letters and numerals. Fira Math supplies operators, extensible delimiters, and the other mathematical glyphs. Install Beamer, PGF/TikZ, Inter, Fira Math, `fontspec`, and `unicode-math` through your TeX distribution. [Fira Math](https://firamath.github.io/)
- pdfLaTeX uses the Type 1 Inter faces and the math fonts provided by `sansmathfonts`. Install Beamer, PGF/TikZ, `inter`, and `sansmathfonts` through your TeX distribution.

### Presenter notes

Add `notes` to the package options to build a presenter PDF with each slide on the left and its Beamer `\note{...}` text on the right. Omit `notes` for the audience PDF. To select notes at build time, pass `-usepretex='\PassOptionsToPackage{notes}{cspresentation}'` to latexmk.

### Palette

The theme defines all 16 Nord colors for use with `xcolor` and TikZ. Use `nordForeground`, `nordBackground`, `nordMuted`, `nordAccent`, `nordRule`, `nordAlert`, `nordPositive`, and `nordCaution` for colors that follow the selected theme. [Nord palette](https://www.nordtheme.com/docs/colors-and-palettes/)

| Family      | Color names                                                      |
| ----------- | ---------------------------------------------------------------- |
| Polar Night | `nordDark0`, `nordDark1`, `nordDark2`, `nordDark3`               |
| Snow Storm  | `nordSnow0`, `nordSnow1`, `nordSnow2`                            |
| Frost       | `nordFrost0`, `nordFrost1`, `nordFrost2`, `nordFrost3`           |
| Aurora      | `nordRed`, `nordOrange`, `nordYellow`, `nordGreen`, `nordPurple` |

### Slide commands

| Command                                         | Appearance                                                                         |
| ----------------------------------------------- | ---------------------------------------------------------------------------------- |
| `\kw{text}`                                     | Semibold Frost accent                                                              |
| `\slidegood{text}`, `\bad{text}`, `\warn{text}` | Green, red, and orange accents                                                     |
| `\code{text}`                                   | Inline monospace text                                                              |
| `\citeref{text}`                                | Small, muted reference in brackets                                                 |
| `\slidesource{text}`, `\slidesource*{text}`      | Unnumbered attribution, with the star omitting the “Source:” label                 |
| `\reveal{2-}{text}`                             | Accent text visible from overlay 2 onward, with space reserved on earlier overlays |
| `\csrule`                                       | Thin Frost rule across the current line width                                      |

`\good{text}` and `\source{text}` remain slide commands when their names are available. Use `\slidegood{text}` and `\slidesource{text}` alongside `tcscrypto`, which defines `\good` and `\source` as notation.

Use `\sectionpage`, `\subsectionpage`, or `\partpage` inside a plain frame to add a divider. `[plain,c,noframenumbering]` gives a centered statement slide or divider outside the frame count. When migrating a Metropolis deck, remove its `\metroset` settings and use these native Beamer frame options for former `[standout]` frames.

### TikZ

The styles `mainnode`, `ideabox`, and `keybox` distinguish labels through weight and color. Use `darrow` for a Frost arrow. The package loads `arrows.meta` and `positioning`. Load any extra TikZ libraries or table packages used by the deck in its preamble.

### License

Agni Datta. LaTeX Project Public License v1.3c. [csLaTeX repository](https://github.com/agni-datta/csLaTeX)
