# METAFONT: the Korean GWEB edition

[한국어](README.md)

This is a translation of `mf.web` (version 2.71828182), the literate program of METAFONT, Donald E. Knuth's
font design system, into Korean and Go. The original consists of English commentary and Pascal code; this
translation turns the commentary into Korean and the code into Go, and puts both into a single `.gw` file
(`mf.gw`) of GWEB, a WEB for Go. It is the companion of a translation of TeX (`tex-the-program`) made the
same way.

The purpose of the translation is to understand METAFONT's algorithms and how it works, completely. So it
follows the original as faithfully as possible, and it adds 26 figures that the original does not have.

- It keeps the original's sections, section names, procedure and variable names, and program structure.
  It can be read side by side with Knuth's book *METAFONT: The Program* (Computers & Typesetting,
  Volume D).
- The document is written as if Knuth had used GWEB and Go from the start. Explanations that apply only
  to Pascal have been removed, and what changed in moving to Go has been worked into the commentary of
  the sections concerned. The history of METAFONT and Knuth's jokes are kept.
- The figures are drawn in MetaPost directly inside the document (luamplib). They cover John Hobby's
  choice of control points, de Casteljau bisection and rook moves, edge structures, octants, polygonal
  pens and envelopes, elliptical pens, intersection times, the data structure of variables, recovering
  the ellipse of a `pencircle`, cutting out a `subpath`, `doublepath`, merging TFM dimensions (`skimp`),
  the GF encoding, and more.
- The same `mf.gw` yields both a document for people to read (`mf.pdf`, about 900 pages) and a program
  that actually runs (`build/mf`). The program produces the same TFM and GF files as the real METAFONT and
  passes Knuth's TRAP test.

The commentary is in Korean, but readers who do not read Korean can still follow a good deal. The Go
code keeps the original's structure and names (in camel case, see below), so it lines up with
*METAFONT: The Program* section by section, and `orig/names.tsv` pairs the English names of the
original's parts and named sections with their Korean names. The figure collection `mf-figures.pdf` gives
every figure an English title along with its section numbers in the original and in the translation.

## Files

| File | Contents |
| --- | --- |
| `mf.gw` | The translation itself. Everything comes from here |
| `mf.pdf` | The typeset translation. Kept in the repository so it can be read without building |
| `mf-deco.pdf`, `mf-twill.pdf`, `mf-twill-deco.pdf` | Editions with a different look (see Reading guide below) |
| `mf-figures.pdf` | The figure collection |
| `Makefile` | Building, typesetting, testing |
| `mf-deco.ch` | Change file that puts a frame around every page (`make deco`) |
| `decoframe.pdf` | The frame that `mf-deco.ch` lays under every page |
| `mf.bux` | Meanings, for the mini-index edition (`make twill`), of names that the declarations in `mf.gw` cannot tell |
| `metalion.pdf` | The lion placed at the foot of the page at the end of section 1 |
| `figures/figures.py` | Makes the source of the figure collection `mf-figures.pdf` (`make figures`). Figure code and section numbers are taken from the output of gweave |
| `figures/figures.tsv` | For each figure: its section number in the original, and its Korean and English titles |
| `go.mod` | Go module definition |
| `tests/trap.sh` | The TRAP test |
| `tests/compare.sh` | Builds some fonts with the real METAFONT as well and compares the TFM, GF, and log files |
| `tests/typeset-check.py` | Finds typesetting in `mf.pdf` that broke silently, without an error (quotes turned into accents, numbers broken in the wrong place, and so on) |
| `orig/mf.web` | The original that was translated (2.71828182 from CTAN) |
| `orig/names.tsv` | Table pairing the original's English names with the Korean names (52 part titles and some 500 named sections) |

## Reading guide

### The shape of the document

Read `mf.pdf` in the repository; there is no need to build it. Like the original it is divided into 52
parts, and each part consists of numbered sections. Each section has commentary (the TeX part) and code
(the Go part) together. A `⟨…⟩` in the code means that a piece of code defined in another section is
inserted at that point, and the number of the section holding the definition is printed with it.

To make page breaks clean, this translation sometimes splits a long section into several, and it adds
sections to keep definitions and code apart. So the section numbers differ from the original's (1215
sections in the original, 1365 in the translation). To match it against the original or
*METAFONT: The Program*, use the section names (`orig/names.tsv`) and the index. `names.tsv` pairs the two
editions in order by comparing the identifiers that appear in the code of their sections, so sections
that the translation merged or newly created are not in it. The index, the last part, lists every section
where an identifier or an error message is used, and its ``bugs'' entry collects the problems in the
original found during this translation.

