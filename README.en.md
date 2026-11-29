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
- The same `mf.gw` yields both a document for people to read (`mf.pdf`, about 920 pages) and a program
  that actually runs (`build/mf`). The program produces the same TFM and GF files as the real METAFONT and
  passes Knuth's TRAP test.
- The program on this `go-native` branch has been made fast by using Go's features freely (goroutines,
  a union emulated with `unsafe`, 64-bit arithmetic, and so on; section 2 of `mf.gw`). The faithful
  translation of the original is on the `main` branch. The algorithms are unchanged, and the output is
  identical, byte for byte, to that of the faithful translation (tag `faithful`). A benchmark that reads
  ten fonts three times each went from 1.26 s to about 0.70 s, faster than TeX Live's `mf-nowin`
  (0.79 s).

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
| `tests/regress.sh` | Checks that the output is byte-for-byte identical to that of the faithful translation (`faithful`) |
| `tests/fuzz/` | Differential fuzzing against the METAFONT of the `faithful` edition |
| `tests/pgo.sh` | Makes `default.pgo` for profile-guided optimization |
| `default.pgo` | CPU profile read by `go build` |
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
sections in the original, 1383 in the translation). To match it against the original or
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
The map in section 8 (Figure 1) shows the overall flow. On a first reading, the following order works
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
- The variant record `memory_word` is a struct that overlays all variants in 8 bytes. Go has no unions,
  so they are emulated with `unsafe`. The only real field is `x.sc`; the others are taken out by methods,
  as in `x.hh().rh` and `x.qqqq().b0()`.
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
- `make pgo` takes the profile with [Docker](https://www.docker.com/) when not on Linux (see Testing
  below)

