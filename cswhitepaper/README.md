---
title: README
aliases: README
linter-yaml-title-alias: README
date created: Monday, October 12th 2026, 12:22:57 am
date modified: Wednesday, October 14th 2026, 3:27:55 am
---

<!-- @format -->

## cswhitepaper 5.3

A style for collaborative white papers and technical reports. It combines ruled theorem formatting, author notes, revision markers, and draft or final modes.

### Requirements

- Works with `article` and `report` classes. Not designed for `book` or `beamer`.
- Do not load `amsthm` or `thmtools`. The package contains its own `ntheorem` setup.
- Loads `babel` without language options. Choose document languages through the class options or load `babel` explicitly before `cswhitepaper`.

### Usage

```latex
\usepackage[options]{cswhitepaper}
```

### Minimal Example

```latex
\documentclass{article}
\usepackage[draft]{cswhitepaper}
\documentaccentcolor{NavyBlue}

\begin{document}
\section{Introduction}

\todo{Expand this section before submission.}

\parhead{Methodology} We follow a standard reduction argument.

\begin{theorem}[Main Result]
    \label{thm:main}
    The construction is secure under the LWE assumption.
\end{theorem}

\begin{proof}
    \missing{Write the full reduction here.}
\end{proof}
\end{document}
```

### Options

| Option                   | Effect                                                                                                                                   |
| ------------------------ | ---------------------------------------------------------------------------------------------------------------------------------------- |
| `draft` or `draft=true`  | Enables notes, revision highlights, and margin markers, including markers for unresolved references.                                     |
| `final` or `draft=false` | Uses the default final form. The package prints `\added` and `\changed` as ordinary text and hides deletions, notes, and margin markers. |

### API

#### Global configuration

- `\documentaccentcolor{color}`: sets the primary accent color used for ruled lines, section headings, theorem decorations, and hyperref links. Call once in the preamble. Accepts any color name known to `xcolor`. Default: `SteelBlue4`.

#### Sectioning

- `\parhead{text}`: bold inline heading with automatic trailing period. Use in place of `\paragraph` for named steps, cases, or subsections that do not warrant a numbered heading.
- `\subparhead{text}`: small-caps inline heading with automatic trailing period. Use for finer-grained structure below `\parhead`.

#### Annotation commands

General annotations:

- `\todo{text}`: inline todo marker in a bright color with a margin flag. Use for items that must be addressed before submission.
- `\fixme{text}`: inline fixme marker, visually distinct from `\todo`. Use for known errors or broken content.
- `\query{text}`: question to be resolved, rendered in a different color. Use to flag something you are unsure about.
- `\notes{text}`: general inline note, lower priority than todo/fixme. Use for reminders and future improvements.
- `\missing{text}`: placeholder for content not yet written, rendered in a distinctive warning color. Use inside theorem bodies, proof skeletons, or section stubs.

Revision tracking:

- `\added{text}`: marks newly added text in green. Use when incorporating reviewer feedback or co-author additions.
- `\changed{text}`: marks revised text in orange. Use for sections that have been rewritten since a previous draft.
- `\removed{text}`: marks text to be deleted in red strikethrough. Use to propose a deletion for co-author review before committing it.

Per-author markers:

- Define each collaborator’s command with `\newguymarker{\cmd}{label}{color}` in the preamble, then use `\cmd{text}` in the document. The macro accepts a control sequence such as `\agni` or a bare name such as `agni`. In draft mode, the package colors the annotation, adds the author label, and marks the margin.

```latex
\newguymarker{\agni}{Agni}{RoyalBlue}
\newguymarker{\matteo}{Matteo}{BrickRed}

% In the document:
\agni{I think this proof needs another case.}
\matteo{Agreed, I will handle it.}
```

### Theorem Environments

`cswhitepaper` provides a complete theorem suite with ruled aesthetics controlled by `\documentaccentcolor`:

**Theorem-like:** `theorem`, `lemma`, `corollary`, `proposition`, `claim`, `conjecture`, `fact`

**Definition-like:** `definition`, `notation`, `protocol`, `problem`, `construction`

**Remark-like:** `remark`, `note`, `example`, `observation`, `openproblem`

**Proof-style:** `proof`, `proofsketch`, `proofidea`, `proofofclaim`

All environments are numbered per section, accept optional titles, and are registered with `cleveref`. The package declares them directly with a self-contained `ntheorem` setup.

`\setqedsymbol{symbol}` changes the proof-end symbol, and `\settheoremendsymbol{symbol}` changes theorem-end markers where those markers are used. The capitalized forms remain available as compatibility aliases.

### Caveats

- The `final` option suppresses annotations entirely: it does not warn about unfilled `\missing{}` or unresolved `\todo{}` calls. Run a `draft` build and search the PDF for annotation markers before switching to `final`.
- `\newguymarker` defines a new command at call time. If two authors call it with the same command name, the second definition silently overwrites the first. Use distinct command names per author.
- Do not load `amsthm` or `thmtools` before or after this package.
- Revision tracking commands (`\added`, `\changed`, `\removed`) render in `draft` mode only. In `final` mode, `\added` and `\changed` render their argument as plain text; `\removed` renders nothing. This means `\removed{text}` actually removes the text from the final output, which is intentional but requires care: do not use `\removed` for text you might want to keep.

### License

LaTeX Project Public License v1.3c.

### Author

Agni Datta: [agni-datta/csLaTeX](https://github.com/agni-datta/csLaTeX)
