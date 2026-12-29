# 한글 GWEB으로 옮긴 METAFONT (mf.gw)
#
# mf.gw는 원본 mf.web을 충실히 옮긴 판이다. 거기에 변경 파일 go-native.ch를 입히면 Go답게
# 빠르게 고친 판(go-native)이 된다. 앞의 것은 맨 위에서, 뒤의 것은 build/native/에서 만든다.
#
#   make              두 판의 프로그램(build/mf, build/native/mf)과 문서(mf.pdf, mf-native.pdf)를 만든다
#   make build        mf.gw에서 Go 소스를 뽑아(gtangle) build/mf를 만든다
#   make native       mf.gw에 go-native.ch를 입혀 build/native/mf를 만든다
#   make pdf          mf.gw를 조판해(gweave, luatex) mf.pdf를 만든다
#   make native-pdf   go-native 판을 조판해 mf-native.pdf를 만든다
#   make check        두 문서의 조판 경고와 조용히 깨진 조판을 센다(모두 0이어야 한다)
#   make base         build/plain.base를 만든다(INIMF로 plain.mf를 읽고 dump)
#   make compare      글꼴 몇 개를 두 판으로 만들어 저마다 진짜 METAFONT(mf-nowin)로 만든 것과 비교한다
#   make trap         커누스의 TRAP 테스트를 두 판으로 돌린다
#   make vet          두 판의 Go 소스와 퍼징 테스트를 go vet으로 살핀다
#   make test         vet, compare, trap을 모두 돌린다
#   make regress      go-native 판의 출력이 충실한 판과 바이트까지 같은지 본다(trap을 먼저 돌린다)
#   make pgo          go-native 판의 프로파일 기반 최적화에 쓸 go-native.pgo를 새로 만든다(리눅스가 아니면 docker)
#   make fuzz         두 판의 출력을 견주는 차등 퍼징을 FUZZTIME(기본 1m) 동안 돌린다
#   make install      mf 명령이 go-native 판의 METAFONT를 부르게 한다(PREFIX, 기본 ~/.local)
#   make uninstall    make install로 설치한 것을 지운다
#   make clean        만든 것을 지운다(저장소에 두는 PDF는 남긴다)
#   make deco         테두리에 액자를 두른 문서(mf-deco.pdf)를 만든다
#   make twill        쪽마다 미니 색인을 붙인 문서(mf-twill.pdf)를 gtwill로 만든다
#   make twill-deco   미니 색인과 액자를 함께 붙인 문서(mf-twill-deco.pdf)를 만든다
#   make native-twill go-native 판에 미니 색인을 붙인 문서(mf-native-twill.pdf)를 만든다
#   make figures      번역 문서의 그림을 모두 모은 문서(mf-figures.pdf)를 만든다
#   make pdfs         저장소에 두는 PDF 여섯 가지를 모두 새로 만든다(mf.gw나 go-native.ch를 고쳤으면 커밋 전에)

BUILD = build
NATIVE = $(BUILD)/native

.PHONY: all build native pdf native-pdf check base compare trap vet test regress pgo fuzz install uninstall\
  clean deco twill twill-deco native-twill figures pdfs

all: build native pdf native-pdf

mf.go: mf.gw
	gtangle mf.gw

$(BUILD)/mf: mf.go go.mod
	@mkdir -p $(BUILD)
	go build -o $(BUILD)/mf .

build: $(BUILD)/mf

# go-native 판은 mf.gw와 go-native.ch를 build/native/에 옮겨 놓고 거기서 뽑는다. gweave와 gtwill은
# 웹 옆의 mf.go를 Go 타입 검사기로 살피므로(아래 mf.pdf 규칙의 설명), 두 판의 mf.go가 섞이지
# 않도록 디렉터리를 나눈다. build/native는 같은 모듈 안의 다른 패키지 디렉터리이므로 맨 위의
# go.mod를 그대로 쓴다. 프로파일 go-native.pgo는 그 디렉터리에 default.pgo로 놓아 go build가
# 저절로 쓰게 한다. 맨 위에 default.pgo로 두면 충실한 판의 빌드에도 걸리기 때문이다.
$(NATIVE)/mf.go: mf.gw go-native.ch $(wildcard go-native.pgo)
	@mkdir -p $(NATIVE)
	cp mf.gw go-native.ch $(NATIVE)/
	$(if $(wildcard go-native.pgo),cp go-native.pgo $(NATIVE)/default.pgo,rm -f $(NATIVE)/default.pgo)
	cd $(NATIVE) && gtangle mf.gw go-native.ch

