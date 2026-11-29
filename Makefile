# 한글 GWEB으로 옮긴 METAFONT (mf.gw)
#
#   make            프로그램(build/mf)과 문서(mf.pdf)를 만든다
#   make build      mf.gw에서 Go 소스를 뽑아(gtangle) build/mf를 만든다
#   make pdf        mf.gw를 조판해(gweave, luatex 두 번) mf.pdf를 만든다
#   make check      mf.pdf의 조판 경고와 조용히 깨진 조판을 센다(둘 다 0이어야 한다)
#   make base       build/plain.base를 만든다(INIMF로 plain.mf를 읽고 dump)
#   make compare    글꼴 몇 개를 진짜 METAFONT(mf-nowin)로 만든 것과 비교한다
#   make trap       커누스의 TRAP 테스트를 돌린다
#   make test       compare와 trap을 모두 돌린다
#   make regress    기준 판(BASE, 기본 faithful)의 METAFONT와 출력이 바이트까지 같은지 본다(trap을 먼저 돌린다)
#   make pgo        프로파일 기반 최적화에 쓸 default.pgo를 새로 만든다(리눅스가 아니면 docker)
#   make fuzz       기준 판의 METAFONT와 출력을 견주는 차등 퍼징을 FUZZTIME(기본 1m) 동안 돌린다
#   make install    mf 명령이 이 METAFONT를 부르게 한다(PREFIX, 기본 ~/.local)
#   make uninstall  make install로 설치한 것을 지운다
#   make clean      만든 것을 지운다(저장소에 두는 PDF는 남긴다)
#   make deco       테두리에 액자를 두른 문서(mf-deco.pdf)를 만든다
#   make twill      쪽마다 미니 색인을 붙인 문서(mf-twill.pdf)를 gtwill로 만든다
#   make twill-deco 미니 색인과 액자를 함께 붙인 문서(mf-twill-deco.pdf)를 만든다
#   make figures    번역 문서의 그림을 모두 모은 문서(mf-figures.pdf)를 만든다
#   make pdfs       저장소에 두는 PDF 다섯 가지를 모두 새로 만든다(mf.gw를 고쳤으면 커밋 전에)

BUILD = build

.PHONY: all build pdf check base compare trap test regress pgo fuzz install uninstall clean deco twill twill-deco figures pdfs

all: build pdf

mf.go: mf.gw
	gtangle mf.gw

# default.pgo가 있으면 go build가 저절로 그것으로 프로파일 기반 최적화를 한다
$(BUILD)/mf: mf.go go.mod $(wildcard default.pgo)
	@mkdir -p $(BUILD)
	go build -o $(BUILD)/mf .

build: $(BUILD)/mf

# 절 번호 참조(\secref)를 맞추려면 luatex를 두 번 돌려야 한다.
# gweave는 차례를 맨 끝에 두므로, qpdf로 차례를 맨 앞으로 옮긴다. 차례가 몇 쪽인지는
# mf.gw의 \topofcontents가 로그에 적어 둔 "TOC begins after page B"로 안다:
# B+1쪽부터 끝까지가 차례다.
# $(1)은 조판할 .tex 파일의 이름(곧 \jobname), $(2)는 바꿈 파일이다.
define weave
	$(if $(2),mkdir -p $(BUILD) && gweave -o $(BUILD) mf.gw $(2) && mv $(BUILD)/mf.tex $(1).tex,gweave mf.gw)
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(call movetoc,$(1))
endef

# $(1).pdf의 맨 끝에 있는 차례를 맨 앞으로 옮긴다.
define movetoc
	@b=$$(sed -n 's/^TOC begins after page \([0-9][0-9]*\)$$/\1/p' $(1).log); \
	test -n "$$b" || { echo "$(1).log에 차례의 시작 쪽이 없다" >&2; exit 1; }; \
	echo "qpdf $(1).pdf --pages $(1).pdf $$((b+1))-z,1-$$b -- $(1)-toc.pdf"; \
	qpdf $(1).pdf --pages $(1).pdf $$((b+1))-z,1-$$b -- $(1)-toc.pdf
	mv $(1)-toc.pdf $(1).pdf
endef

mf.pdf: mf.gw metalion.pdf
	$(call weave,mf)

pdf: mf.pdf

check: mf.pdf
	@n=$$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' mf.log); \
	echo "조판 경고: $$n"; test $$n -eq 0
	@python3 tests/typeset-check.py

