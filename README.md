# METAFONT: 한글 GWEB 판

[English](README.en.md)

도널드 커누스의 METAFONT 소스 `mf.web`(판 2.71828182)을 한글과 Go로 옮긴 문학적 프로그램이다.
파일 `mf.gw` 하나에서 문서(`mf.pdf`)와 실행 파일(`build/mf`)이 함께 나온다.

- 원본의 절, 이름, 짜임새를 그대로 따랐고, 원본에 없는 그림 26장을 보탰다.
- 진짜 METAFONT와 같은 TFM과 GF를 만들고, 커누스의 TRAP 테스트를 통과한다.
- 원본을 충실히 옮긴 판은 `main` 가지에 있다. 이 `go-native` 가지는 출력을 그대로 둔 채 Go답게 고쳐
  빠르게 한 판이다. 글꼴 열 개를 세 번씩 읽는 데 0.70초쯤 걸린다(충실한 판 1.26초, TeX Live 0.79초).

## 읽기

빌드하지 않아도 저장소의 PDF를 바로 읽을 수 있다.

| 파일 | 내용 |
| --- | --- |
| `mf.pdf` | 번역 문서(약 920쪽) |
| `mf-twill.pdf` | 펼친 두 쪽마다 미니 색인을 붙인 판 |
| `mf-deco.pdf`, `mf-twill-deco.pdf` | 위의 두 판에 액자를 두른 것 |
| `mf-figures.pdf` | 그림 모음 |

전체의 흐름은 8절의 지도(그림 1)에 있다. 긴 절을 나눈 탓에 절 번호는 원본과 다르다.
커누스의 책 *METAFONT: The Program*과 나란히 읽을 때는 절 이름 대응표 `orig/names.tsv`를 쓴다.
식별자는 `get_next`를 `getNext`로 쓰는 식으로 바꾸었다.
원본에서 찾은 문제들은 찾아보기의 "bugs" 항목에 모았다.

## 빌드

[Go](https://go.dev/) 1.27.2 이상, [GWEB](https://github.com/sjnam/gweb)(`gtangle`, `gweave`), TeX Live, [qpdf](https://qpdf.sourceforge.io/)가
필요하다. 미니 색인판에는 [gtwill](https://github.com/sjnam/gtwill)도 쓴다.

```sh
make            # build/mf와 mf.pdf
make build      # 프로그램만
make pdf        # 문서만
make check      # 조판 검사
make pdfs       # 저장소의 PDF 다섯 가지를 모두 새로 만든다
```

나머지 명령은 `Makefile` 첫머리에 있다. 본문 `mf.gw`를 고쳤으면 `make pdfs`로 만든 PDF도 함께 커밋한다.

## 실행

```sh
make base       # build/plain.base를 만든다
cd build
./mf '&plain \mode=lowres; mag=3; input cmr10'   # cmr10.tfm과 cmr10.600gf
```

첫 인자로 `-ini`를 주면 INIMF로 작동한다. 나머지 인자는 `**` 뒤에 치는 첫 줄로 읽으므로,
`-interaction=` 같은 TeX Live의 옵션은 듣지 않는다. 입력 파일은 현재 디렉터리, `MFINPUTS`, TeX Live의
순서로 찾는다. 화면 출력은 없고, 기반 파일은 TeX Live의 것과 호환되지 않는다.

설치는 `make install`로 한다. 그러면 `~/.local/bin/mf`가 생기고 `&plain` 없이 쓸 수 있다. 이 디렉터리가 `PATH`에서
TeX Live보다 앞에 있어야 한다. 설치할 곳은 `PREFIX`로 바꾸고, 지울 때는 `make uninstall`을 쓴다.

## 테스트

```sh
make compare    # 글꼴 11개를 TeX Live의 mf-nowin과 비교한다
make trap       # TRAP 테스트
make regress    # 원본을 충실히 옮긴 판(꼬리표 faithful)과 출력을 비교한다
make fuzz       # 같은 판과 무작위 입력으로 비교한다
```

TFM과 GF는 모두 바이트까지 같아야 한다. TRAP 테스트에서 남는 차이는 배너와 문자열 수처럼 *trapman*이
허용하는 것뿐이다. 자세한 절차와 필요한 도구는 `tests/`의 스크립트에 적어 두었다.

## 저작권과 이름

원본 `mf.web`의 저작권은 커누스에게 있다(1984). 원본은 고친 파일을 `mf.web`이라고 부르지 말고 배너도
바꾸라고 한다. 그래서 이 번역은 파일 이름이 `mf.gw`이고, 배너는 `This is METAFONT, Version 2.71828182 (GWEB)`이다.
TeX은 미국 수학회의, METAFONT는 Addison-Wesley 출판사의 상표다.
