# METAFONT: the Korean GWEB edition

This is Donald Knuth's METAFONT source, `mf.web` (version 2.71828182), translated into Korean and Go as a
literate program. A single file, `mf.gw`, yields both the document (`mf.pdf`) and the executable (`build/mf`).

- It keeps the original's sections, names, and structure, and adds 26 figures.
- It produces the same TFM and GF files as the real METAFONT and passes Knuth's TRAP test.

`mf.gw` is a faithful translation of the original. The change file `go-native.ch` turns it into a second
edition that reworks it in idiomatic Go for speed, with goroutines, maps, methods, and `unsafe`. Reading ten
fonts three times each takes 1.21 s with the faithful edition, 0.68 s with the go-native one, and 0.83 s with
TeX Live's `mf-nowin`. The output is identical byte for byte.

## Reading

The PDFs are in the repository, so there is no need to build anything.

| File | Contents |
| --- | --- |
| `mf.pdf` | The translation (about 900 pages) |
| `mf-twill.pdf` | The same, with a mini-index on every two-page spread |
| `mf-deco.pdf`, `mf-twill-deco.pdf` | The two above, with a frame around each page |
| `mf-figures.pdf` | The figures alone, with English titles |
| `mf-native.pdf` | The go-native edition (about 920 pages); what it changes, and why, is told right after section 1 |

The commentary is in Korean, but the Go code can be followed alongside Knuth's *METAFONT: The Program*.
Identifiers are the original's in camel case (`get_next` is `getNext`). Section numbers differ because long
sections were split; `orig/names.tsv` pairs the English section names with the Korean ones.

The map in section 6 (Figure 1) shows the overall flow. Problems found in the original are listed under
"bugs" in the index.

## Building

You need [Go](https://go.dev/) 1.27.2 or later, [GWEB](https://github.com/sjnam/gweb) (`gtangle`, `gweave`),
and TeX Live. The mini-index editions also need
[gtwill](https://github.com/sjnam/gtwill).

```sh
make            # both programs and both documents
make build      # build/mf only
make native     # build/native/mf only
make pdf        # mf.pdf only
make native-pdf # mf-native.pdf only
make check      # check the typesetting of both documents
make pdfs       # remake all six PDFs in the repository
```

The faithful edition is built in the top directory as `build/mf`. The go-native edition is tangled and built
in `build/native/` as `build/native/mf`, so that the two `mf.go` files do not mix.

A fix that belongs to both editions goes into `mf.gw`; a change for speed goes into `go-native.ch`. If you
change a file used in typesetting (`mf.gw`, `go-native.ch`, `mf-deco.ch`, `mf.bux`, `go-native.bux`, and so
on), run `make pdfs` and commit the PDFs with it. The other targets are listed at the top of the `Makefile`.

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

`make install` creates `~/.local/bin/mf`, which runs the go-native edition and works without `&plain`. That
directory must come before TeX Live's in `PATH`. Set `PREFIX` to install elsewhere; `make uninstall` removes
it.

## Testing

```sh
make test       # go vet, 11 fonts against TeX Live's mf-nowin, the TRAP test, for both editions
make regress    # compare the output of the go-native edition with the faithful one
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
