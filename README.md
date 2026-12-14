# METAFONT: the English GWEB edition

This is Donald Knuth's METAFONT source, `mf.web` (version 2.71828182), translated into Go as a literate
program, with English commentary that follows Knuth's own. A single file, `mf.gw`, yields both the document
(`mf.pdf`) and the executable (`build/mf`).

- It keeps the original's sections, names, and structure, and adds 26 figures.
- It produces the same TFM and GF files as the real METAFONT and passes Knuth's TRAP test.
- The faithful translation is on the `main` branch. The `go-native` branch is reworked in idiomatic Go for
  speed, with identical output, and this `english` branch is its English edition. Reading ten fonts three
  times each takes about 0.70 s (faithful version 1.26 s, TeX Live 0.79 s).

## Reading

The PDFs are in the repository, so there is no need to build anything.

| File | Contents |
| --- | --- |
| `mf.pdf` | The translation (about 850 pages) |
| `mf-twill.pdf` | The same, with a mini-index on every two-page spread |
| `mf-twill-deco.pdf` | The above, with a frame around each page |
| `mf-figures.pdf` | The figures alone |

The commentary is Knuth's, adapted to the Go code and extended where this version departs from the original, so
it can be followed alongside *METAFONT: The Program*. Identifiers are the original's in camel case (`get_next`
is `getNext`). Section numbers differ because long sections were split. The code is the same, token for token,
as in the Korean edition on the `go-native` branch; `orig/names.tsv` pairs the original section names with the
Korean ones.

The map in section 8 (Figure 1) shows the overall flow. Problems found in the original are listed under
"bugs" in the index.

## Building

You need [Go](https://go.dev/) 1.27.2 or later, [GWEB](https://github.com/sjnam/gweb) (`gtangle`, `gweave`),
TeX Live, and [qpdf](https://qpdf.sourceforge.io/). The mini-index editions also need
[gtwill](https://github.com/sjnam/gtwill).

```sh
make            # build/mf and mf.pdf
make build      # program only
make pdf        # document only
make check      # check the typesetting
make pdfs       # remake all five PDFs in the repository
```

The other targets are listed at the top of the `Makefile`. If you change `mf.gw`, run `make pdfs` and commit
the PDFs with it.

## Running

```sh
make base       # makes build/plain.base
cd build
./mf '&plain \mode=lowres; mag=3; input cmr10'   # cmr10.tfm and cmr10.600gf
```

With `-ini` as the first argument it runs as INIMF. All other arguments are read as the first line typed
after `**`, so TeX Live options such as `-interaction=` do not work. Input files are looked up in the current
directory, then `MFINPUTS`, then TeX Live. There is no screen output, and base files are not compatible with
TeX Live's.

`make install` creates `~/.local/bin/mf`, which works without `&plain`. That directory must come before
TeX Live's in `PATH`. Set `PREFIX` to install elsewhere; `make uninstall` removes it.

## Testing

```sh
make compare    # compare 11 fonts with TeX Live's mf-nowin
make trap       # the TRAP test
make regress    # compare output with the faithful translation (tag faithful)
make fuzz       # the same comparison on random input
```

TFM and GF files must match byte for byte. The only differences left in the TRAP test are ones *trapman*
allows, such as the banner and the string count. The scripts in `tests/` describe the procedures and the
tools they need.

## Copyright and name

The copyright of the original `mf.web` belongs to Knuth (1984). The original asks that a modified file not be
called `mf.web` and that its banner be changed. Hence this file is `mf.gw`, and its banner is
`This is METAFONT, Version 2.71828182 (GWEB)`. TeX is a trademark of the American Mathematical Society, and
METAFONT is a trademark of Addison-Wesley Publishing Company.
