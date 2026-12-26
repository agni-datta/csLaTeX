# csresume 5.16.0

An academic CV package with a compact institutional letterhead, dated entries, referee rows and columns, and BibLaTeX publication lists. It inherits the document class’s Computer Modern roman, sans-serif, typewriter and mathematics fonts. The `moresize` package supplies `\HUGE`. There are no font-selection options. The `accent` option selects the colour for the header initials, links and authorship markers. The `theme` option selects the classic design or one of four Nord themes. The `badges` option sets the look of the publication circles, and `publication-gap` sets the space between publications.

## Requirements

Use an 11pt `article` document with pdfLaTeX and the standard PGF/TikZ package. Publication lists use BibLaTeX with Biber, numeric citations, descending numbered list labels, and the multiline CV formatting described below. Records are sorted by descending year, name, and title. Choose the language and paper size through the document class. The package uses symmetric 0.8in margins and 1.05 line spacing.

## Example

```tex
\documentclass[english,letterpaper,11pt]{article}
\usepackage[accent=RoyalBlue4]{csresume}
\addbibresource{publications.bib}
\cvprofile{
  name = {Ada Example},
  position = {Researcher},
  institution = {Example University},
  department = {Department of Computer Science},
  address = {1 Example Street\\Example City},
  email = {ada@example.edu},
  website = {example.edu},
  bib-given = {Ada}, bib-family = {Example},
}
\finishcv{\today}{https://example.edu}

\begin{document}
\makecvheader

\begin{cvsection}{Education}
  \begin{cventry}{2020--2024}{PhD in Computer Science}{Example University}
    \begin{cvitems}
      \item \cvlabel{Thesis:} A research title.
    \end{cvitems}
  \end{cventry}
\end{cvsection}

\begin{cvsection}[reserve=8]{Publications}
  \nocite{*}
  \cvpublicationgroup{inproceedings}{Conference Papers}
\end{cvsection}

\end{document}
```

## Structured interface

Use `cvsection` for each top-level CV section and `cventry` for a dated entry with its description in the environment body. `cvitems` inherits the package's compact item-list settings. These environments use the existing renderers, so migrating source structure does not select a new visual design.

| Interface                                      | Purpose                                                                                                                                    |
| ---------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------ |
| `cvsection[reserve=0]{Title}`                  | Prints the native section heading; `reserve` keeps the given nonnegative number of baseline lines available before the heading.            |
| `cventry{Dates}{Title}{Institution}`           | Prints the dated heading and optional institution, followed by the environment body. Empty institution and body fields add no blank lines. |
| `cvitems`                                      | A compact itemized list using the package's native list settings.                                                                          |
| `\cvdatedline{Dates}{Text}`                    | A dated line in normal roman weight, suitable for reviewing or service entries.                                                            |
| `\cvpublicationgroup[reserve=0]{Type}{Title}`  | Prints a native BibLaTeX type-filtered group with a subsection heading; accepts the same line reservation as `cvsection`.                  |
| `\cvtopic{Colour}{Label}`                      | A small-capital research-area label in an already defined colour. In Nord themes, a dot in that colour precedes the text-coloured label.   |
| `\cvlink{URL}{Label}`                          | A named hyperlink using the native typewriter contact-link style.                                                                          |
| `cvreferee{Name}{Position}{Email}{Website}`    | A full-width referee block with a bold name, small-capital position, and body fields below.                                                |
| `\cvaffiliation{Text}` and `\cvlocation{Text}` | Normal roman paragraph fields within a referee body. Repeat affiliations for multiple institutions.                                        |

Each `cvsection` and `cventry` ends its final paragraph cleanly. A referee stays on one page; breaks are allowed between referee environments. An empty position produces no trailing comma, and absent contacts produce no empty contact line or separator.

```tex
\begin{cvsection}[reserve=10]{Academic Referees}
  \begin{cvreferee}{Dr. Ada Example}{Lecturer}
    {ada@example.edu}{example.edu/ada}
    \cvaffiliation{Department of Computer Science, Example University}
    \cvlocation{Example City}
  \end{cvreferee}
\end{cvsection}
```

`\cvprofile{...}` declares named header fields. Supported keys are `name`, `position`, `institution`, `department`, `address`, `email`, `website`, `scholar`, `dblp`, `orcid`, `bib-given`, and `bib-family`. All fields except `name` may be omitted. `\makecvheader` expands the stored field values before calling the native header renderer, so the displayed name, links and PDF author metadata use the actual name. ORCID and bibliography-name fields use the same state as `\cvorcid` and `\cvbibname`.

Profile calls update only the specified keys. Use `key={}` to clear a previously declared optional field. Keep names as plain text; `position` and `address` accept native line breaks. Personal profile data and publication-selection policy belong in the document, not the package.