$(BUILD)/plain.base: $(BUILD)/mf
	cd $(BUILD) && ./mf -ini plain dump </dev/null

base: $(BUILD)/plain.base

compare: $(BUILD)/mf
	tests/compare.sh

trap:
	tests/trap.sh

test: compare trap

# make regress와 make fuzz가 견줄 기준 판. 꼬리표 faithful은 원본 mf.web을 충실히 옮긴 판,
# 곧 go-native가 갈라지기 직전의 커밋이다. 다른 커밋이나 가지와 견주려면 BASE=main처럼 준다.
BASE = faithful

regress: $(BUILD)/mf trap
	BASE=$(BASE) tests/regress.sh -t

pgo: mf.go
	tests/pgo.sh

# 차등 퍼징의 기준: 기준 판의 mf.gw로 만든 METAFONT. 이름을 바꾸기 전의 판(꼬리표 faithful)에는
# mf.w로 있으므로 그것을 mf.gw로 꺼낸다. 기준마다 디렉터리를 따로 두므로 BASE를
# 바꾸면 새로 만든다. 가지 이름을 주었다면 그 가지가 움직여도 저절로 다시 만들지는 않으니
# build/ref-가지이름을 지운다.
REF = $(BUILD)/ref-$(BASE)
$(REF)/mf:
	@mkdir -p $(REF)
	git show $(BASE):mf.gw > $(REF)/mf.gw 2>/dev/null || git show $(BASE):mf.w > $(REF)/mf.gw
	cp go.mod $(REF)/
	cd $(REF) && gtangle mf.gw >/dev/null && go build -o mf .

FUZZTIME = 1m
fuzz: $(BUILD)/mf $(REF)/mf
	MFREF=$(CURDIR)/$(REF)/mf go test ./tests/fuzz -run=FuzzSame -fuzz=FuzzSame -fuzztime=$(FUZZTIME)

# 실행 파일과 그것으로 만든 plain 기반은 $(MFDIR)에 두고, $(BINDIR)/mf에는 MFBASES를
# $(MFDIR)로 놓고 그 실행 파일을 부르는 작은 스크립트를 둔다. MFBASES는 TeX Live의
# 프로그램들도 쓰는 변수이므로 셸 전체에 놓지 않고 이 스크립트 안에서만 놓는다.
# 첫 줄에 `&기반'이 없으면 MFBASES의 plain.base를 읽으므로 `mf "\mode=localfont; input cmr10"'처럼
# 쓸 수 있다. $(BINDIR)이 PATH에서 TeX Live의 디렉터리보다 앞에 있어야 mf가 이것을 부른다.
PREFIX = $(HOME)/.local
BINDIR = $(PREFIX)/bin
MFDIR = $(PREFIX)/share/gomf
MARK = installed by metafont-the-program

install: $(BUILD)/mf
	@if [ -e $(BINDIR)/mf ] && ! grep -q '$(MARK)' $(BINDIR)/mf 2>/dev/null; then \
	  echo "$(BINDIR)/mf가 이미 있다. 이 저장소가 설치한 것이 아니므로 덮어쓰지 않는다." >&2; exit 1; fi
	mkdir -p $(BINDIR) $(MFDIR)
	cp $(BUILD)/mf $(MFDIR)/mf
	cd $(MFDIR) && rm -f plain.base && ./mf -ini plain dump </dev/null >/dev/null && rm -f plain.log
	printf '%s\n' '#!/bin/sh' '# $(MARK)' \
	  'MFBASES="$(MFDIR)" exec "$(MFDIR)/mf" "$$@"' > $(BINDIR)/mf
	chmod +x $(BINDIR)/mf
	@echo "설치했다: $(BINDIR)/mf -> $(MFDIR)/mf (셸에서 hash -r 한 뒤 which mf로 확인한다)"

uninstall:
	@if [ -e $(BINDIR)/mf ] && ! grep -q '$(MARK)' $(BINDIR)/mf 2>/dev/null; then \
	  echo "$(BINDIR)/mf는 이 저장소가 설치한 것이 아니므로 지우지 않는다." >&2; exit 1; fi
	rm -f $(BINDIR)/mf
	rm -rf $(MFDIR)

# 액자를 두른 판은 mf-deco.pdf로 따로 만들어 mf.pdf를 건드리지 않는다
mf-deco.pdf: mf.gw mf-deco.ch metalion.pdf decoframe.pdf
	$(call weave,mf-deco,mf-deco.ch)