$(NATIVE)/mf: $(NATIVE)/mf.go go.mod
	go build -o $(NATIVE)/mf ./$(NATIVE)

native: $(NATIVE)/mf

# 절 번호 참조(\secref)를 맞추려면 luatex를 두 번 돌려야 한다.
# $(1)은 조판할 .tex 파일의 이름(곧 \jobname), $(2)는 gweave에 줄 웹과 바꿈 파일이다.
# $(2)가 비어 있으면 mf.gw만 맨 위에서 조판한다.
define weave
	$(if $(2),mkdir -p $(BUILD) && gweave -o $(BUILD) $(2) && mv $(BUILD)/mf.tex $(1).tex,gweave mf.gw)
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(call lastrun,$(1))
endef

# 마지막 조판. mf.gw는 차례를 맨 앞에 찍는데, 그 차례는 지난번 조판이 남긴 $(1).toc에서
# 온다. 이번 조판이 새로 쓴 $(1).toc가 그것과 다르면 차례의 쪽 번호가 어긋났으니 한 번 더
# 돌린다. 차례가 몇 쪽이든 본문은 1쪽부터이므로, 그 한 번으로 본문의 쪽은 바뀌지 않는다.
define lastrun
	@cp $(1).toc $(1).toc.old
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	@cmp -s $(1).toc.old $(1).toc || { echo "$(1).toc가 바뀌어 한 번 더 조판한다"; \
	  luatex --interaction=nonstopmode $(1).tex >/dev/null; }
	@rm -f $(1).toc.old
endef

# gweave와 gtwill은 웹 옆의 mf.go를 Go 타입 검사기로 살펴 타입은 굵게, 다른 패키지에서
# 가져온 상수는 타자체로 찍는다.
# mf.go가 없으면 아무 말 없이 그 일을 건너뛰므로, 문서를 짜는 규칙은 모두 mf.go를 먼저
# 만든다. 새로 뽑았다고 문서까지 다시 짤 까닭은 없으니 순서만 정하는 선행 조건(|)으로 둔다.
mf.pdf: mf.gw metalion.pdf | mf.go
	$(call weave,mf)

pdf: mf.pdf

mf-native.pdf: mf.gw go-native.ch metalion.pdf | $(NATIVE)/mf.go
	$(call weave,mf-native,$(NATIVE)/mf.gw $(NATIVE)/go-native.ch)

native-pdf: mf-native.pdf

check: mf.pdf mf-native.pdf
	@s=0; for j in mf mf-native; do \
	  n=$$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' $$j.log); \
	  echo "$$j.pdf 조판 경고: $$n"; s=$$((s+n)); done; test $$s -eq 0
	@r=0; python3 tests/typeset-check.py mf mf.gw || r=1; \
	  python3 tests/typeset-check.py mf-native mf.gw go-native.ch || r=1; exit $$r

$(BUILD)/plain.base: $(BUILD)/mf
	cd $(BUILD) && ./mf -ini plain dump </dev/null

base: $(BUILD)/plain.base

compare: $(BUILD)/mf $(NATIVE)/mf
	tests/compare.sh
	tests/compare.sh -n

trap:
	tests/trap.sh
	tests/trap.sh -n

vet: mf.go $(NATIVE)/mf.go
	go vet . ./$(NATIVE) ./tests/fuzz

test: vet compare trap

regress: $(BUILD)/mf $(NATIVE)/mf trap
	tests/regress.sh -t

pgo: $(NATIVE)/mf.go
	tests/pgo.sh

FUZZTIME = 1m
fuzz: $(BUILD)/mf $(NATIVE)/mf
	MFOURS=$(CURDIR)/$(NATIVE)/mf MFREF=$(CURDIR)/$(BUILD)/mf \
	  go test ./tests/fuzz -run=FuzzSame -fuzz=FuzzSame -fuzztime=$(FUZZTIME)

# 실행 파일과 그것으로 만든 plain 기반은 $(MFDIR)에 두고, $(BINDIR)/mf에는 MFBASES를
# $(MFDIR)로 놓고 그 실행 파일을 부르는 작은 스크립트를 둔다. MFBASES는 TeX Live의
# 프로그램들도 쓰는 변수이므로 셸 전체에 놓지 않고 이 스크립트 안에서만 놓는다.
# 첫 줄에 `&기반'이 없으면 MFBASES의 plain.base를 읽으므로 `mf "\mode=localfont; input cmr10"'처럼
# 쓸 수 있다. $(BINDIR)이 PATH에서 TeX Live의 디렉터리보다 앞에 있어야 mf가 이것을 부른다.
# 설치하는 것은 빠른 go-native 판이다.
PREFIX = $(HOME)/.local
BINDIR = $(PREFIX)/bin
MFDIR = $(PREFIX)/share/gomf
MARK = installed by metafont-the-program

