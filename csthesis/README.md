# csthesis

Csthesis provides title pages, chapter openers, preliminary chapters and running heads for the standard `book` class. It loads csmath in book mode for chapter-numbered theorems and tcscrypto for complexity and cryptography notation.

Copy `csthesis.sty`, `csmath.sty`, `csthm.sty`, and `tcscrypto.sty` beside the main document if your TeX installation does not already include them. Compile with pdfLaTeX or LuaLaTeX using the June 2022 LaTeX kernel or later.

```latex
\documentclass[10pt,a4paper,twoside]{book}
\usepackage[mode=book,font=libertine,references]{csmath}
\usepackage[theme=nord]{csthesis}

\title{Verification with Limited Input Access}
\author{Author Name}
\date{}
\CsthesisSetup{
  institution={University Name},
  department={School of Computer Science},
  degree={Doctor of Philosophy},
  supervisors={Supervisor Name},
}

\begin{document}
\frontmatter
\maketitle
\ThesisFrontChapter{Abstract}
We study how a verifier can use a proof when it has only oracle access to its input.
\tableofcontents

\mainmatter
\chapter{Background}
\ThesisChapterGuide{We review classical verification before considering protocols in which the verifier receives limited information about its input.}
\section{Classical verification}
\begin{definition}\label{def:certificate}
The verifier of an \(\NP\) language checks a polynomial-length certificate in polynomial time.
\end{definition}
We use the certificate model of \cref{def:certificate} as a starting point for interactive verification.
\end{document}
```

The default `theme=classic` uses the centred title page, the original chapter openers and line stretch 1.35. Select `theme=nord` for the offset title page, full-width rules, graded contents, outside folios, dotted running rules and compact line stretch of 1.20. Nord takes its dark cover and blue accent from the Polar Night and Frost palettes. Use the `thesiscover` environment for a custom dark cover, and use `\ThesisChapterGuide{...}` just after a chapter heading for an overview and generated section contents. Nord uses titlesec, etoc and changepage, and applies letter spacing when the document loads fontspec.

Set the title, author and date with the standard LaTeX commands, and set only the fields you need in `\CsthesisSetup`. Use `logo` for an optional image path, `submission` for the institution's required wording, `supervisors` for names separated with `\\`, and `note` for an optional title-page note. Use `\ThesisFrontChapter{Heading}` for an unnumbered chapter listed in the contents, and use `thesisdedication` for a separate dedication page.

Nord sets the `submission` field below the title as a subtitle, with matching spacing available through `\ThesisDisplaySubtitle{...}` on custom covers.

Csthesis uses 3 cm margins when it first loads geometry. Adjust the dimensions and line spacing through geometry and setspace when the institution specifies a different format. Load csmath with `mode=book` and the relevant font or theorem options before csthesis.