deco: mf-deco.pdf

# 그림 모음은 mf.gw의 그림을 모두 모은 문서다. gweave의 출력에서 그림 코드와 절 번호를
# 뽑으므로(figures/figures.py) 번역 문서의 그림과 어긋나지 않는다. 제목은 figures/figures.tsv에
# 적는다. gweave의 출력은 build/figures에 두어 mf.pdf의 mf.tex와 섞이지 않게 한다.
$(BUILD)/figures/mf.tex: mf.gw
	@mkdir -p $(BUILD)/figures
	gweave -o $(BUILD)/figures mf.gw

mf-figures.tex: $(BUILD)/figures/mf.tex figures/figures.py figures/figures.tsv
	python3 figures/figures.py $(BUILD)/figures/mf.tex figures/figures.tsv >$@.tmp
	mv $@.tmp $@

mf-figures.pdf: mf-figures.tex
	luatex --interaction=nonstopmode mf-figures.tex >/dev/null
	@n=$$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' mf-figures.log); \
	echo "조판 경고: $$n"; test $$n -eq 0

figures: mf-figures.pdf

# 미니 색인을 붙인 판은 커누스가 TWILL로 TeX: The Program을 찍은 방식을 따른다. 도구는
# gtwill(https://github.com/sjnam/gtwill)이고, 미니 색인을 정렬하는 gtwill-refsort와
# 매크로 gtwimac.tex가 함께 깔려 있어야 한다(gtwill 저장소에서 make install).
# 도구 gtwill이 gweave 자리에 들어가고, luatex는 세 번 돈다. 첫 번째는 \secref가 쓰는
# .ref 파일을 얻으려고, 두 번째는 맞는 \secref로 쪽을 나누어 정렬하지 않은 미니 색인을
# .mref 파일에 쓰려고 돈다. 그것을 gtwill-refsort로 정렬한 .smref 파일을 세 번째가 읽는다.
# 지난번의 .smref 파일이 남아 있으면 앞의 두 번이 그것을 읽어 버리므로 먼저 지운다.
# 쪽 나누기가 바뀌므로 판을 고칠 때마다 처음부터 다시 만들어야 한다.
GTWILL ?= gtwill
GTWILL_REFSORT ?= gtwill-refsort

define twill
	mkdir -p $(BUILD) && $(GTWILL) -o $(BUILD) mf.gw $(2) && mv $(BUILD)/mf.tex $(1).tex
	rm -f $(1).smref
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(GTWILL_REFSORT) < $(1).mref > $(1).smref
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	@echo "$(1).pdf: 조판 경고 $$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' $(1).log)"
	$(call movetoc,$(1))
endef

mf-twill.pdf: mf.gw mf.bux metalion.pdf
	$(call twill,mf-twill)

twill: mf-twill.pdf

# 액자도 두르려면 mf-deco.ch를 그대로 쓴다. 거기서 \twillbackground를 \FrameBG로 둔다.
mf-twill-deco.pdf: mf.gw mf.bux mf-deco.ch metalion.pdf decoframe.pdf
	$(call twill,mf-twill-deco,mf-deco.ch)

twill-deco: mf-twill-deco.pdf

# 결과물 PDF 다섯 가지는 누구나 빌드 없이 읽을 수 있게 저장소에 둔다. git은 파일의 시각을
# 지키지 않으므로 make가 낡았는지 알 수 없다. 그래서 늘 처음부터 다시 만든다.
PDFS = mf.pdf mf-deco.pdf mf-twill.pdf mf-twill-deco.pdf mf-figures.pdf

pdfs:
	rm -f $(PDFS)
	$(MAKE) $(PDFS)

clean:
	rm -rf $(BUILD) mf.go mf.tex mf.log mf.toc mf.ref mf.idx mf.scn\
	  mf-deco.tex mf-deco.log mf-deco.toc mf-deco.ref\
	  mf-twill.tex mf-twill.log mf-twill.toc mf-twill.ref mf-twill.mref mf-twill.smref\
	  mf-twill-deco.tex mf-twill-deco.log mf-twill-deco.toc mf-twill-deco.ref\
	  mf-twill-deco.mref mf-twill-deco.smref\
	  mf-figures.tex mf-figures.log mf-figures.ref