install: $(NATIVE)/mf
	@if [ -e $(BINDIR)/mf ] && ! grep -q '$(MARK)' $(BINDIR)/mf 2>/dev/null; then \
	  echo "$(BINDIR)/mf가 이미 있다. 이 저장소가 설치한 것이 아니므로 덮어쓰지 않는다." >&2; exit 1; fi
	mkdir -p $(BINDIR) $(MFDIR)
	cp $(NATIVE)/mf $(MFDIR)/mf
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
mf-deco.pdf: mf.gw mf-deco.ch metalion.pdf decoframe.pdf | mf.go
	$(call weave,mf-deco,mf.gw mf-deco.ch)

deco: mf-deco.pdf

# 그림 모음은 mf.gw의 그림을 모두 모은 문서다. gweave의 출력에서 그림 코드와 절 번호를
# 뽑으므로(figures/figures.py) 번역 문서의 그림과 어긋나지 않는다. 제목은 figures/figures.tsv에
# 적는다. gweave의 출력은 build/figures에 두어 mf.pdf의 mf.tex와 섞이지 않게 한다.
$(BUILD)/figures/mf.tex: mf.gw | mf.go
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
# $(2)는 gtwill에 줄 웹과 바꿈 파일이다.
GTWILL ?= gtwill
GTWILL_REFSORT ?= gtwill-refsort

define twill
	mkdir -p $(BUILD) && $(GTWILL) -o $(BUILD) $(2) && mv $(BUILD)/mf.tex $(1).tex
	rm -f $(1).smref
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	luatex --interaction=nonstopmode $(1).tex >/dev/null
	$(GTWILL_REFSORT) < $(1).mref > $(1).smref
	$(call lastrun,$(1))
	@echo "$(1).pdf: 조판 경고 $$(grep -ac 'Overfull\|Underfull\|Error\|Missing\|Undefined' $(1).log)"
endef

mf-twill.pdf: mf.gw mf.bux metalion.pdf | mf.go
	$(call twill,mf-twill,mf.gw)

twill: mf-twill.pdf

# 액자도 두르려면 mf-deco.ch를 그대로 쓴다. 거기서 \twillbackground를 \FrameBG로 둔다.
mf-twill-deco.pdf: mf.gw mf.bux mf-deco.ch metalion.pdf decoframe.pdf | mf.go
	$(call twill,mf-twill-deco,mf.gw mf-deco.ch)

twill-deco: mf-twill-deco.pdf

# go-native 판은 절 번호가 다르므로 미니 색인의 보탬 파일도 따로 go-native.bux로 둔다.
# gtwill은 그것을 웹 옆의 mf.bux로 찾는다(맨 위의 mf.bux보다 먼저).
$(NATIVE)/mf.bux: go-native.bux
	@mkdir -p $(NATIVE)
	cp go-native.bux $@

mf-native-twill.pdf: mf.gw go-native.ch $(NATIVE)/mf.bux metalion.pdf | $(NATIVE)/mf.go
	$(call twill,mf-native-twill,$(NATIVE)/mf.gw $(NATIVE)/go-native.ch)

native-twill: mf-native-twill.pdf

# 결과물 PDF 여섯 가지는 누구나 빌드 없이 읽을 수 있게 저장소에 둔다. git은 파일의 시각을
# 지키지 않으므로 make가 낡았는지 알 수 없다. 그래서 늘 처음부터 다시 만든다.
PDFS = mf.pdf mf-deco.pdf mf-twill.pdf mf-twill-deco.pdf mf-figures.pdf mf-native.pdf

pdfs:
	rm -f $(PDFS)
	$(MAKE) $(PDFS)

clean:
	rm -rf $(BUILD) mf.go mf.tex mf.log mf.toc mf.ref mf.idx mf.scn\
	  mf-deco.tex mf-deco.log mf-deco.toc mf-deco.ref\
	  mf-native.tex mf-native.log mf-native.toc mf-native.ref\
	  mf-twill.tex mf-twill.log mf-twill.toc mf-twill.ref mf-twill.mref mf-twill.smref\
	  mf-twill-deco.tex mf-twill-deco.log mf-twill-deco.toc mf-twill-deco.ref\
	  mf-twill-deco.mref mf-twill-deco.smref\
	  mf-native-twill.tex mf-native-twill.log mf-native-twill.toc mf-native-twill.ref\
	  mf-native-twill.mref mf-native-twill.smref\
	  mf-figures.tex mf-figures.log mf-figures.ref