Three more editions with a different look have been made from the same `mf.gw`, and these too are in the
repository. Remaking any of them leaves `mf.pdf` alone.

- `make deco` (`mf-deco.pdf`): puts a frame (`decoframe.pdf`) around every page by the change file
  `mf-deco.ch`.
- `make twill` (`mf-twill.pdf`): following the way Knuth printed *TeX: The Program* with TWILL, adds to
  each two-page spread a mini-index telling where the identifiers on those pages are defined. It is
  typeset with [gtwill](https://github.com/sjnam/gtwill) instead of gweave, and the meanings of names
  that cannot be read from declarations come from `mf.bux`. The section numbers in `mf.bux` must be
  updated when sections are added to or removed from `mf.gw`.
- `make twill-deco` (`mf-twill-deco.pdf`): both the mini-index and the frame.

To see only the figures, look at `mf-figures.pdf` (`make figures`). It collects the 26 figures of the
translation with their section numbers in the original and in the translation, and their Korean and
English titles. The figure code is taken from `mf.gw` as is, so the figures are drawn exactly as in the
translation. The build stops if the figures do not match the list in `figures/figures.tsv`, so a new
figure needs a title in that table.

### Where to start

Knuth recommends reading from the beginning in order, since later parts use tools built in earlier ones.
The map in section 6 (Figure 1) shows the overall flow. On a first reading, the following order works
well.

1. **Foundations (parts 1–8)**: the character set, input and output, the string pool, error handling,
   and the fixed-point arithmetic underlying all of METAFONT's computation: `scaled` (2^-16), `fraction`
   (2^-28), and `angle` (2^-20 degrees), `makeFraction` and `takeFraction` that multiply and divide
   without overflow, Pythagorean addition, logarithms and exponentials, and CORDIC-like trigonometric
   functions (part 8).
2. **Memory and variables (parts 9–17)**: allocation in the huge array `mem` (part 10), the hash table
   (part 13), token lists (part 14), the data structure of variables with their tangle of subscripts and
   attributes (part 15, Figure 7), saving and restoring (part 16), and path nodes (part 17).
3. **METAFONT's geometric algorithms**
   - Choosing control points (part 18): John Hobby's "mock curvature" equations choose smooth curves.
     One of the most beautiful parts of the program.
   - Discrete moves (part 19): Bézier curves are bisected and turned into rook moves.
   - Edge structures (part 20), subdivision into octants (part 21), and filling contours (part 22).
   - Polygonal pens (part 23), filling an envelope (part 24), and elliptical pens (part 25).
   - Direction and intersection times (part 26): bisection finds where two curves intersect.
4. **Equations (parts 28–29)**: dependency lists of linear equations and the elimination of independent
   variables. The machinery that knows `x>y` once it knows `x=y+1`.
5. **The language (parts 30–44)**: the scanner `getNext`, macro expansion, conditionals and loops,
   parsing expressions (from primaries to expressions), operations (part 42), statements and commands.
6. **Output (parts 45–49)**: TFM files (part 45, with `skimp`, which reduces dimensions to a fixed
   number), the GF file format (part 46) and shipping out characters (part 47), dumping base files (part
   48), and the main program (part 49).

### From Pascal to Go

The conventions adopted in the translation are given at the beginning of the document and in the
commentary of the sections concerned. The main ones are these.

- Identifiers follow Go's convention of camel case (the original's `get_next` is `getNext`, `end_of_MF`
  is `endOfMF`). `type`, which clashes with a keyword, became `typ`, and `print` and `error`, which hid
  built-in names, became `printStr` and `reportError`.
- METAFONT's integer types (`halfword`, `scaled`, `fraction`, `pointer`, and so on) are all aliases of
  `int32`. Go's integer division truncates toward zero, so it matches the original's `div` and `mod`.
- The original's field macro `link(p)` becomes a pair of functions, `link(p)` and `setLink(p, v)`.
- The variant record `memory_word` becomes a struct with a separate field for each variant.
- `init…tini` is `if iniVersion {…}`, `stat…tats` is `if stat {…}`, and `debug…gubed` is `if debug {…}`.
- `goto` has been replaced wherever possible by `break`, `continue`, labeled loops, and `if`–`else`. Each
  such place explains in its commentary what became of the original's label. `goto endOfMF` and
  `goto finalEnd`, which jump out of a procedure, become `panic`, and the main program catches them with
  `recover`.