`\cvpublicationcategory{Category}{Colour}{Keys}` declares a native BibLaTeX category, adds its comma-separated entry keys, and sets the fill colour of its printed circular publication labels. Repeating a category adds the new keys and updates its colour. If an entry belongs to multiple categories, the last registration determines its circle colour. Uncategorised entries use black circles in the classic theme and `nord9` circles in the Nord themes. With the default `badges=solid`, digits in all circles are white in the classic theme and `nord0` in the Nord themes. With `badges=tint`, each circle is a light tint of its colour, and its digits are a darker shade of the same colour. A document may still redeclare the native `labelnumberwidth` field format for a different presentation.

`\cvpublicationvenue{EntryKey}{Text}` replaces the displayed publication-details block for one entry. Include the year in this compact label, for example `\cvpublicationvenue{example}{ASIACRYPT 2026}`. Its full bibliography metadata, authors, notes and links remain intact. Re-registering an entry updates its display.

`\cvpublicationhost{Host}{Label}` prints every publication URL on that host as a labelled link, in which the rest of the address is the identifier. The package registers `hexagonmath.org` as `Hexagon`, so `https://hexagonmath.org/2601.00001v2` prints as `Hexagon: 2601.00001v2`. Give the host without `www.`, and register it again to change its label.

`publication-gap=<length>` sets the space between publications, with `0.55\baselineskip` as the default. A smaller value can save the last lines of a page.

`\cvpublicationnote{EntryKey}{Text}` replaces that entry's printed `note` field while preserving its bibliography source. The first registration retains the current generic note format for notes without a replacement. Loading the package alone leaves native note formatting untouched. Re-registering a note updates its replacement; a later explicit `\DeclareFieldFormat{note}{...}` still takes precedence.

## Existing commands

- `\cvorcid{Identifier}` declares an optional linked ORCID, displayed on a separate typewriter line in the header. The nine-argument header API is unchanged.
- `\cvheader{Institution}{Department}{Address}{Name}{Position}{Email}{Website}{ScholarID}{DBLPID}` follows an institutional letterhead layout: a `\HUGE` regular-weight sans-serif name in the supplied capitalisation at left above a thin rule, with its first and last initials in the accent colour; position and electronic contacts at left and institution/department/address at right below it. Optional fields may be empty. Use plain text for the name; the header preserves its capitalisation and colours only the first letter of its first and last words. The remaining letters stay black. The original plain name sets the PDF author metadata. Website arguments accept either a complete HTTP(S) URL or a bare domain. Scholar and DBLP links display their service names, not raw identifiers.
- `\contactblock{Name}{Position}{Address}{Email}{Website}{ScholarID}{DBLPID}` preserves the previous seven-argument API. Use `\cvheader` for the complete institutional letterhead.
- `\cvbibname{GivenName}{FamilyName}` sets the exact matching bibliography name in regular sans-serif type, preserving its case through BibLaTeX’s name-formatting hooks. Keep author fields in the databases as plain names. No name is highlighted unless declared.
- `\details{Dates}{Role}{Institution}{Description}` places a wrapping role at left and dates at right, with the institution on the second line and the description below. Empty institution or description fields produce no blank line. Entries can break naturally after their opening lines.
- `\columndetails{Label}{Description}{RightText}` produces a compact row with an aligned short label, a wrapping description, and a short right-hand field in normal roman type. `\cvright{Text}` applies the same formatting to other right-aligned metadata.
- `\years{Text}` prints a right-aligned date on its own line. For a date beside an entry, use `\details` or put the date in the third argument of `\columndetails`.
- `\referals{Prefix}{GivenName}{FamilyName}{Role}{Organization}{Address}{Email}{Website}` formats one referee. The spelling and eight-argument signature are retained for existing users.
- `\refereerow{Name}{Details}{Email}{Website}` formats a full-width referee entry, with a bold name followed by a comma and the first detail line. Continuation lines and contacts start at the section's left edge. Email and website share a smaller contact line, separated by a centred dot when both are present. Details and either contact may be empty; a name without details has no trailing comma. Websites accept full HTTP(S) URLs or bare domains. Use `\newline` or paragraphs within details for flush-left continuation lines; each entry stays together, and page breaks are allowed between calls.
- `\finishcv{Date}{Website}` declares the update date and website for the actual last page, with the website at left and date at right, keeping the page number centered on every page. Declare it in the preamble. The native `lastpage` label identifies the final page after LaTeX reruns, so moving or adding content does not require moving this command. Run `latexmk` to settle page references.
- `refcolumns` places referee blocks in two columns. `ditemize` provides a compact two-column itemized list.

The `allowbreaks` option disables the small space reservation at the start of an entry. By default, entries reserve enough room for their opening lines; long descriptions can still cross a page boundary.

