<!-- @format -->

# Aldine

Aldine sets fiction books in Weise QT on 6 × 9 inch pages. In two-sided books, it mirrors a 0.95-inch binding margin and a 0.80-inch outer margin, with the book title on the verso and the chapter title on the recto.

Copy `aldine.sty` next to your manuscript, load it with the standard `book` class, and compile with XeLaTeX. Use the June 2022 LaTeX kernel or newer and install the `qualitype` package in your TeX distribution. [Weise QT in the LaTeX Font Catalogue](https://tug.org/FontCatalogue/qtweise/)

```latex
\documentclass[11pt,twoside,openany]{book}

\NewExpandableDocumentCommand{\booktitle}{}{A House by the River}
\NewExpandableDocumentCommand{\bookrunningtitle}{}{A House by the River}
\NewExpandableDocumentCommand{\booksubtitle}{}{A Novel}
\NewExpandableDocumentCommand{\bookauthor}{}{Author Name}
\NewExpandableDocumentCommand{\bookdate}{}{November 2026}
\NewExpandableDocumentCommand{\booknotice}{}{This is a work of fiction.}

\usepackage{aldine}
\begin{document}
\makebookfrontmatter
\part{The River}
\chapter{The House}
The windows faced the water, and the afternoon light reached the back wall.
\makebookcolophon
\end{document}
```

Define book metadata before loading Aldine so that the title and author appear in the PDF properties. Use `\makebookfrontmatter` for the half-title, title page and table of contents, plus a copyright page if you define `\booknotice`. Give each chapter its own input file and start it with `\chapter{Title}`, which starts a fresh page and lets the text run on as needed. Use `\chapter[Short title]{Full title}` if you need a shorter chapter name in the running head and contents. Use `\bookdivider` for the three asterisks in a scene break or part opener.

Run `latexmk -xelatex manuscript.tex` to build the book and resolve its table of contents.