- There is no string pool file (`MF.POOL`) as in the original. Messages stay as Go string constants and
  are printed as they are; only the constants that the original used as string numbers are put into the
  pool by INIMF.
- Procedures called from only one place (such as those the original split because of the size limits of
  Pascal compilers) are inserted as named sections. Procedures that Knuth named and explained remain
  functions.
- The capacities are larger. `memMax` went from 30000 to 1000000 (and halfwords to 2^28-1), `bufSize`
  from 500 to 20000, and `fileNameSize` from 40 to 1024. With the original sizes, even `cmr10` at 600 dpi
  is a tight fit.

## Building

You need the following.

- [Go](https://go.dev/) 1.27.2 or later (`go.mod`)
- The GWEB tools `gtangle` and `gweave` and their macros (`kotexgweb.tex`, `gwebmac.tex`)
- LuaTeX and TeX Live: for typesetting the document (the figures are drawn with luamplib), and for the
  program to find input files such as `plain.mf` and `cmr10.mf` through `kpsewhich`
- The tests also use `mf-nowin`, `gftype`, `tftopl` (all in TeX Live), `curl`, and `perl`
- [qpdf](https://qpdf.sourceforge.io/): moves the table of contents, which gweave puts at the end of the
  document, to the front
- `make check` uses `python3`, and `pdftotext` (poppler) if available
- `make twill` uses [gtwill](https://github.com/sjnam/gtwill), `gtwill-refsort`, and the macros
  `gtwimac.tex` (`make install` in the gtwill repository)

```sh
make            # builds build/mf and mf.pdf
make build      # program only: mf.gw → mf.go (gtangle) → build/mf (go build)
make pdf        # document only: mf.gw → mf.tex (gweave) → mf.pdf (luatex twice, qpdf moves the contents to the front)
make check      # counts typesetting warnings (Overfull, Underfull, ...) and silently broken typesetting; both must be 0
make base       # makes build/plain.base (INIMF reads plain.mf and dumps; see Running below)
make compare    # compares some fonts with those made by the real METAFONT (mf-nowin) (see Testing below)
make trap       # runs Knuth's TRAP test (see Testing below)
make test       # make compare and make trap together
make deco       # framed edition: mf.gw + mf-deco.ch → mf-deco.pdf (mf.pdf is left alone)
make twill      # mini-index edition: mf.gw + mf.bux → mf-twill.pdf (gtwill, luatex three times)
make twill-deco # mini-index and frame together: mf-twill-deco.pdf
make figures    # figure collection: mf-figures.pdf, with all the figures of mf.gw
make pdfs       # remakes all five PDFs kept in the repository from scratch
make clean      # removes what was built (the PDFs kept in the repository stay)
```

The five PDFs in the repository must not disagree with `mf.gw`. If you change `mf.gw` or a file used to
typeset it (`mf-deco.ch`, `mf.bux`, `figures/`, and so on), remake them all with `make pdfs` before
committing, and commit them together. Git does not preserve file times, so make cannot tell whether a PDF
is out of date; that is why `make pdfs` always rebuilds from scratch.

## Running

A single executable plays the role of both editions of the original, INIMF and VIRMF. If the first
command-line argument is `-ini`, it works as INIMF. The other arguments become what was typed on the
first terminal line (after `**`) in the original.

First make the plain base (same as `make base`).

```sh
cd build
./mf -ini plain dump                          # reads plain.mf and makes plain.base
```

Then make a font with that base.

```sh
./mf '&plain \mode=lowres; mag=3; input cmr10'   # yields cmr10.tfm and cmr10.600gf
```

Files are found as follows.

- **Input files**: first the current directory is searched. If the file is not there, the directories
  in the environment variable `MFINPUTS` are searched. If it is still not found, it is looked up in a
  table made, the first time, by scanning the input directories reported by `kpsewhich -show-path=mf`
  (the current directory first). Calling `kpsewhich` for each file costs about 0.1 s a time; with the
  table, a single `cmr10` that took 1.4 s now takes 0.18 s (TeX Live's `mf-nowin` takes 0.13 s). If the
  name is not in the table either, `kpsewhich` is asked.
- **Base files**: `&plain` first looks for `plain.base` in the current directory, then in the
  directories of `MFBASES`. The base file format is this program's own, so it is not interchangeable with
  TeX Live's `.base` files.
- **Paths**: the original separates directories only with `>` and `:`, but this translation also
  recognizes `/` as a directory separator.

There is no screen output. `openwindow` and `display` are accepted but draw nothing. On an error, it asks
at the terminal what to do next, as the original does. When no interaction is wanted, use `batchmode` or
`nonstopmode`. The date in the output is always noon on July 4, 1776, as in the original's
`fixDateAndTime`. So the same input always yields the same files, whenever it is run.

## Testing

### Comparing with the real METAFONT

```sh
make compare                # tests/compare.sh
tests/compare.sh cmr10      # only the given fonts
```

This translation and TeX Live's `mf-nowin` each make their own plain base. With it, the same fonts are
made at 200 dpi and 600 dpi (`mode=lowres` with `mag=1` and `mag=3`); then the TFM and GF files are
compared byte by byte, and the log files except for their first line (the banner). This translation
always uses noon on July 4, 1776 as the date, like the original's `fix_date_and_time`, so `mf-nowin` is
given the same date through TeX Live's `SOURCE_DATE_EPOCH` and `FORCE_SOURCE_DATE=1`. Hence even the date
comment in the GF preamble must agree. For the 11 fonts compared by default (Computer Modern's `cmr10`,
`cmbx12`, `cmti10`, `cmmi10`, `cmsy10`, `cmex10`, `cmtt10`, `cmss10`, `cmcsc10`, `cmfib8`, and the
METAFONT logo font `logo10`), the results at both resolutions are byte-for-byte identical to the real
METAFONT's.

### The TRAP test

```sh
make trap                   # summary only
tests/trap.sh -v            # shows all differences
```

TRAP is the "torture test" Knuth made to validate implementations of METAFONT. `tests/trap.sh` follows
the procedure of Appendix A of *trapman.tex* exactly.

1. The first time, it downloads Knuth's test files (`trap.mf`, `trap.pl`, and the reference results
   `trapin.log`, `trap.log`, `trap.72270gf`, and so on) from CTAN into `tests/trap/`.
2. It builds a test INIMF with the constants trapman requires: `memTop=memMax=3000`, `errorLine=64`,
   `halfErrorLine=32`, `maxPrintLine=72`, `screenWidth=100`, `screenDepth=200`, `gfBufSize=8`; the
   enlarged `bufSize`, `fileNameSize`, and halfword are set back to their original values. It turns on
   `debug`, and makes `initScreen` return true so that the screen routines write to the log file. Only
   `mf.go`, extracted from `mf.gw`, is changed, so `mf.gw` is not touched.
3. The first run (`\input trap`) makes `trapin.log`, and the second run (` &trap  trap `) makes
   `trap.log`, `trap.72270gf`, and `trap.tfm`.
4. It converts the GF with `gftype` and the TFM with `tftopl` and compares them with the originals.

The results are left in `build/trap/`. **`trap.72270gf` is identical to Knuth's original down to the last
byte, and so are `trap.pl` and `trap.typ`.** The remaining differences are all ones that trapman allows.

| File | Difference | Reason |
| --- | --- | --- |
| All logs | First line | `(GWEB)` is appended to the banner |
| `trapin.log`, `trap.log` | Number of strings and remaining capacity | The original puts every string of the program into the pool (trapman 4(d)) |
| `*.fot` | Input after `**` | The original echoes what is typed at the terminal, but here input comes through a pipe |

For `trap.typ`, TeX Live's `gftype` shows larger pictures than the ``normal'' constants that trapman
speaks of, so the original GF is also decoded with the same `gftype` for comparison.

## Copyright and name

The copyright of the original `mf.web` belongs to Knuth (1984). The original's preamble permits changes
to it, provided that the changed file is not called `mf.web`. This translation is a separate file,
`mf.gw`. TeX is a trademark of the American Mathematical Society, and METAFONT is a trademark of
Addison-Wesley Publishing Company.

Section 2 of the original asks that the banner be changed when the program is modified, so that it is
clear which version is which, and that a modified system not be called simply 'METAFONT'. That name is
reserved for implementations whose compatibility has been confirmed by the TRAP test. So the banner of
this translation is `This is METAFONT, Version 2.71828182 (GWEB)`.