```sh
make            # builds build/mf and mf.pdf
make build      # program only: mf.gw → mf.go (gtangle) → build/mf (go build)
make pdf        # document only: mf.gw → mf.tex (gweave) → mf.pdf (luatex twice, qpdf moves the contents to the front)
make check      # counts typesetting warnings (Overfull, Underfull, ...) and silently broken typesetting; both must be 0
make base       # makes build/plain.base (INIMF reads plain.mf and dumps; see Running below)
make compare    # compares some fonts with those made by the real METAFONT (mf-nowin) (see Testing below)
make trap       # runs Knuth's TRAP test (see Testing below)
make test       # make compare and make trap together
make regress    # checks that the output is byte-for-byte identical to the faithful edition's METAFONT (see Testing below)
make fuzz       # differential fuzzing against the faithful edition's METAFONT (see Testing below)
make pgo        # remakes default.pgo for profile-guided optimization
make install    # makes the mf command run this METAFONT (see below)
make uninstall  # removes what make install installed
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
  in the environment variable `MFINPUTS` are searched. If it is still not found, the distribution's file
  index is searched.
- **The distribution's file index**: as soon as it starts, METAFONT launches a goroutine that gets the
  search path for `mf` from `kpsewhich` and reads the distribution's file list database (`ls-R`), split
  among several goroutines. Meanwhile METAFONT reads its base and gets to work. If a name occurs more
  than once within one element of the search path, or is not found, only that name is asked of
  `kpsewhich` directly. So the file chosen is always the one `kpsewhich` would choose. Calling
  `kpsewhich` for each file costs about 0.1 s a time (it reads `ls-R` from scratch each time); after this
  change, making the plain base went from 0.11 s to 0.01 s, and making `cmr10` at 600 dpi from 0.15 s to
  0.05 s (TeX Live's `mf-nowin` takes 0.13 s).
- **Base files**: `&plain` first looks for `plain.base` in the current directory, then in the
  directories of `MFBASES`. The base file format is this program's own, so it is not interchangeable with
  TeX Live's `.base` files.
- **Paths**: the original separates directories only with `>` and `:`, but this translation also
  recognizes `/` as a directory separator.

There is no screen output. `openwindow` and `display` are accepted but draw nothing. On an error, it asks
at the terminal what to do next, as the original does. When no interaction is wanted, use `batchmode` or
`nonstopmode`. The date in the output is always noon on July 4, 1776, as in the original's
`fixDateAndTime`. So the same input always yields the same files, whenever it is run.

### Installing as the `mf` command

```sh
make install                # ~/.local/bin/mf runs this METAFONT
make install PREFIX=~/opt   # installs elsewhere
make uninstall              # removes what was installed
```

`make install` puts the executable and the plain base made with it in `$PREFIX/share/gomf`, and puts in
`$PREFIX/bin/mf` a small script that sets `MFBASES` to that directory and runs the executable. So
`mf '\mode=lowres; input cmr10'` reads the plain base even without `&plain`. This base has a different
format from TeX Live's and neither can read the other, so it is not looked up through kpsewhich.
`MFBASES` is also used by TeX Live's programs, so it is set only inside this script, not for the whole
shell.

`$PREFIX/bin` must come before TeX Live's directory (`/Library/TeX/texbin` or the like) in PATH for `mf`
to run this one. After installing, do `hash -r` in the shell and check with `which mf`. Only the `mf`
command changes; `mf-nowin`, `mpost`, and the other TeX Live programs stay as they are. This METAFONT does
not know TeX Live options such as `-interaction=` or `-output-directory`. Apart from a leading `-ini`, it
reads its arguments as the first input line, as the original does. If `$PREFIX/bin/mf` already exists and
was not installed by this repository, both `make install` and `make uninstall` stop without touching it.
After rebuilding the executable, run `make install` again, since the base format may have changed.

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

### Comparing with the faithful translation

```sh
make regress                # runs make trap, then tests/regress.sh -t
tests/regress.sh            # without timing
make regress BASE=main      # compares with another branch or commit (with tests/regress.sh, BASE=main tests/regress.sh)
```

The program on this branch branched off from the faithful translation of the original (the `main`
branch) and was made fast by using Go's features freely (section 2 of `mf.gw`). The condition is that the
output not change by a single byte, now and in future changes. The faithful edition just before the
branch point is tagged `faithful`. `tests/regress.sh` builds a reference METAFONT separately from that
commit's `mf.w`, runs the same jobs with both programs, and compares every file they leave byte for byte:
the results of the TRAP test, the log of making the plain base, the GF, TFM, and log files of eleven fonts
at 200 dpi and 600 dpi, `cmr10` at 2000 dpi, a benchmark (`big`) that reads ten fonts three times each in
one job to make 4007 characters, a job with all tracing turned on, a job that overflows the input buffer,
and a job that gives up after 100 errors. With `-t` it also compares the time taken.

### Differential fuzzing

```sh
make fuzz                   # for 1 minute (change with FUZZTIME=10m and the like)
go test ./tests/fuzz        # seed inputs only (build both executables first with make fuzz)
```

`tests/fuzz` uses Go's fuzzing to make METAFONT inputs and feeds them both to the METAFONT built from the
`mf.w` of the `faithful` edition (`build/ref-faithful/mf`) and to the current METAFONT. The reference can
be changed, as in `make fuzz BASE=main`. It then checks that the terminal output and the files left
behind (GF, TFM, log files) are byte-for-byte identical. METAFONT cannot be run repeatedly within one
process, so an executable is started for each input. On macOS it is confined with `sandbox-exec` so that
random inputs cannot write files outside the working directory. If the results differ, the input is kept
in `tests/fuzz/testdata/fuzz/FuzzSame/`. The two executables can be changed with the environment
variables `MFOURS` and `MFREF`; the defaults are `build/mf` and `build/ref-faithful/mf`. If an executable
is missing, the test is skipped.

### Profile-guided optimization

```sh
make pgo                    # tests/pgo.sh: remakes default.pgo
MFCPUPROFILE=cpu.pprof build/mf '&plain \mode=lowres; input cmr10'   # takes a CPU profile of any job
```

`default.pgo` at the top of the repository is the CPU profile used for the Go compiler's profile-guided
optimization (PGO). `go build` reads it automatically. `tests/pgo.sh` makes this file by merging the
profiles taken while making the plain base and while running the benchmark (`big`). It is a good idea to
remake it after large changes to the code. On macOS, Go's CPU profiler wrongly attributes samples to the
last system call, so when not on Linux the profile is taken inside a Docker container.

## Copyright and name

The copyright of the original `mf.web` belongs to Knuth (1984). The original's preamble permits changes
to it, provided that the changed file is not called `mf.web`. This translation is a separate file,
`mf.gw`. TeX is a trademark of the American Mathematical Society, and METAFONT is a trademark of
Addison-Wesley Publishing Company.

Section 2 of the original asks that the banner be changed when the program is modified, so that it is
clear which version is which, and that a modified system not be called simply 'METAFONT'. That name is
reserved for implementations whose compatibility has been confirmed by the TRAP test. So the banner of
this translation is `This is METAFONT, Version 2.71828182 (GWEB)`.