For horizontal referee entries, keep the layout in the package and the biographical text in the document. Names are bold; use the native `\cvlabel` helper for a position in roman small capitals, keeping affiliations and locations in normal roman text:

```tex
\section{Academic Referees}
\refereerow{Dr. Ada Example}
  {\cvlabel{Lecturer}\newline
   Department of Computer Science, Example University\newline Example City}
  {ada@example.edu}{example.edu/ada}
\refereerow{Prof. Alex Example}
  {\cvlabel{Research Director}\newline Example Institute\newline Another City}
  {}{https://example.edu/alex}
```

The existing `\referals` and `refcolumns` commands retain their vertical block and two-column layouts.

## Colour themes

The default `theme=classic` keeps the original design, and the other four themes use the [Nord palette](https://www.nordtheme.com/).

| Theme        | Page    | Headings and accent | Rules             |
| ------------ | ------- | ------------------- | ----------------- |
| `nord`       | White   | `nord10`            | 35% of the accent |
| `nord-snow`  | `nord6` | `nord10`            | `nord4`           |
| `nord-muted` | `nord4` | `#506A8C`           | `#C2CAD6`         |
| `nord-dark`  | `nord0` | `nord8`             | `nord3`           |

The three light Nord themes use `nord0` for body text and `nord3` for secondary text and subsection headings. In `nord-dark`, body text is `nord4`, and secondary text and subsection headings use 70% `nord4` over `nord0`. The deeper Frost blue in `nord-muted` improves legibility because `nord10` is too light for small links on `nord4`. An explicit `accent` changes the colour of header initials, links and authorship markers. Section headings and top-level `itemize` bullets keep the theme’s heading colour.

In all four Nord themes, `\cvtopic{Colour}{Label}` prints a dot in the specified colour before the small-capital label. The label stays in the text colour because pale Nord colours are hard to read on light pages. Every theme defines `nord0` to `nord15` for use in publication categories, for example `\cvpublicationcategory{crypto}{nord8}{...}`. In Nord themes, uncategorised circles use `nord9`, and the dark `nord0` digits are easy to read on pale fills.

```tex
\usepackage[theme=nord]{csresume}
```

## Typography and Migration

In the classic theme, body text is black, and secondary details use muted grey (`black!70`). Header initials, hyperlinks and authorship markers use the accent colour. `accent=RoyalBlue4` selects an X11 color; omitting the option keeps the theme's default accent, which is `SteelBlue4` in the classic theme. The option accepts colors or color expressions available through the loaded X11 xcolor configuration. URLs, email addresses, Scholar, DBLP, and ORCID use Computer Modern typewriter. Section headings use left-aligned uppercase bold sans-serif `\large` type above one full-width rule tinted with the accent colour. Subsections use smaller `\small` uppercase bold sans-serif type in muted grey above a finer rule. Compact spacing separates headings and entries. Referee columns use a smaller outer gap. Right-aligned dates, compact metadata, and the final update date use normal upright roman type. The institution, department, and postal address use normal roman text while retaining right alignment.

Publication entries have separate blocks for the unquoted small-capital title, authors, publication details, and identifiers. Publication titles use roman small capitals; conference and journal names, volume, pages, publisher, status and dates remain upright. Manuscripts use their available report or submission details in place of a venue; notes on published works occupy a separate block after those details. Each identifier starts on its own line, with the upright sans-serif `arXiv`, `ECCC`, `ePrint`, `Hexagon`, or `doi` label flush with the entry text. A space separates the label from the linked typewriter identifier. The labels and any arXiv subject classification are plain text. Other URLs display their full address, unless `\cvpublicationhost` gives their host a label. Blocks align flush left with a ragged right edge. Compact circular publication labels occupy an aligned column inside the text block, separated from entry text by a narrow gap. Publication text retains its normal size. Titles and other blocks wrap naturally only when they exceed that width; missing fields do not create empty lines. Publication dates remain in the entries, with the full recorded date, rather than a separate right-hand column. Existing name highlighting, category colours and note replacements apply to this layout.

Visible bibliography labels count down across all printed categories as typewriter digits in coloured TikZ circles, padded to at least two digits, such as `09` through `01`. With solid circles, the digits are white in the classic theme and `nord0` in the Nord themes. The circles replace the former square brackets. The total is counted from loaded bibliography records; print every loaded record exactly once to obtain a complete descending sequence. This customization applies to the publication-list labels; inline citations retain the native numeric citation labels. The labels align with the heading’s left edge; each entry hangs from a consistent text inset inside the page’s text area. The bibliography adds no extra space above or below the list. Original keys, sorting, author order, and source records are preserved. Deferred native numbering supports split categories without package warnings. ISBNs, ISSNs, and book-series names are omitted from the CV display; bibliography records retain those fields.

The native BibLaTeX `labelnumberwidth` field format controls the visible descending labels. The default renderer uses compact `\footnotesize` typewriter numbers centred in category-coloured TikZ circles. The `badges` option sets the colours of circles and digits. Each circle has a fixed diameter for the current digit width; longer numbers enlarge the diameter uniformly. The top edge aligns with the first publication-title line. Rendering and label-width measurement use the same helper, including its padding and alignment. A document can redeclare the field format for a different label presentation, independently of entry text and hyperlinks.

Version 5.0 removes `font=...`, `gfsdidot`, `libertinus`, `baskerville`, and `euler`. Remove obsolete font-selection and bare color options from existing documents; the supported color setting is now `accent=<color>`. The package inherits the class’s fonts and does not load fontspec, unicode-math, custom font providers, marginnote or PDF-version patches. Internal state and helpers use expl3; public commands and environments use the LaTeX document-command interface. Standard geometry, table, heading, and bibliography packages keep their native configuration APIs.

Mark records with `keywords = {randomized-authorship}` to append a parenthesized dagger in the accent color linked to the authorship explanation. Place `\cvauthorshiplegend` exactly once in that explanation to create its destination. `\cvrandomized` prints the linked marker elsewhere. Both commands use the surrounding upright type.

Mark records with `keywords = {ai-assisted}` to append a red star, which links to the explanation of the star. Place `\cvailegend` exactly once in that explanation to create its destination, and use `\cvaiassisted` to print the linked star elsewhere. The document states what the star means. Redefine the colour `csresumeStar` (`nord11`) to change its colour. A record can carry both keywords.

`\cvlabel{Text}` sets an education or other item label in roman small capitals. `\&` uses only the upright Biolinum ampersand, including in sans-serif contexts and math mode. The local glyph selection leaves the surrounding font family unchanged. TeX Live’s `libertine` font files supply only this isolated glyph; the package does not load the Biolinum text family.

## Checks

The real CV checks pdfLaTeX/Biber integration and publication rendering. The fixture `tests/layout.tex` additionally covers both header signatures, omitted optional fields, long entry titles, compact rows, referee columns, the default roman/sans fonts, small-capital labels, the isolated text/math ampersand, right-aligned dates, and last-page footer placement in a two-page document. `tests/referee-rows.tex` covers horizontal rows, multiline details, empty fields, contact separators, website normalization, and page breaks between entries. `tests/structured-content.tex` covers the structured environments, named profile expansion and updates, category colours, note overrides and fallback, two bibliography groups with descending numbering, small-capital positions, empty referee fields, and existing command compatibility. `tests/bibliography-layout.tex` exercises the multiline publication layout across entry types, optional metadata and identifiers. `tests/nord-theme.tex` loads `theme=nord-muted` with `accent=RoyalBlue4`, checks the accent, body text, secondary text and circle colours, and renders topic dots, coloured bullets, a Nord category fill and the default circle fill. `tests/publication-options.tex` checks tint circles and the chosen gap, and renders the AI star, both markers on one record, a Hexagon link, a registered host and a full address.

From the csLaTeX repository, use an external output directory:

```sh
mkdir -p /tmp/csresume-check
TEXINPUTS="$PWD/csresume:" latexmk -norc -pdf \
  -interaction=nonstopmode -halt-on-error \
  -outdir=/tmp/csresume-check csresume/tests/layout.tex
TEXINPUTS="$PWD/csresume:" latexmk -norc -pdf \
  -interaction=nonstopmode -halt-on-error \
  -outdir=/tmp/csresume-check csresume/tests/referee-rows.tex
TEXINPUTS="$PWD/csresume:" latexmk -norc -pdf \
  -interaction=nonstopmode -halt-on-error \
  -outdir=/tmp/csresume-check csresume/tests/structured-content.tex
TEXINPUTS="$PWD/csresume:" latexmk -norc -pdf \
  -interaction=nonstopmode -halt-on-error \
  -outdir=/tmp/csresume-check csresume/tests/bibliography-layout.tex
TEXINPUTS="$PWD/csresume:" latexmk -norc -pdf \
  -interaction=nonstopmode -halt-on-error \
  -outdir=/tmp/csresume-check csresume/tests/nord-theme.tex
TEXINPUTS="$PWD/csresume:" latexmk -norc -pdf \
  -interaction=nonstopmode -halt-on-error \
  -outdir=/tmp/csresume-check csresume/tests/publication-options.tex
```

Inspect the log for unresolved references, missing glyphs, and overfull boxes, then render and inspect the PDF. Rebuild the dependent CV after any output-affecting change.

## License

LaTeX Project Public License v1.3c.
