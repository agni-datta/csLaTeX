# csLaTeX

These are the LaTeX packages that every paper, note and document in the workspace loads, for mathematics, complexity and cryptography, lectures, CVs and even fiction. Each one sits in its own folder with a short guide, and they all need a LaTeX kernel from June 2022 or later, because they are written in its LaTeX3 layer.

The papers carry copies of these files. So change a package here, bump its version, and let csLaTeXMCP deploy it, rather than editing a copy inside a paper.

## Packages

| Package                                     | Version | Purpose                                                              |
| ------------------------------------------- | ------- | -------------------------------------------------------------------- |
| [aldine](aldine/README.md)                  | 1.1.0   | Fiction books in Weise QT at 6 by 9 inches.                          |
| [codelines](codelines/README.md)            | 2.2.0   | Pseudocode with nested line numbering and references.                |
| [csmath](csmath/README.md)                  | 1.3.3   | Mathematics, fonts, theorems and optional document features.         |
| [csdeferproofs](csdeferproofs/README.md)    | 3.1.0   | Inline proofs or proofs deferred to an appendix.                     |
| [csextras](csextras/README.md)              | 2.1.0   | Optional tables, diagrams, lists, bibliography and other utilities.  |
| [cslecture](cslecture/README.md)            | 4.0.2   | Individual lectures, course books and scribe notes.                  |
| [cspresentation](cspresentations/README.md) | 4.1.1   | Flat Nord Beamer themes with sans-serif text and mathematics.        |
| [csresume](csresume/README.md)              | 5.15.0  | Academic CVs and résumés.                                            |
| [csthesis](csthesis/README.md)              | 1.1.0   | Classic and Nord thesis layouts with title pages and contents.       |
| [csthm](csthm/README.md)                    | 4.2.3   | Theorem and proof environments.                                      |
| [cswhitepaper](cswhitepaper/README.md)      | 5.3     | Technical reports and author annotations.                            |
| [eudoxus](eudoxus/README.md)                | 2.1.0   | An independent pdfLaTeX mathematics framework.                       |
| [llncscrypto](llncscrypto/README.md)        | 4.2.0   | Extensions for Springer LNCS papers.                                 |
| [tcscrypto](tcscrypto/README.md)            | 3.10.2  | Complexity and cryptography notation, pseudocode and protocol boxes. |

## Installation

Copy the package’s `.sty` file beside your document, or install it in a personal TEXMF tree. Install third-party dependencies through your TeX distribution.

| Package                                            | Files to copy                                                                          |
| -------------------------------------------------- | -------------------------------------------------------------------------------------- |
| csmath                                             | `csmath.sty`, `csthm.sty`                                                              |
| cslecture                                          | `cslecture.sty`, `csmath.sty`, `csthm.sty`                                             |
| csthesis                                           | `csthesis.sty`, `csmath.sty`, `csthm.sty`, `tcscrypto.sty`                             |
| aldine, csthm, codelines, csdeferproofs, tcscrypto | The package’s own `.sty` file                                                          |
| csextras                                           | `csextras.sty`, plus first-party packages for selected features                        |
| llncscrypto                                        | `llncscrypto.sty`; the optional Libertine preprint setting also needs csmath and csthm |
| eudoxus                                            | `eudoxus.sty`; the `tcs` option also needs tcscrypto                                   |

The other package guides list their requirements.

## Mathematical writing

```latex
\documentclass{article}
\usepackage[font=palatino,references]{csmath}
\usepackage[notoc]{tcscrypto}
\begin{document}
\section{Results}
\begin{theorem}\label{thm:first}
A theorem involving $\NP$ and $\MCSP$.
\end{theorem}
\begin{proof}An argument.\end{proof}
See \cref{thm:first}.
\end{document}
```

Csmath inherits the document’s fonts unless a font is selected. It supports pdfLaTeX and LuaLaTeX. For books, select `mode=book`; for a class that supplies its own fonts and theorem environments, use `mode=venue`.

The old csamsmath and csbook packages have been replaced by direct csmath loading. The [csmath guide](csmath/README.md#retired-wrappers) explains the article and book settings.

## Lecture notes

```latex
\documentclass{article}
\usepackage[mode=scribe]{cslecture}
\course{Computational Complexity}
\lecturer{Course Instructor}
\scribe{Student Name}
\lecturenumber{7}
\lecturetitle{Circuit Complexity}
\begin{document}
\maketitle
Lecture text.
\end{document}
```

Use `mode=single` for individual lectures and `mode=series` with the ordinary `book` class for a course book. Cslecture replaces the old cslectureseries class.

## LNCS papers

Use the Springer template and load llncscrypto for the extra features you need. Use `notoc` on tcscrypto. The [LNCS guide](llncscrypto/README.md) covers theorem extensions, references, notes and preprint settings.

Eudoxus supplies its own mathematical setup and should be used separately from csmath and csthm. Tcscrypto includes complexity notation; do not also load `complexity.sty`.

## Tests

Some packages keep small test documents in a `tests/` folder, and `sh scripts/run-tests.sh` compiles all of them with the repository's `latexmkrc`, so a change that breaks a package shows up at once. The same script runs on GitHub in a full TeX Live container on every push.

## License

Agni Datta. LaTeX Project Public License v1.3c or later; see [LICENSE](LICENSE) and [lppl.txt](lppl.txt).
