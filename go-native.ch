go-native.ch: mf.gw를 Go답게 빠르게 고친 판(go-native)으로 바꾸는 변경 파일

mf.gw는 커누스의 mf.web을 한글과 Go로 충실히 옮긴 것이다. 이 변경 파일은 거기에
고루틴과 채널, 맵, 메서드, unsafe 패키지까지 Go가 주는 것을 아낌없이 써서 빠르게
만든 판을 덧댄다. 무엇을 왜 고쳤는지는 이 파일이 mf.gw의 1절 바로 뒤에 넣는 절들에
적어 두었다.

    gtangle mf.gw go-native.ch      Go 소스(mf.go)를 뽑는다
    gweave mf.gw go-native.ch       문서(mf.tex)를 짠다

Makefile은 충실한 판의 mf.go와 섞이지 않도록 build/native/에서 이 일을 한다
(make native, make native-pdf).

변경마다 붙은 [부.절]은 mf.gw의 부와 절 번호이고, l.은 mf.gw의 줄 번호다.
변경 밖의 글은 GWEB이 읽지 않고 건너뛴다.

@x [0.0] l.121
@s os.File int
@y
@s os.File int
@s sync.WaitGroup int
@z

@x [1.1] l.130
이 프로그램이 무엇보다 먼저 노리는 것은 \MF의 알고리즘을 될 수 있는 대로 또렷하게
설명하는 일이다. 그러다 보니 컴파일러가 이 프로그램을 어떤 기계어로 옮겼을 때 아주
빠르게 돌지는 않을 수도 있다. 그래도 조금만 손보면 갖가지 운영 환경에서 효율적으로
돌아가도록 짜 두었다. 이렇게 손보기 쉬운 것은 이 문서를 \.{GWEB}으로 썼기 때문이다.
\.{GWEB}의 이름 있는 절과 바꿈 파일을 쓰면, 필요한 손질 대부분을 프로그램 본문은
건드리지 않고 덧붙일 수 있다. 또 아래 프로그램은 \GO/에만 있는 별난 기능을 거의 쓰지
않으므로, 다른 언어로 반쯤 기계적으로 옮기기도 어렵지 않다.
@y
이 프로그램이 바라는 것은 두 가지다. 하나는 \MF의 알고리즘을 될 수 있는 대로 또렷하게
설명하는 일이고, 다른 하나는 \GO/에서 될 수 있는 대로 빠르게 도는 일이다. 두 번째를 위해
아래 프로그램은 \GO/에만 있는 별난 기능을 아낌없이 쓴다. 고루틴과 채널로 일을 나누어 동시에
하고, 맵과 메서드는 물론 \.{unsafe} 패키지도 마다하지 않는다. 그러니 이 프로그램을 다른
언어로 옮기기는 쉽지 않을 것이다. 그래도 알고리즘이 흐려지지는 않는다. 이 문서를
\.{GWEB}으로 썼기 때문이다. 빠르게 하려고 덧댄 장치는 \.{GWEB}의 이름 있는 절에 따로 담아
그 자리에서 설명할 수 있으므로, 알고리즘의 줄기는 그대로 드러난다. 무엇을 덧대든 출력은
한 바이트도 달라지지 않는다.
@z

@x [1.1] l.150
\saveimageresource height 1.5in {metalion.pdf}\useimageresource\lastsavedimageresourceindex
@y
\saveimageresource height 1.5in {metalion.pdf}\useimageresource\lastsavedimageresourceindex
@ \seclabel{go-native}이 판은 실험이다. 원본 \.{mf.web}은 이식성을 무엇보다 앞세워,
어느 언어로든 쉽게 옮길 수 있도록 웬만한 고급 언어에 다 있는 기능만 썼다. 이 번역도 처음에는 그
뜻을 따랐고, 그렇게 옮긴 판이 \.{mf.gw}다. 나는 그
반대를 해 보았다(2026년 11월 5일). 짝이 되는 \TeX\ 번역에서 먼저 해 본 일을 \MF에도 한 것이다. 고루틴과
채널, 맵, 메서드, \.{unsafe} 패키지까지, \GO/가 주는 것은 무엇이든 써서 이 프로그램을 될 수 있는
대로 빠르게 만들었다. 다만 \MF의 알고리즘들은 건드리지 않았다. 그리고 결과가 한 바이트도
달라져서는 안 된다. \.{GF} 파일과 \.{TFM} 파일과 기록 파일과 터미널 출력이 원본을 충실히 옮긴
판이 내놓던 것과 똑같아야 하고, \.{TRAP} 시험의 결과도 그래야 한다. 기반 파일만은 예외다. 기반
파일의 형식은 원래 구현마다 다르니 얼마든지 바꿔도 된다. 앞으로 이 프로그램을 고칠 때도 이
조건은 그대로다. 결과가 좋아서 한동안은 \.{main} 브랜치에 병합해 두었지만, 원본을 충실히 옮긴 판이
\.{main} 브랜치로 남는 편이 이 번역의 뜻에 맞아서 \.{go-native} 브랜치로 다시 떼어 냈다(2026년 11월 14일).
그런데 브랜치를 둘 두니 두 판에 함께 해야 할 손질, 이를테면 용어를 고치는 일을 늘 두 번 해야 했다.
그래서 이 판을 변경 파일 \.{go-native.ch}로 바꾸어 \.{main} 브랜치에 다시 합쳤다(2026년 12월 30일).
\.{mf.gw}만 읽으면 원본을 충실히 옮긴 판이 나오고, \.{go-native.ch}와 함께 읽으면 이 판이 나온다.
\.{WEB}의 변경 파일은 본래 이런 손질을 하라고 있는 것이다.

결과가 정말 같은지는 \.{tests/regress.sh}로 확인한다. 이 스크립트는 같은 \.{mf.gw}에서 변경 파일
없이 뽑은 프로그램, 곧 원본을 충실히 옮긴 판을 기준으로 삼아, 두 프로그램의 출력을 바이트 단위로
견준다. 브랜치가 갈라져 있던 동안에는 바꾸기 직전의 커밋 \.{b4513ae}의 \.{mf.w}로 기준 프로그램을
만들었다. 견주는 작업에는 글꼴 열한 개를 두 해상도로 만드는 것과, 글꼴 열 개를 한 작업에서
세 번씩 잇달아 읽어 4007자를 만드는 것이 들어 있다. 뒤의 것이 이 프로그램의 벤치마크다. 고치기 전에는 1.26초가 걸렸다.

\MF의 본체에도 \TeX처럼 동시에 돌릴 틈이 거의 없다. 토큰 하나가 뒤따르는 모든 것의 뜻을 바꿀 수
있고(\KW{def}나 \KW{let}을 생각해 보라), 일차 방정식은 들어온 순서대로 풀어야 하며, 메모리를
어떤 순서로 쓰는지가 기록 파일의 통계와 변수의 이름 붙이기에 그대로 드러나기 때문이다. 그래서
고루틴은 본체의 가장자리에서 일한다. 고친 곳은 다음과 같다.
\smallskip
\item{$\bullet$} 배포판에서 파일을 찾는 색인을 고루틴들이 만든다(\secref{external-name}). 그
덕분에 plain 기반을 만드는 데 0.11초 걸리던 것이 0.01초로, \.{cmr10}을 600dpi로 만드는 데
0.15초 걸리던 것이 0.05초로 줄었다. 같은 기계에서 \TeX\ Live의 \.{mf-nowin}은 0.13초다.
벤치마크는 1.26초에서 1.14초가 되었다.
\item{$\bullet$} 워드 |memoryWord|의 변형들을 |unsafe|로 8바이트 하나에 겹쳐 놓고(\secref{memory-word}),
필드 함수들이 배열 |mem|의 인덱스를 |memMask|로 가려 컴파일러가 경계 검사를 빼게 한다(\secref{mem-array}).
워드가 36바이트에서 8바이트로 줄어 캐시에 잘 들어맞게 되었다. 벤치마크가 1.14초에서 1.05초로 줄었고,
plain 기반 파일은 299킬로바이트에서 66킬로바이트가 되었다.
\item{$\bullet$} 고정 소수점 곱셈과 나눗셈 |takeFraction|, |takeScaled|, |makeFraction|이 비트 하나씩 돌던
반복 대신 64비트 정수 산술을 쓴다(\secref{fast-fraction}). 커누스 자신이 기계에 맞게 바꾸라고 권한 곳이고,
가장 큰 효과를 본 곳이다. 프로파일을 떠 보니 실행 시간의 40\pct!가 넘게 이 세 루틴의 반복에 들고
있었다. 원본의 말대로 ``모든 경우에 똑같은 결과를 낸다는 보장''이 있어야 하므로, 반복이 정확히 무엇을
계산하는지 따져 밝히고, 원래의 반복과 3억 쌍의 무작위 입력과 경계값에서 결과와 오버플로 표시가 같은지도
따로 확인했다. 벤치마크가 1.05초에서 0.70초로 줄어, 같은 기계에서 \TeX\ Live의 \.{mf-nowin}(0.79초)보다
빨라졌다.
\item{$\bullet$} 입력 줄을 |ReadSlice|로 한 번에 받고(\secref{input-ln}), \.{GF} 버퍼를 바이트 배열로 바꾸어 그
구간을 한 번에 쓴다. 기록 파일과 터미널에 문자를 쓸 때 |any|를 거치지 않고(\secref{print-char}), 기록 파일의 쓰기
버퍼를 64킬로바이트로 늘렸다. 모두 바이트마다 함수를 부르던 것을 없앤 것이다. 벤치마크에서는 재는 오차(0.02초쯤)
안의 차이밖에 나지 않았지만, \.{cmr10}을 \KW{loggingall}로 모두 추적해 기록 파일이 9메가바이트가 되는 작업은 0.13초에서
0.11초로 줄었다.
\item{$\bullet$} \GO/ 컴파일러의 프로파일 기반 최적화(PGO)를 쓴다. 벤치마크를 돌리며 뜬 프로파일을
\.{default.pgo}로 두면 \.{go build}가 그것을 보고 코드를 다듬는다(\secref{main}의 앞 절). 산술을 바꾸기
전에는 아무 효과가 없었고, 바꾼 뒤에도 1\pct!쯤이다.

@ 해 보았지만 얻는 것이 없어 버린 것도 적어 둔다. \.{GF} 파일과 \.{TFM} 파일의 쓰기 버퍼를 64킬로바이트로
키우는 것은 차이가 없었다. 문자열 번호를 |any|에 담지 않고 찍는 지름길을 |slowPrint|에 두는 것도 추적 작업에서
재는 오차 안이었다. 해시 표 |hash|와 |eqtb|의 필드 함수도 |mem|처럼 인덱스를 가려 경계 검사를 빼 보았지만
달라지지 않았다. 벤치마크를 도는 동안 가비지 컬렉션은 한 번도 일어나지 않으므로 그쪽으로 얻을 것도 없다.
\TeX에서는 쪽을 내보내는 일을 고루틴에게 넘겨 덕을 보았지만, \MF에서 문자를 내보내는 |shipOut|은 벤치마크의
4\pct!밖에 안 되고, 그 일을 넘기려면 에지 구조를 통째로 베껴 주어야 하므로 해 보지 않았다. 이제 시간의
대부분은 해석기의 본체와, 커누스의 할당기 |getNode|와 삼각 함수 따위 알고리즘 안에 고루 퍼져 있다. 알고리즘은
건드리지 않기로 했으니 여기서 멈춘다. 특히 |getNode|는 메모리를 쓰는 순서가 기록 파일의 통계에 그대로 드러나므로
흉내 낼 수도 없다.

결과가 같다는 것은 \.{tests/regress.sh}만이 아니라 \GO/의 퍼징으로도 확인한다(\.{tests/fuzz}). 무작위로 만든
\MF\ 입력을 원본을 충실히 옮긴 판의 \MF와 이 판의 \MF에 함께 넣고, 남긴 파일과 터미널 출력이 바이트까지 같은지 본다.

@z

@x [1.3] l.204
아래의 \MF\ 프로그램은 \GO/의 좋은 기능을 다 쓰지는 않는다. 대부분의 고급 언어에 있는
기능만으로 쓰려고 애썼으므로, 코드 대부분을 다른 언어로 기계적으로 옮길 수 있다.
이를테면 메서드와 맵은 쓰지 않았고, 슬라이스와 인터페이스(|any|)는 운영체제와 주고받는
곳이나 찍기 프로시저의 인자 같은 몇몇 곳에서만 쓴다. 동시에 도는 고루틴도 사용자의
끼어들기 신호를 받는 한 곳에서만 쓴다. 자료 구조는 모두 크기가 정해진 배열 몇 개 안에
들어 있고, 포인터라고 부르는 것은 그 배열의 인덱스일 뿐이다. 실수(|float64|)는 한 번도
쓰지 않는다. \MF의 계산은 모두 고정 소수점 정수 산술로 하므로, 어느 컴퓨터에서 돌려도
비트 하나까지 같은 결과가 나온다. 앞 절에서 말한 이식성은 바로 여기서 나온다.
@y
아래의 \MF\ 프로그램은 \GO/의 기능을 가리지 않고 쓴다. 다만 처음부터 그렇게 짠 것은 아니다.
뼈대는 원본처럼 대부분의 고급 언어에 있는 기능으로 짰고, 거기에 \GO/의 기능을 하나씩
덧대었다(\secref{go-native}). 그래서 코드의 대부분은 여전히 그 뼈대의 모습이다. 메서드는
메모리 워드의 변형을 꺼내는 곳에만 있고, 맵은 파일을 찾는 곳에만 있다. 슬라이스와
인터페이스(|any|)는 운영체제와 주고받는 곳이나 찍기 프로시저의 인자 같은 몇몇 곳에서만 쓴다.
따로 도는 고루틴은 사용자의 끼어들기 신호를 받는 곳과 파일 색인을 만드는 곳에 있다. 자료
구조는 모두 크기가 정해진 배열 몇 개 안에 들어 있고, 포인터라고 부르는 것은 그 배열의
인덱스일 뿐이다. 실수(|float64|)는 한 번도 쓰지 않는다. \MF의 계산은 모두 고정 소수점 정수
산술로 하므로, 어느 컴퓨터에서 돌려도 비트 하나까지 같은 결과가 나온다. 64비트 정수를 쓰는
곳도 결과는 원래의 32비트 산술과 같다(\secref{fast-fraction}). 앞 절에서 말한 이식성은 바로
여기서 나온다.
@z

@x [1.4] l.251
	"bufio"
@y
	"bufio"
	"bytes"
@z

@x [1.4] l.259
	"strings"
@y
	"runtime"
	"runtime/pprof"
	"strings"
	"sync"
	"unsafe"
@z

@x [3.29] l.744
만들어 낸다. 워드 파일의 형 |wordFile|은 \secref{memory-word}에서 정의한다.
@y
만들어 낸다. 텍스트 파일을 출력용으로 열면 64킬로바이트짜리 쓰기 버퍼를 둔다. 기록 파일처럼
많이 쓰는 파일은 버퍼가 클수록 시스템 호출이 준다. 워드 파일의 형 |wordFile|은 \secref{memory-word}에서 정의한다.
@z

@x [3.29] l.761
	*f = alphaFile{f: file, w: bufio.NewWriter(file)}
@y
	*f = alphaFile{f: file, w: bufio.NewWriterSize(file, 1<<16)}
@z

@x [3.32] l.810
이름을 돌려주므로, 그런 파일이 현재 디렉터리에 있으면 그것이 열린다.

다만 \.{kpsewhich}는 부를 때마다 배포판의 파일 목록을 처음부터 읽으므로 한 번에
0.1초쯤 걸린다. 그런데 \.{cmr10.mf} 하나만 해도 \.{roman.mf}, \.{punct.mf},
\.{comlig.mf} 같은 파일을 열몇 개 읽는다. 그래서 파일마다 물으면, 계산은 0.05초면 끝날
글꼴 하나에 1.4초가 걸린다. 배보다 배꼽이 큰 셈이다. 그래서 \TeX을 옮길 때 글꼴 파일에
한 것처럼, \.{kpsewhich}에게서는 입력 디렉터리의 목록만 한 번 받아 둔다. 그리고 처음으로
입력 파일을 찾을 때 그 디렉터리들을 훑어, 파일 이름에서 경로로 가는 표 |mfFiles|를 만든다.
목록의 순서대로 훑으면서 먼저 나온 것을 남기므로, 목록 맨 앞의 현재 디렉터리에 있는 파일이
이긴다. 표에 없는 파일만 \.{kpsewhich}에게 따로 묻는다. 이렇게 하면 \.{cmr10}을 만드는 데
0.2초도 채 걸리지 않는다.
@y
이름을 돌려주므로, 그런 파일이 현재 디렉터리에 있으면 그것이 열린다.
@^system dependencies@>

@ 배포판에서 파일을 찾는 것은 원래 \.{kpsewhich} 명령이 하는 일이다. 그런데 \.{kpsewhich}는
부를 때마다 배포판의 파일 목록 데이터베이스(\.{ls-R}, 30만 줄)를 처음부터 읽으므로 한 번에
0.1초쯤 걸린다. \.{cmr10.mf} 하나만 해도 \.{roman.mf}, \.{punct.mf}, \.{comlig.mf} 같은 파일을
열몇 개 읽으니, 파일마다 물으면 계산은 0.05초면 끝날 글꼴 하나에 1.4초가 걸린다. 배보다 배꼽이
큰 셈이다. 그래서 처음에는 \.{kpsewhich}에게서 입력 디렉터리의 목록만 한 번 받고, 처음으로
입력 파일을 찾을 때 그 디렉터리들을 디스크에서 훑어 표를 만들었다. 그래도 목록을 받는 데
0.1초가 들어, 여전히 계산보다 파일 찾기가 오래 걸렸다.

그래서 나는 이 일을 \GO/답게 나누어 하기로 했다(2026년 11월 5일). \TeX을 옮길 때 쓴 방법과
같다. 주 프로그램은 시작하자마자 고루틴 하나를 띄워 파일 색인을 만들게 하고(\secref{texmf-index}),
자기는 그동안 기반 파일을 읽고 일을 시작한다. 배포판의 파일을 처음 찾을 때에야 색인이 다
됐는지 기다린다.

@ 색인이 답을 하나로 정하지 못할 때만 \.{kpsewhich}에게 직접 묻는다. 같은 이름이 검색 경로의
한 원소 안에 여럿 있을 때, 그리고 이름을 아예 찾지 못했을 때가 그렇다. \.{kpsewhich}는
여럿 가운데 하나를 고르는 나름의 순서가 있고, 찾지 못하면 대소문자를 가리지 않고 한 번 더
찾아 본다. 이런 판단은 흉내 내기보다 그에게 맡기는 편이 안전하다. 그러면 어떤 이름에 대해서든
\.{kpsewhich}와 똑같은 파일을 고르게 된다.
@z

@x [3.32] l.838
				@<입력 디렉터리들을 훑어 표 |mfFiles|를 아직 안 만들었으면 만들라@>
				if p, ok := mfFiles[nm]; ok {
					return p
				}
@y
				@<색인에서 |nm|을 찾아 하나로 정해지면 그 경로를 돌려주라@>
@z

@x [3.33] l.854
@ 입력 디렉터리의 목록은 \.{kpsewhich -show-path=mf}가 쌍점으로 나누어 알려 준다. 끝이
`\.{//}'인 디렉터리는 그 아래를 모두 뒤지라는 뜻이다. 앞에 붙은 `\.{!!}'는 디스크를 뒤지지
말고 파일 목록 데이터베이스만 믿으라는 뜻인데, 여기서는 어차피 디스크를 직접 훑으므로 그냥
떼어 낸다. 배포판이 없어서 목록이 비어 있더라도 표는 빈 채로 만들어 두므로, 다음에 다시
훑으려 들지 않는다.

@<입력 디렉터리들을 훑어...@>=
if mfFiles == nil {
	mfFiles = map[string]string{}
	out, _ := exec.Command("kpsewhich", "-show-path=mf").Output()
	for _, dir := range filepath.SplitList(strings.TrimSpace(string(out))) {
		dir = strings.TrimPrefix(dir, "!!")
		deep := strings.HasSuffix(dir, "//")
		root := strings.TrimRight(dir, "/")
		if root == "" {
			continue
		}
		filepath.WalkDir(root, func(p string, e fs.DirEntry, err error) error {
			switch {
			case err != nil:
			case e.IsDir():
				if p != root && !deep {
					return filepath.SkipDir
				}
			default:
				if _, dup := mfFiles[e.Name()]; !dup {
					mfFiles[e.Name()] = p
				}
			}
			return nil
		})
@y
@ \seclabel{texmf-index}배포판이 입력 파일을 찾는 길은 {\it 검색 경로\/}다. 검색 경로는
디렉터리 이름을 쌍점으로 이어 놓은 것이고, \.{kpsewhich -show-path=mf}라고 물으면 알려 준다.
경로의 원소 하나하나가 형 |texmfElt|의 값이 된다. 끝이 `\.{//}'인 원소는 그 아래를 모두
뒤지라는 뜻이고, 앞에 `\.{!!}'가 붙은 원소는 디스크를 뒤지지 말고 파일 목록 데이터베이스만
믿으라는 뜻이다. 데이터베이스는 디렉터리 트리의 루트에 놓인 \.{ls-R} 파일로, 그 트리 안의
디렉터리마다 거기 든 파일 이름을 적어 둔 것이다. 원소 가운데 어떤 데이터베이스의 트리 안에
드는 것은 그 데이터베이스를 보고, 그렇지 않은 것은 디스크를 직접 본다.

데이터베이스 하나는 형 |lsR|의 값이다. 파일 이름에서 그 이름을 담은 디렉터리들로 가는 표를
한 장이 아니라 여러 장 둔다. \.{ls-R}을 여러 조각으로 잘라 고루틴들이 동시에 읽고, 조각마다
표를 한 장씩 만들기 때문이다. 표들을 하나로 합치면 그만큼 시간이 더 드니 그대로 둔다. 찾을 때는
표들을 조각의 순서대로 보면 된다.

@<전역 타입@>=
type @!texmfElt struct { // 검색 경로의 원소 하나
	dir    string // 디렉터리
	deep   bool   // 그 아래 디렉터리까지 모두 뒤지는가?
	onlyDB bool   // 데이터베이스만 믿는가?
	db     *lsR   // 이 원소를 덮는 데이터베이스, 없으면 |nil|
	sub    string // 데이터베이스의 루트에서 본 |dir|, `\.{./fonts/source}' 꼴
	files  map[string][]string // 디스크를 훑어 얻은 표, 이름에서 경로들로
}
type @!lsR struct { // 파일 목록 데이터베이스 하나
	root  string                // \.{ls-R}이 있는 디렉터리
	parts []map[string][]string // 조각마다 이름에서 디렉터리들로 가는 표
}

@ 색인을 만드는 고루틴은 일을 마치면 채널 |texmfReady|를 닫는다. 닫힌 채널에서 받기는 언제나
곧바로 끝나므로, 파일을 찾는 쪽은 찾을 때마다 이 채널에서 받기만 하면 된다. 처음에는 색인이
다 될 때까지 기다리고, 그 뒤로는 기다리지 않는다. 고루틴이 |texmfPath|에 써 둔 것은 채널을
닫기 전의 일이므로, 받기를 마친 쪽에서는 안전하게 읽을 수 있다.

@<전역 변수@>=
var @!texmfPath []texmfElt // 입력 파일의 검색 경로
var @!texmfReady = make(chan struct{}) // 색인이 다 되면 닫힌다

@ 주 프로그램은 시작하자마자 이 고루틴을 띄운다(\secref{main}). 이 고루틴의 일은 둘이다.
검색 경로를 받는 일과, 데이터베이스를 읽는 일이다.

@<파일 색인을 만들 고루틴을 띄우라@>=
go func() {
	defer close(texmfReady)
	@<\.{kpsewhich}에게서 검색 경로를 받아 |texmfPath|를 채우라@>
	@<데이터베이스와 디스크를 동시에 읽어 색인을 채우라@>
}()

@ \.{kpsewhich}에게 검색 경로를 물을 때도 데이터베이스를 다 읽는 0.1초가 든다. 그런데 경로를
알려 주는 데에는 데이터베이스가 필요 없다. 그래서 데이터베이스 목록을 담은 변수
\.{TEXMFDBS}를 없는 곳으로 돌려 놓고 묻는다. 그러면 4밀리초 만에 똑같은 답을 한다.
\.{kpsewhich}가 없으면 경로가 비므로, 그때는 모든 파일을 \.{kpsewhich}에게 직접 묻게
된다(그리고 못 찾는다).

이 고루틴은 데이터베이스가 어디 있는지도 스스로 알아내야 한다. `\.{!!}'가 붙은 원소에서
위로 올라가며 \.{ls-R}이 있는 디렉터리를 찾으면, 그것이 그 원소를 덮는 데이터베이스다.
\TeX\ 배포판의 기본 설정에서는 \.{TEXMFDBS}가 바로 이런 트리들의 목록이다.

@<\.{kpsewhich}에게서 검색 경로를...@>=
cmd := exec.Command("kpsewhich", "-show-path=mf")
cmd.Env = append(os.Environ(), "TEXMFDBS="+os.DevNull)
out, _ := cmd.Output()
dbs := map[string]*lsR{} // 루트 디렉터리에서 데이터베이스로
for _, s := range filepath.SplitList(strings.TrimSpace(string(out))) {
	var e texmfElt
	s, e.onlyDB = strings.CutPrefix(s, "!!")
	e.deep = strings.HasSuffix(s, "//")
	if e.dir = strings.TrimRight(s, "/"); e.dir == "" {
		continue
	}
	if e.onlyDB @<|e.dir|에서 위로 올라가며 \.{ls-R}을 찾아 |dbs|에 올리라@>
	texmfPath = append(texmfPath, e)
}

@ @<|e.dir|에서 위로...@>=
{
	for d := e.dir; d != filepath.Dir(d); d = filepath.Dir(d) {
		if dbs[d] != nil {
			break
		}
		if _, err := os.Stat(filepath.Join(d, "ls-R")); err == nil {
			dbs[d] = &lsR{root: d}
			break
		}
@z

@x [3.34] l.888
@ @<전역 변수@>=
var @!mfFiles map[string]string // 입력 파일 이름에서 경로로 가는 표
@y
@ 이제 원소마다 그것을 덮는 데이터베이스가 있는지 본다. 루트가 원소의 디렉터리이거나 그
조상인 데이터베이스가 덮는다. 데이터베이스마다 그것이 덮는 원소들을 |want|에 모아 두면,
\.{ls-R}을 읽을 때 쓸모없는 디렉터리를 건너뛸 수 있다. 데이터베이스가 덮지 않는 원소 가운데
`\.{//}'로 끝나는 것은 디스크를 훑어서 표를 만든다. 데이터베이스마다, 그리고 훑을 원소마다
고루틴을 하나씩 띄우고, 모두 끝나기를 |wg.Wait|로 기다린다.

@<데이터베이스와 디스크를...@>=
var wg sync.WaitGroup
want := map[*lsR][]texmfElt{}
for i := range texmfPath {
	e := &texmfPath[i]
	for root, db := range dbs {
		if (e.dir == root || strings.HasPrefix(e.dir, root+"/")) &&
			(e.db == nil || len(root) > len(e.db.root)) {
			e.db, e.sub = db, "."+e.dir[len(root):]
		}
	}
	if e.db != nil {
		want[e.db] = append(want[e.db], *e)
	} else if e.deep && !e.onlyDB {
		e.files = map[string][]string{}
		wg.Go(func() { @<디스크에서 |e.dir| 아래를 모두 훑어 |e.files|를 채우라@> })
	}
}
for db, es := range want {
	wg.Go(func() { @<\.{ls-R}을 조각내 고루틴마다 한 조각씩 읽게 하라@> })
}
wg.Wait()

@ @<디스크에서 |e.dir| 아래를...@>=
filepath.WalkDir(e.dir, func(p string, d fs.DirEntry, err error) error {
	if err == nil && !d.IsDir() {
		e.files[d.Name()] = append(e.files[d.Name()], p)
	}
	return nil
})

@ \.{ls-R}은 디렉터리마다 `\.{./fonts/source/public/cm:}'처럼 쌍점으로 끝나는 헤더 줄을 두고,
그 아래에 파일 이름을 한 줄에 하나씩 적는다. 디렉터리와 디렉터리 사이에는 빈 줄이 있다.
그래서 파일을 CPU 수만큼의 비슷한 크기로 자르되, 자르는 곳을 빈 줄 바로 다음의 헤더 줄 앞으로
맞추면 조각마다 따로 읽을 수 있다. 조각의 표는 고루틴을 띄우기 전에 |db.parts|에 차례로 달아
두므로, 고루틴들이 어떤 순서로 끝나든 표의 순서는 파일 안의 순서와 같다.

@<\.{ls-R}을 조각내...@>=
data, err := os.ReadFile(filepath.Join(db.root, "ls-R"))
if err != nil {
	return
}
for k := runtime.NumCPU(); k > 0 && len(data) > 0; k-- {
	cut := len(data)
	if k > 1 {
		if j := bytes.Index(data[cut/k:], []byte("\n\n.")); j >= 0 {
			cut = cut/k + j + 2
		}
	}
	chunk, part := data[:cut], map[string][]string{}
	data = data[cut:]
	db.parts = append(db.parts, part)
	wg.Go(func() { @<조각 |chunk|를 읽어 표 |part|를 채우라@> })
}

@ 조각을 한 줄씩 읽는다. 헤더 줄을 만나면 그 디렉터리가 |es|의 어느 원소에 드는지 보고,
들지 않으면 그 아래의 파일 이름들은 건너뛴다. \.{kpsewhich}처럼 이름이 점으로 시작하는 숨은
디렉터리도 건너뛴다. 절대 경로로 적힌 헤더 줄은 드물지만, 그런 디렉터리도 건너뛰어 두면 거기
든 파일은 \.{kpsewhich}에게 물어서 찾게 된다.

@<조각 |chunk|를...@>=
dir, keep := "", false
for line := range bytes.Lines(chunk) {
	line = bytes.TrimSuffix(line, []byte("\n"))
	switch {
	case len(line) == 0 || line[0] == '%':
	case line[len(line)-1] == ':' && (line[0] == '.' || line[0] == '/'):
		dir, keep = string(line[:len(line)-1]), false
		for _, e := range es {
			if dir == e.sub || e.deep && strings.HasPrefix(dir, e.sub+"/") {
				keep = !strings.Contains(dir, "/.")
				break
			}
		}
	case keep:
		part[string(line)] = append(part[string(line)], dir)
	}
}

@ 찾는 쪽은 색인이 다 되기를 기다렸다가, 검색 경로의 원소를 차례로 본다. 데이터베이스가 덮는
원소는 데이터베이스의 표들에서, 디스크를 훑어 둔 원소는 그 표에서 찾고, 나머지 원소(현재
디렉터리 `\.{.}' 같은 것)는 그 디렉터리에 파일이 있는지 직접 본다. `\.{!!}'가 붙었는데
데이터베이스를 찾지 못한 원소는 건너뛴다. 처음으로 무언가 나온 원소에서 답이 하나뿐이면 그것이
답이다. 여럿이면 고르는 일을 \.{kpsewhich}에게 맡긴다. 데이터베이스가 덮는데 `\.{!!}'가 없는
원소에서 못 찾았을 때도 그렇다. \.{kpsewhich}라면 이어서 디스크를 뒤질 테니까.

@<색인에서 |nm|을...@>=
<-texmfReady
for _, e := range texmfPath {
	var found []string
	switch {
	case e.db != nil:
		for _, part := range e.db.parts {
			for _, d := range part[nm] {
				if d == e.sub || e.deep && strings.HasPrefix(d, e.sub+"/") {
					found = append(found, e.db.root+d[1:]+"/"+nm)
				}
			}
		}
	case e.onlyDB: // 데이터베이스를 못 찾았으니 이 원소에는 아무것도 없다
	case e.deep:
		found = e.files[nm]
	default:
		if _, err := os.Stat(filepath.Join(e.dir, nm)); err == nil {
			found = []string{filepath.Join(e.dir, nm)}
		}
	}
	if len(found) == 1 {
		return found[0]
	}
	if len(found) > 1 || e.db != nil && !e.onlyDB {
		break
	}
}
@z

@x [3.39] l.985
@ 함수 |inputLn|은 주어진 파일의 다음 줄을 버퍼 배열의 빈자리에 가져다 놓고 |true|를
@y
@ \seclabel{input-ln}함수 |inputLn|은 주어진 파일의 다음 줄을 버퍼 배열의 빈자리에 가져다 놓고 |true|를
@z

@x [3.39] l.1017
	c, err := f.r.ReadByte()
	if err != nil {
@y
	line, err := f.r.ReadSlice('\n')
	if len(line) == 0 {
@z

@x [3.39] l.1022
	for err == nil && c != '\n' @<문자 |c|를 |buffer|에 넣고 다음 문자를 읽으라@>
@y
	for {
		for _, c := range bytes.TrimSuffix(line, []byte{'\n'}) @<문자 |c|를 |buffer|에 넣으라@>
		if err != bufio.ErrBufferFull {
			break
		}
		line, err = f.r.ReadSlice('\n')
	}
@z

@x [3.40] l.1029
그것을 써서 부담을 줄이는 것이 현명하다. 여기서는 해야 할 일을 알기 쉽게 보이려고 한 번에
한 바이트씩 읽지만, 시스템에 따라서는 대개 더 세밀하게 다듬을 수 있다. 다만 \GO/의
|bufio.Reader|가 이미 읽기를 모아서 하므로, |ReadByte|를 한 번 부르는 데 드는 비용은 그리
크지 않다.
@y
그것을 써서 부담을 줄이는 것이 현명하다. \GO/에는 바로 그런 루틴이 있다. |bufio.Reader|의
|ReadSlice|는 줄 끝 문자까지를 읽기 버퍼 안의 조각으로 복사 없이 내준다. 그래서 바이트마다
|ReadByte|를 부르던 예전과 달리, 줄마다 한 번만 부르고 그 조각을 훑는다(2026년 11월 5일). 줄이
읽기 버퍼보다 길면 앞부분만 |bufio.ErrBufferFull|과 함께 오므로, 나머지를 이어서 받는다. 줄 끝 문자를
읽기 전에 버퍼가 넘치면 넘친 곳보다 멀리까지 읽어 버리지만, 그때는 \MF가 곧바로 멈추므로 상관없다.
@z

@x [3.40] l.1038
@<문자 |c|를 |buffer|에...@>=
@y
@<문자 |c|를 |buffer|에 넣으라@>=
@z

@x [3.40] l.1045
	c, err = f.r.ReadByte()
@y
@z

@x [5.71] l.1645
func wtermCr()          { writeLn(&termOut) }
func wlog(xs ...any)    { write(&logFile, xs...) }
func wlogLn(xs ...any)  { writeLn(&logFile, xs...) }
func wlogCr()           { writeLn(&logFile) }
@y
func wtermCr()          { termOut.w.WriteByte('\n') }
func wlog(xs ...any)    { write(&logFile, xs...) }
func wlogLn(xs ...any)  { writeLn(&logFile, xs...) }
func wlogCr()           { logFile.w.WriteByte('\n') }
@z

@x [5.73] l.1679
수는 없기 때문이다.

@y
수는 없기 때문이다.

문자 하나를 쓸 때는 |wterm|이나 |wlog| 대신 |bufio.Writer|의 |WriteByte|를 바로 부른다. 그 함수들은
인자를 |any|로 받으므로 문자마다 가변 인자 슬라이스를 만들고 형을 가려야 한다(2026년 11월 5일).
@^inner loop@>

@z

@x [5.73] l.1687
		wlog(xchr[s])
@y
		logFile.w.WriteByte(xchr[s])
@z

@x [5.73] l.1693
		wterm(xchr[s])
@y
		termOut.w.WriteByte(xchr[s])
@z

@x [5.74] l.1716
wterm(xchr[s])
wlog(xchr[s])
@y
termOut.w.WriteByte(xchr[s])
logFile.w.WriteByte(xchr[s])
@z

@x [7.129] l.2812
\GO/에는 64비트 정수 |int64|가 있으므로 마법사가 아니라도 그렇게 바꿀 수 있다. 그래도 여기서는
커누스의 반복을 그대로 둔다. 이것이 \MF\ 산술의 정의이고, 반복의 불변 관계를 따라가 보는 것도
이 프로그램을 읽는 즐거움 가운데 하나이기 때문이다.
@y
\GO/에는 64비트 정수 |int64|가 있으므로 마법사가 아니라도 그렇게 바꿀 수 있다. 이 번역도 처음에는
커누스의 반복을 그대로 두었다. 이것이 \MF\ 산술의 정의이고, 반복의 불변 관계를 따라가 보는 것도
이 프로그램을 읽는 즐거움 가운데 하나이기 때문이다. 그러나 지금은 바꾸었다(\secref{go-native}).
반복이 정확히 무엇을 계산하는지 밝히고 나서, 그 값을 64비트 나눗셈 한 번으로 구한다(\secref{fast-fraction}).
반복은 지우지 않고 남겨 둔다. 이 함수들이 무엇을 계산하는지 정의하는 것은 여전히 반복이고, 부호를
떼어 낼 수 없는 단 하나의 값 $-2^{31}$을 만나면 반복이 그대로 일한다.
@z

@x [7.132] l.2892
@<$f=\lfloor 2^{28}(1+p/q)+{1\over2}\rfloor$를...@>=
f = 1
for {
	beCareful = p - q
	p = beCareful + p
	if p >= 0 {
		f = f + f + 1
	} else {
		f += f
		p = p + q
	}
	if f >= fractionOne {
		break
	}
}
beCareful = p - q
if beCareful+p >= 0 {
	f++
}
@y
@<커누스의 반복으로 $f=\lfloor 2^{28}(1+p/q)+{1\over2}\rfloor$를 계산하라@>=
{
	f = 1
	for {
		beCareful = p - q
		p = beCareful + p
		if p >= 0 {
			f = f + f + 1
		} else {
			f += f
			p = p + q
		}
		if f >= fractionOne {
			break
		}
	}
	beCareful = p - q
	if beCareful+p >= 0 {
		f++
	}
}

@ \seclabel{fast-fraction}이제 반복이 내는 값을 따져 보자. |p|가 음이 아니면 반복 안의 계산은 모두
오버플로 없이 정확하다. |p<q|이므로 |(p-q)+p|는 $-q$와 $q$ 사이에 있고, 그것이 음수일 때 되돌린 |p|도
$2p<q$이기 때문이다. 루프가 끝나면 불변 관계 (ii)에서 $k=28$이므로 $fq+p=2^{28}(q+p_0)$이고
$0\le p<q$다. 곧 |f|는 $2^{28}(q+p_0)$을 |q|로 나눈 몫이고 |p|는 그 나머지다. 마지막 검사
`$2p\ge q$'는 나머지가 제수의 절반 이상이면 올림한다. 따라서
$$f=\biggl\lfloor{2^{28}(q+p_0)\over q}+{1\over2}\biggr\rfloor
=\biggl\lfloor{2^{29}(q+p_0)+q\over 2q}\biggr\rfloor$$
이고, 오른쪽은 64비트 정수 나눗셈 한 번으로 구할 수 있다. 분자는 $2^{61}$보다 작으므로 넘치지
않고, 몫은 $2^{29}$ 이하이므로 |int32|에 들어간다. 나는 이 바꿈으로 벤치마크가
얼마나 빨라졌는지 \secref{go-native}에 적어 두었다(2026년 11월 5일).

반복을 그대로 쓰는 것은 앞에서 부호를 떼지 못했을 때뿐이다. |p|나 |q|가 $-2^{31}$이면 |-p|가
다시 $-2^{31}$이 되어 음수로 남는다. 그런 경우의 반복은 위의 식과 다른 값을 낼 수 있지만, 바뀐
\MF가 원래의 \MF와 비트 하나 다르지 않으려면 그 값도 똑같아야 한다.
@^inner loop@>

@<$f=\lfloor 2^{28}(1+p/q)+{1\over2}\rfloor$를...@>=
if p >= 0 && q > 0 {
	f = int32(((int64(q)+int64(p))<<29 + int64(q)) / (int64(q) << 1))
} else @<커누스의 반복으로 $f=\lfloor 2^{28}(1+p/q)+{1\over2}\rfloor$를 계산하라@>
@z

@x [7.135] l.2983
@<$p=\lfloor qf/2^{28}+{1\over2}\rfloor-q$를...@>=
p = fractionHalf // 이것은 $2^{27}$이다; 이제 $k=28$로 불변 관계가 성립한다
if q < fractionFour {
	for {
		if odd(f) {
			p = half(p + q)
		} else {
			p = half(p)
		}
		f = half(f)
		if f == 1 {
			break
		}
	}
} else {
	for {
		if odd(f) {
			p = p + half(q-p)
		} else {
			p = half(p)
		}
		f = half(f)
		if f == 1 {
			break
@y
@<커누스의 반복으로 $p=\lfloor qf/2^{28}+{1\over2}\rfloor-q$를 계산하라@>=
{
	p = fractionHalf // 이것은 $2^{27}$이다; 이제 $k=28$로 불변 관계가 성립한다
	if q < fractionFour {
		for {
			if odd(f) {
				p = half(p + q)
			} else {
				p = half(p)
			}
			f = half(f)
			if f == 1 {
				break
			}
		}
	} else {
		for {
			if odd(f) {
				p = p + half(q-p)
			} else {
				p = half(p)
			}
			f = half(f)
			if f == 1 {
				break
			}
@z

@x [7.135] l.3009
}
@y
}

@ 이 반복도 |q|와 |f|가 음이 아니면 정확하다. |q|가 $2^{30}$보다 작으면 |p+q|가 넘치지 않고, 크면
|p<=q|가 늘 성립하므로 |p+half(q-p)|가 곧 $\lfloor(p+q)/2\rfloor$다. 음이 아닌 수의 |half|는 바닥
함수이고 $\lfloor\lfloor x\rfloor/2\rfloor=\lfloor x/2\rfloor$이므로, 루프가 끝나면 불변 관계
(i)에서 $k=0$이 되어 |q+p|가 정확히 $\lfloor qf_0/2^{28}+{1\over2}\rfloor$다. 여기서 $f_0$은
보초 비트까지 붙은 |f|다. 그러니 반복 대신
$$p=\biggl\lfloor{qf+2^{27}\over2^{28}}\biggr\rfloor-q$$
를 64비트 곱셈 한 번과 자리 옮김 한 번으로 구하면 된다(\secref{fast-fraction}). 곱 $qf$는
$2^{31}\cdot2^{29}=2^{60}$보다 작아 넘치지 않는다. 자리를 옮긴 값은 $2q$에 가까워 |int32|를
넘을 수 있으므로, |q|를 빼고 나서 |int32|로 바꾼다. 앞 절과 마찬가지로 $-2^{31}$에서 부호를 떼지
못하면 반복이 그대로 일한다. |f|가 그렇게 남으면 반복은 끝나지 않는데, 원래의 \MF도 그렇다.
@^inner loop@>

@<$p=\lfloor qf/2^{28}+{1\over2}\rfloor-q$를...@>=
if q >= 0 && f >= 0 {
	p = int32((int64(q)*int64(f)+fractionHalf)>>28 - int64(q))
} else @<커누스의 반복으로 $p=\lfloor qf/2^{28}+{1\over2}\rfloor-q$를 계산하라@>
@z

@x [7.137] l.3052
$2^{15}$과 $2^{16}$으로 바뀐다.

@<$p=\lfloor qf/2^{16}+{1\over2}\rfloor-q$를...@>=
p = halfUnit // 이것은 $2^{15}$이다; 이제 $k=16$으로 불변 관계가 성립한다
@^inner loop@>
if q < fractionFour {
	for {
		if odd(f) {
			p = half(p + q)
		} else {
			p = half(p)
		}
		f = half(f)
		if f == 1 {
			break
		}
	}
} else {
	for {
		if odd(f) {
			p = p + half(q-p)
		} else {
			p = half(p)
		}
		f = half(f)
		if f == 1 {
			break
@y
$2^{15}$과 $2^{16}$으로 바뀐다. 그러니 이것도 64비트 곱셈 한 번으로 바꿀 수 있다(\secref{fast-fraction}).
이 절의 코드가 그 곱셈이고, 반복은 다음 절로 옮겨 둔다.

@<$p=\lfloor qf/2^{16}+{1\over2}\rfloor-q$를...@>=
if q >= 0 && f >= 0 {
	p = int32((int64(q)*int64(f)+halfUnit)>>16 - int64(q))
} else @<커누스의 반복으로 $p=\lfloor qf/2^{16}+{1\over2}\rfloor-q$를 계산하라@>

@ @<커누스의 반복으로 $p=\lfloor qf/2^{16}+{1\over2}\rfloor-q$를 계산하라@>=
{
	p = halfUnit // 이것은 $2^{15}$이다; 이제 $k=16$으로 불변 관계가 성립한다
	@^inner loop@>
	if q < fractionFour {
		for {
			if odd(f) {
				p = half(p + q)
			} else {
				p = half(p)
			}
			f = half(f)
			if f == 1 {
				break
			}
		}
	} else {
		for {
			if odd(f) {
				p = p + half(q-p)
			} else {
				p = half(p)
			}
			f = half(f)
			if f == 1 {
				break
			}
@z

@x [9.179] l.4175
|x.hh.lh|, |x.hh|&.|rh|&(하프워드 필드 둘)\cr
|x.hh.b0|, |x.hh.b1|, |x.hh|&.|rh|&(쿼터워드 필드 둘, 하프워드 필드 하나)\cr
|x.qqqq.b0|, |x.qqqq.b1|, |x.qqqq|&.|b2|, |x.qqqq.b3|\hskip-100pt
  &\qquad\qquad\qquad(쿼터워드 필드 넷)\cr}}$$
이렇게 쓰면 손이 좀 많이 가고 읽기에도 그리 좋지 않다. 그래서 필드를 읽고 쓰는 짧은 함수들을
따로 두어 표기를 짧고 알기 쉽게 만들 것이다. 이를테면 |mem[p].hh.rh| 대신 |link(p)|라고 쓴다.
@y
|x.hh().lh|, |x.hh()|&.|rh|&(하프워드 필드 둘)\cr
|x.hh().b0()|, |x.hh().b1()|, |x.hh()|&.|rh|&(쿼터워드 필드 둘, 하프워드 필드 하나)\cr
|x.qqqq().b0()|, |x.qqqq().b1()|, |x.qqqq()|&.|b2()|, |x.qqqq().b3()|\hskip-100pt
  &\qquad\qquad\qquad(쿼터워드 필드 넷)\cr}}$$
괄호가 붙은 것은 필드가 아니라 메서드다. 그 까닭은 \secref{memory-word}에서 설명한다.
이렇게 쓰면 손이 좀 많이 가고 읽기에도 그리 좋지 않다. 그래서 필드를 읽고 쓰는 짧은 함수들을
따로 두어 표기를 짧고 알기 쉽게 만들 것이다. 이를테면 |mem[p].hh().rh| 대신 |link(p)|라고 쓴다.
@z

@x [9.179] l.4190
끔찍하게 낭비된다. 그런데 \GO/에는 여러 변형을 한 공간에 겹쳐 놓는 가변 레코드가 없으므로,
여기서는 |memoryWord|를 모든 변형을 따로 담는 구조체로 정의한다(\secref{memory-word}). 그래서 워드
하나가 차지하는 메모리는 몇 배로 늘어나지만, 요즘 컴퓨터에서는 견딜 만하다.
@y
끔찍하게 낭비된다. \GO/에는 여러 변형을 한 공간에 겹쳐 놓는 가변 레코드가 없지만, |unsafe| 패키지를
쓰면 흉내 낼 수 있다(\secref{memory-word}). 다만 하프워드를 32비트로 넓혔으므로(\secref{max-halfword})
워드 하나는 정수 둘 크기인 8바이트가 된다.
@z

@x [9.183] l.4269
정수 자료와 |scaled| 자료는 같은 필드 |sc|에 들어간다. \GO/에는 가변 레코드(C의 공용체)가
없으므로 |memoryWord|는 모든 변형을 따로 담는 구조체이고, 하프워드 필드 |lh|와 쿼터워드
필드 |b0|, |b1|도 따로 있다. 그래도 \MF는 한 워드에 어떤 변형으로 쓴 값을 다른 변형으로 읽는
일이 없으므로, 필드가 겹치든 겹치지 않든 동작은 같다. 쿼터워드와 하프워드는 |asciiCode|처럼
|int32|의 별칭이다(\secref{ascii-code}).
@y
정수 자료와 |scaled| 자료는 같은 필드 |sc|에 들어간다. \GO/에는 가변 레코드(C의 공용체)가 없다.
그래서 이 번역은 처음에 |memoryWord|를 변형마다 자리를 따로 둔 구조체로 정의했다. 정수 하나와
하프워드 둘, 쿼터워드 여섯이 저마다 자리를 차지하니 워드 하나가 36바이트나 되었다. 원본이 걱정한
바로 그 낭비다. 지금은 |unsafe| 패키지로 공용체를 흉내 내어 모든 변형을 8바이트 하나에 겹쳐
놓는다(2026년 11월 5일). 그래서 큰 배열 |mem|이 36메가바이트에서 8메가바이트로 줄었다.

앞의 4바이트는 하프워드 |rh|의 자리다. 뒤의 4바이트는 하프워드 |lh|와 정수 |sc|가 함께 쓰고,
쿼터워드 |b0|, |b1|, |b2|, |b3|은 그 4바이트를 한 바이트씩 나누어 쓴다. 그러니 |sc|나 쿼터워드에
무엇을 쓰든 |rh|, 곧 |link| 필드는 다치지 않는다. \MF는 필드의 자리를 아무것도 가정하지
않으므로 꼭 이렇게 놓아야 하는 것은 아니다. 쿼터워드가 한 바이트이므로 |maxQuarterword|는 255를
넘을 수 없는데, \MF는 처음부터 그 값을 쓴다(\secref{max-halfword}).

구조체의 진짜 필드는 |sc| 하나뿐이고, 나머지 변형은 메서드로 꺼낸다(다음 절). |x.hh()|와
|x.qqqq()|는 워드 |x|를 저마다 |twoHalves|와 |fourQuarters|로 본 포인터를 돌려준다. 그래서
|mem[p].hh().rh=q|처럼 그 자리에 바로 쓸 수 있다. 쿼터워드는 |q.b0()|처럼 읽고 |q.setB0(v)|처럼
쓴다. 바이트에 담긴 값을 |quarterword|, 곧 |int32|로 넓혀 돌려주므로, 부르는 쪽에서는 쿼터워드가
바이트라는 것을 몰라도 된다. 쿼터워드와 하프워드는 |asciiCode|처럼 |int32|의
별칭이다(\secref{ascii-code}).
@z

@x [9.183] l.4284
	@!lh halfword // 이 필드와 다음 두 필드는 겹쳐 놓아도 된다
	@!b0 quarterword
	@!b1 quarterword
}
type @!fourQuarters struct {
	b0 quarterword
	b1 quarterword
	@!b2 quarterword
	@!b3 quarterword
}
type @!memoryWord struct {
	@!sc int32 // 정수나 |scaled| 값
	@!hh twoHalves
	@!qqqq fourQuarters
@y
	@!lh halfword // 쿼터워드 |b0|와 |b1|은 이 자리의 첫 두 바이트다
}
type @!fourQuarters [4]uint8 // 쿼터워드 |b0|, |b1|, |b2|, |b3|
type @!memoryWord struct {
	_ halfword // |hh().rh|의 자리
	@!sc int32 // 정수나 |scaled| 값, |hh().lh|와 같은 자리
@z

@x [9.183] l.4304
	atEOF bool       // 파일의 끝에 이르렀는가?
}
@y
	atEOF bool       // 파일의 끝에 이르렀는가?
}

@ 워드의 변형을 꺼내는 메서드들이다. 어떤 포인터를 다른 형의 포인터로 바꾸려면 |unsafe.Pointer|를
거쳐야 한다. 메서드들이 아주 짧아서 컴파일러가 모두 인라인하므로, 결국 메모리를 한 번 읽거나
쓰는 명령 하나가 된다. 하프워드 짝의 쿼터워드 |b0|와 |b1|은 |lh|의 자리를 |fourQuarters|로 보고
그 앞의 두 바이트를 쓴다. 그러니 워드 |x|에서 |x.hh().b0()|와 |x.qqqq().b0()|는 같은 바이트다.

@<정의@>=
func (w *memoryWord) @!hh() *twoHalves { return (*twoHalves)(unsafe.Pointer(w)) }
func (w *memoryWord) @!qqqq() *fourQuarters { return (*fourQuarters)(unsafe.Pointer(&w.sc)) }

func (h *twoHalves) quarters() *fourQuarters { return (*fourQuarters)(unsafe.Pointer(&h.lh)) }
func (h *twoHalves) @!b0() quarterword { return h.quarters().b0() }
func (h *twoHalves) @!b1() quarterword { return h.quarters().b1() }
func (h *twoHalves) setB0(v quarterword) { h.quarters().setB0(v) }
func (h *twoHalves) setB1(v quarterword) { h.quarters().setB1(v) }

func (q fourQuarters) b0() quarterword { return quarterword(q[0]) }
func (q fourQuarters) b1() quarterword { return quarterword(q[1]) }
func (q fourQuarters) @!b2() quarterword { return quarterword(q[2]) }
func (q fourQuarters) @!b3() quarterword { return quarterword(q[3]) }
func (q *fourQuarters) setB0(v quarterword) { q[0] = uint8(v) }
func (q *fourQuarters) setB1(v quarterword) { q[1] = uint8(v) }
func (q *fourQuarters) setB2(v quarterword) { q[2] = uint8(v) }
func (q *fourQuarters) setB3(v quarterword) { q[3] = uint8(v) }
@z

@x [9.184] l.4322
	printInt(w.hh.lh)
	printChar('=')
	printInt(w.hh.b0)
	printChar(':')
	printInt(w.hh.b1)
	printChar(';')
	printInt(w.hh.rh)
	printChar(' ')
	printInt(w.qqqq.b0)
	printChar(':')
	printInt(w.qqqq.b1)
	printChar(':')
	printInt(w.qqqq.b2)
	printChar(':')
	printInt(w.qqqq.b3)
@y
	printInt(w.hh().lh)
	printChar('=')
	printInt(w.hh().b0())
	printChar(':')
	printInt(w.hh().b1())
	printChar(';')
	printInt(w.hh().rh)
	printChar(' ')
	printInt(w.qqqq().b0())
	printChar(':')
	printInt(w.qqqq().b1())
	printChar(':')
	printInt(w.qqqq().b2())
	printChar(':')
	printInt(w.qqqq().b3())
@z

@x [10.186] l.4397
배열 |mem|에서 실제로 쓰는 인덱스는 |memMin .. memMax|다. \GO/의 배열은 인덱스가 0부터
시작하는데, 여기서는 |memMin=0|이므로 인덱스를 그대로 쓸 수 있다.

@<전역 변수@>=
var @!mem [memMax + 1]memoryWord // 큰 동적 저장 영역
@y
@ \seclabel{mem-array}배열 |mem|에서 실제로 쓰는 인덱스는 |memMin .. memMax|다. \GO/의 배열은 인덱스가
0부터 시작하는데, 여기서는 |memMin=0|이므로 인덱스를 그대로 쓸 수 있다.

그런데 배열의 크기는 |memMax+1|이 아니라 |memMask+1|, 곧 $2^{20}$이다. \GO/는 배열을 읽을
때마다 인덱스가 범위 안에 있는지 검사하는데, |link|나 |value| 같은 필드 함수는 \MF의 안쪽 루프에서
쉴 새 없이 불리므로 이 검사도 무시하지 못할 만큼 쌓인다. 크기가 2의 거듭제곱인 배열의 인덱스를
`|p&memMask|'처럼 그 크기에서 1을 뺀 값으로 가리면, 컴파일러는 인덱스가 범위를 벗어날 수 없음을
알고 검사를 빼 버린다. 쓰는 인덱스는 |memMax|를 넘지 않으니, 이렇게 가려도 인덱스는 조금도 바뀌지
않는다. \TeX에서는 하프워드의 가장 큰 값으로 가렸지만, \MF의 하프워드는 $2^{28}-1$까지
가므로(\secref{max-halfword}) 그렇게 하면 배열이 2기가바이트가 된다. 그래서 |memMax|를 덮는 가장
작은 2의 거듭제곱을 따로 정해 둔다. 누가 |memMax|를 키우다가 |memMask|를 넘기면 둘째 상수의 값이
음수가 되어 컴파일러가 알려 준다. 늘어난 배열의 뒷부분은 손대지 않으므로 운영체제가 실제
메모리를 내주지도 않는다.
@^inner loop@>

@<전역 변수@>=
const @!memMask = 1<<20 - 1 // |mem|의 인덱스를 가리는 값, $2^{20}-1$
const _ uint = memMask - memMax // |memMax>memMask|이면 컴파일되지 않는다

var @!mem [memMask + 1]memoryWord // 큰 동적 저장 영역
@z

@x [10.188] l.4420
함수 |link(p)|와 |info(p)|는 |mem[p].hh.rh|와 |mem[p].hh.lh|를 읽는다. 이 필드들을 바꿀 때는
@y
함수 |link(p)|와 |info(p)|는 |mem[p].hh().rh|와 |mem[p].hh().lh|를 읽는다. 이 필드들을 바꿀 때는
@z

@x [10.188] l.4425
func link(p pointer) halfword       { return mem[p].hh.rh } // 메모리 워드의 |link| 필드
func setLink(p pointer, v halfword) { mem[p].hh.rh = v }
func info(p pointer) halfword       { return mem[p].hh.lh } // 메모리 워드의 |info| 필드
func setInfo(p pointer, v halfword) { mem[p].hh.lh = v }
@y
func link(p pointer) halfword       { return mem[p&memMask].hh().rh } // 메모리 워드의 |link| 필드
func setLink(p pointer, v halfword) { mem[p&memMask].hh().rh = v }
func info(p pointer) halfword       { return mem[p&memMask].hh().lh } // 메모리 워드의 |info| 필드
func setInfo(p pointer, v halfword) { mem[p&memMask].hh().lh = v }
@z

@x [14.271] l.6434
func typ(p pointer) quarterword            { return mem[p].hh.b0 } // 이것이 어떤 종류의 값인지 알려 준다
func setType(p pointer, v quarterword)     { mem[p].hh.b0 = v }
func nameType(p pointer) quarterword       { return mem[p].hh.b1 } // 이 값의 이름에 대한 단서
func setNameType(p pointer, v quarterword) { mem[p].hh.b1 = v }
@y
func typ(p pointer) quarterword            { return mem[p&memMask].hh().b0() } // 이것이 어떤 종류의 값인지 알려 준다
func setType(p pointer, v quarterword)     { mem[p&memMask].hh().setB0(v) }
func nameType(p pointer) quarterword       { return mem[p&memMask].hh().b1() } // 이 값의 이름에 대한 단서
func setNameType(p pointer, v quarterword) { mem[p&memMask].hh().setB1(v) }
@z

@x [14.271] l.6442
func value(p pointer) int32            { return mem[valueLoc(p)].sc } // 큰 토큰 노드에 저장된 값
func setValue(p pointer, v int32)      { mem[valueLoc(p)].sc = v }
@y
func value(p pointer) int32            { return mem[valueLoc(p)&memMask].sc } // 큰 토큰 노드에 저장된 값
func setValue(p pointer, v int32)      { mem[valueLoc(p)&memMask].sc = v }
@z

@x [15.289] l.6943
func subscript(p pointer) scaled         { return mem[subscriptLoc(p)].sc } // 이 변수의 첨자
func setSubscript(p pointer, v scaled)   { mem[subscriptLoc(p)].sc = v }
@y
func subscript(p pointer) scaled         { return mem[subscriptLoc(p)&memMask].sc } // 이 변수의 첨자
func setSubscript(p pointer, v scaled)   { mem[subscriptLoc(p)&memMask].sc = v }
@z

@x [16.315] l.7631
func savedEquiv(p pointer) twoHalves        { return mem[p+1].hh } // |eqtb| 항목이 저장되는 곳
func setSavedEquiv(p pointer, v twoHalves)  { mem[p+1].hh = v }
@y
func savedEquiv(p pointer) twoHalves        { return *mem[(p+1)&memMask].hh() } // |eqtb| 항목이 저장되는 곳
func setSavedEquiv(p pointer, v twoHalves)  { *mem[(p+1)&memMask].hh() = v }
@z

@x [17.323] l.7785
func leftType(p pointer) quarterword         { return mem[p].hh.b0 } // 이 매듭으로 들어오는 경로의 성질
func setLeftType(p pointer, v quarterword)   { mem[p].hh.b0 = v }
func rightType(p pointer) quarterword        { return mem[p].hh.b1 } // 이 매듭을 떠나는 경로의 성질
func setRightType(p pointer, v quarterword)  { mem[p].hh.b1 = v }
@y
func leftType(p pointer) quarterword         { return mem[p&memMask].hh().b0() } // 이 매듭으로 들어오는 경로의 성질
func setLeftType(p pointer, v quarterword)   { mem[p&memMask].hh().setB0(v) }
func rightType(p pointer) quarterword        { return mem[p&memMask].hh().b1() } // 이 매듭을 떠나는 경로의 성질
func setRightType(p pointer, v quarterword)  { mem[p&memMask].hh().setB1(v) }
@z

@x [17.323] l.7792
func xCoord(p pointer) scaled       { return mem[p+1].sc } // 이 매듭의 |x| 좌표
func setXCoord(p pointer, v scaled) { mem[p+1].sc = v }
func yCoord(p pointer) scaled       { return mem[p+2].sc } // 이 매듭의 |y| 좌표
func setYCoord(p pointer, v scaled) { mem[p+2].sc = v }
func leftX(p pointer) scaled        { return mem[p+3].sc } // 앞 제어점의 |x| 좌표
func setLeftX(p pointer, v scaled)  { mem[p+3].sc = v }
func leftY(p pointer) scaled        { return mem[p+4].sc } // 앞 제어점의 |y| 좌표
func setLeftY(p pointer, v scaled)  { mem[p+4].sc = v }
func rightX(p pointer) scaled       { return mem[p+5].sc } // 다음 제어점의 |x| 좌표
func setRightX(p pointer, v scaled) { mem[p+5].sc = v }
func rightY(p pointer) scaled       { return mem[p+6].sc } // 다음 제어점의 |y| 좌표
func setRightY(p pointer, v scaled) { mem[p+6].sc = v }
@y
func xCoord(p pointer) scaled       { return mem[(p+1)&memMask].sc } // 이 매듭의 |x| 좌표
func setXCoord(p pointer, v scaled) { mem[(p+1)&memMask].sc = v }
func yCoord(p pointer) scaled       { return mem[(p+2)&memMask].sc } // 이 매듭의 |y| 좌표
func setYCoord(p pointer, v scaled) { mem[(p+2)&memMask].sc = v }
func leftX(p pointer) scaled        { return mem[(p+3)&memMask].sc } // 앞 제어점의 |x| 좌표
func setLeftX(p pointer, v scaled)  { mem[(p+3)&memMask].sc = v }
func leftY(p pointer) scaled        { return mem[(p+4)&memMask].sc } // 앞 제어점의 |y| 좌표
func setLeftY(p pointer, v scaled)  { mem[(p+4)&memMask].sc = v }
func rightX(p pointer) scaled       { return mem[(p+5)&memMask].sc } // 다음 제어점의 |x| 좌표
func setRightX(p pointer, v scaled) { mem[(p+5)&memMask].sc = v }
func rightY(p pointer) scaled       { return mem[(p+6)&memMask].sc } // 다음 제어점의 |y| 좌표
func setRightY(p pointer, v scaled) { mem[(p+6)&memMask].sc = v }
@z

@x [20.398] l.9676
func lastWindowTime(p pointer) int32         { return mem[p+4].sc } // 창을 이만큼 갱신한 다음에
func setLastWindowTime(p pointer, v int32)   { mem[p+4].sc = v }
@y
func lastWindowTime(p pointer) int32         { return mem[(p+4)&memMask].sc } // 창을 이만큼 갱신한 다음에
func setLastWindowTime(p pointer, v int32)   { mem[(p+4)&memMask].sc = v }
@z

@x [23.559] l.13720
func maxOffset(p pointer) scaled       { return mem[p+9].sc }
func setMaxOffset(p pointer, v scaled) { mem[p+9].sc = v }
@y
func maxOffset(p pointer) scaled       { return mem[(p+9)&memMask].sc }
func setMaxOffset(p pointer, v scaled) { mem[(p+9)&memMask].sc = v }
@z

@x [36.844] l.20116
func ifLineField(p pointer) int32       { return mem[p+1].sc }
func setIfLineField(p pointer, v int32) { mem[p+1].sc = v }
@y
func ifLineField(p pointer) int32       { return mem[(p+1)&memMask].sc }
func setIfLineField(p pointer, v int32) { mem[(p+1)&memMask].sc = v }
@z

@x [37.859] l.20399
func stepSize(p pointer) scaled          { return mem[p+2].sc } // 등차수열의 공차
func setStepSize(p pointer, v scaled)    { mem[p+2].sc = v }
func finalValue(p pointer) scaled        { return mem[p+3].sc } // 등차수열의 마지막 값
func setFinalValue(p pointer, v scaled)  { mem[p+3].sc = v }
@y
func stepSize(p pointer) scaled          { return mem[(p+2)&memMask].sc } // 등차수열의 공차
func setStepSize(p pointer, v scaled)    { mem[(p+2)&memMask].sc = v }
func finalValue(p pointer) scaled        { return mem[(p+3)&memMask].sc } // 등차수열의 마지막 값
func setFinalValue(p pointer, v scaled)  { mem[(p+3)&memMask].sc = v }
@z

@x [45.1221] l.28160
func skipByte(k int32) quarterword        { return ligKern[k].b0 }
func setSkipByte(k int32, v quarterword)  { ligKern[k].b0 = v }
func nextChar(k int32) quarterword        { return ligKern[k].b1 }
func setNextChar(k int32, v quarterword)  { ligKern[k].b1 = v }
func opByte(k int32) quarterword          { return ligKern[k].b2 }
func setOpByte(k int32, v quarterword)    { ligKern[k].b2 = v }
func remByte(k int32) quarterword         { return ligKern[k].b3 }
func setRemByte(k int32, v quarterword)   { ligKern[k].b3 = v }
@y
func skipByte(k int32) quarterword        { return ligKern[k].b0() }
func setSkipByte(k int32, v quarterword)  { ligKern[k].setB0(v) }
func nextChar(k int32) quarterword        { return ligKern[k].b1() }
func setNextChar(k int32, v quarterword)  { ligKern[k].setB1(v) }
func opByte(k int32) quarterword          { return ligKern[k].b2() }
func setOpByte(k int32, v quarterword)    { ligKern[k].setB2(v) }
func remByte(k int32) quarterword         { return ligKern[k].b3() }
func setRemByte(k int32, v quarterword)   { ligKern[k].setB3(v) }
@z

@x [45.1222] l.28180
func setExtTop(k int32, v quarterword) { exten[k].b0 = v } // 조립법의 \ID{top} 조각
func setExtMid(k int32, v quarterword) { exten[k].b1 = v } // 조립법의 \ID{mid} 조각
func setExtBot(k int32, v quarterword) { exten[k].b2 = v } // 조립법의 \ID{bot} 조각
func setExtRep(k int32, v quarterword) { exten[k].b3 = v } // 조립법의 \ID{rep} 조각
@y
func setExtTop(k int32, v quarterword) { exten[k].setB0(v) } // 조립법의 \ID{top} 조각
func setExtMid(k int32, v quarterword) { exten[k].setB1(v) } // 조립법의 \ID{mid} 조각
func setExtBot(k int32, v quarterword) { exten[k].setB2(v) } // 조립법의 \ID{bot} 조각
func setExtRep(k int32, v quarterword) { exten[k].setB3(v) } // 조립법의 \ID{rep} 조각
@z

@x [45.1268] l.29214
	tfmOut(qo(x.b0))
	tfmOut(qo(x.b1))
	tfmOut(qo(x.b2))
	tfmOut(qo(x.b3))
@y
	tfmOut(qo(x.b0()))
	tfmOut(qo(x.b1()))
	tfmOut(qo(x.b2()))
	tfmOut(qo(x.b3()))
@z

@x [47.1287] l.29717
@ 버퍼와 그 포인터들이다.

@<전역 변수@>=
var @!gfBuf [gfBufSize + 1]eightBits // \.{GF} 출력을 위한 버퍼
@y
@ 버퍼와 그 포인터들이다. 버퍼는 바이트 배열이다. 그러면 버퍼의 구간이 그대로 슬라이스가 되어 파일에 한
번에 쓸 수 있다(다음 절).
@^system dependencies@>

@<전역 변수@>=
var @!gfBuf [gfBufSize + 1]byte // \.{GF} 출력을 위한 버퍼
@z

@x [47.1289] l.29735
둘 다 4의 배수라고 가정해도 안전하다. 워드 단위로 쓰는 시스템이라면 이 사실을 쓸모 있게 이용할 수 있을 것이다.
@y
둘 다 4의 배수라고 가정해도 안전하다. 워드 단위로 쓰는 시스템이라면 이 사실을 쓸모 있게 이용할 수 있을 것이다.
여기서는 구간 |gfBuf[a:b+1]|을 슬라이스로 넘겨 한 번에 쓴다. 예전에는 바이트마다 |bPut|을 불렀다.
@z

@x [47.1289] l.29740
	var k gfIndex
	for k = a; k <= b; k++ {
		bPut(&gfFile, gfBuf[k])
	}
@y
	gfFile.w.Write(gfBuf[a : b+1])
@z

@x [47.1290] l.29751
	gfBuf[gfPtr] = x
@y
	gfBuf[gfPtr] = byte(x)
@z

@x [48.1327] l.30399
		w.b0 = qi(so(strPool[k]))
		w.b1 = qi(so(strPool[k+1]))
		w.b2 = qi(so(strPool[k+2]))
		w.b3 = qi(so(strPool[k+3]))
@y
		w.setB0(qi(so(strPool[k])))
		w.setB1(qi(so(strPool[k+1])))
		w.setB2(qi(so(strPool[k+2])))
		w.setB3(qi(so(strPool[k+3])))
@z

@x [48.1328] l.30429
		strPool[k] = si(qo(w.b0))
		strPool[k+1] = si(qo(w.b1))
		strPool[k+2] = si(qo(w.b2))
		strPool[k+3] = si(qo(w.b3))
@y
		strPool[k] = si(qo(w.b0()))
		strPool[k+1] = si(qo(w.b1()))
		strPool[k+2] = si(qo(w.b2()))
		strPool[k+3] = si(qo(w.b3()))
@z

@x [48.1330] l.30457
func dumpHh(h twoHalves)       { baseFile.buf = memoryWord{hh: h}; wPut(&baseFile) }
func dumpQqqq(q fourQuarters)  { baseFile.buf = memoryWord{qqqq: q}; wPut(&baseFile) }

@ 워드 파일의 기본 연산은 현재 원소 |f.buf|를 파일에 쓰는 |wPut|과 다음 원소를 |f.buf|에 읽어 오는 |wGet|이다. 형
|memoryWord|는 필드가 따로따로인 구조체이므로(\secref{memory-word}), 한 워드를 쓸 때 모든 필드를 차례로 쓴다. 32비트
정수 아홉 개, 모두 36바이트다. 바이트 순서는 리틀 엔디언으로 정한다. 기반 파일이 다 그렇듯이, 이 형식의 파일은 이
프로그램으로 만든 \MF끼리만 주고받을 수 있다.
@y
func dumpHh(h twoHalves)       { *baseFile.buf.hh() = h; wPut(&baseFile) }
func dumpQqqq(q fourQuarters)  { baseFile.buf = memoryWord{}; *baseFile.buf.qqqq() = q; wPut(&baseFile) }

@ 워드 파일의 기본 연산은 현재 원소 |f.buf|를 파일에 쓰는 |wPut|과 다음 원소를 |f.buf|에 읽어 오는 |wGet|이다. 워드는
변형들을 겹쳐 놓은 8바이트이므로(\secref{memory-word}), 그 8바이트를 메모리에 놓인 그대로 쓰고 읽는다. 그래서 바이트 순서는
이 프로그램이 도는 기계를 따른다. 기반 파일이 다 그렇듯이, 이 형식의 파일은 이 프로그램으로 만든 \MF끼리만 주고받을 수
있다. 워드를 하나하나 아홉 필드로 풀어 36바이트씩 쓰던 예전 형식보다 기반 파일이 4분의 1 남짓으로 줄었다.
@z

@x [48.1331] l.30472
	var b [36]byte
	var v = [9]uint32{uint32(f.buf.sc),
		uint32(f.buf.hh.rh), uint32(f.buf.hh.lh), uint32(f.buf.hh.b0), uint32(f.buf.hh.b1),
		uint32(f.buf.qqqq.b0), uint32(f.buf.qqqq.b1), uint32(f.buf.qqqq.b2), uint32(f.buf.qqqq.b3)}
	for i, x := range v {
		b[4*i], b[4*i+1], b[4*i+2], b[4*i+3] = byte(x), byte(x>>8), byte(x>>16), byte(x>>24)
	}
	f.w.Write(b[:])
@y
	f.w.Write((*[8]byte)(unsafe.Pointer(&f.buf))[:])
@z

@x [48.1331] l.30483
	var b [36]byte
	var v [9]uint32
	if _, err := io.ReadFull(f.r, b[:]); err != nil {
		f.atEOF = true
		return
	}
	for i := range v {
		v[i] = uint32(b[4*i]) | uint32(b[4*i+1])<<8 | uint32(b[4*i+2])<<16 | uint32(b[4*i+3])<<24
	}
	f.buf.sc = int32(v[0])
	f.buf.hh = twoHalves{rh: int32(v[1]), lh: int32(v[2]), b0: int32(v[3]), b1: int32(v[4])}
	f.buf.qqqq = fourQuarters{int32(v[5]), int32(v[6]), int32(v[7]), int32(v[8])}
@y
	if _, err := io.ReadFull(f.r, (*[8]byte)(unsafe.Pointer(&f.buf))[:]); err != nil {
		f.atEOF = true
	}
@z

@x [48.1332] l.30504
func undumpHh() twoHalves      { wGet(&baseFile); return baseFile.buf.hh }
func undumpQqqq() fourQuarters { wGet(&baseFile); return baseFile.buf.qqqq }
@y
func undumpHh() twoHalves      { wGet(&baseFile); return *baseFile.buf.hh() }
func undumpQqqq() fourQuarters { wGet(&baseFile); return *baseFile.buf.qqqq() }
@z

@x [49.1348] l.30916
var @!readyAlready int32 // 경제를 위해 순수를 희생한다

@y
var @!readyAlready int32 // 경제를 위해 순수를 희생한다

@ 환경 변수 \.{MFCPUPROFILE}에 파일 이름을 주면, \MF는 그 파일에 \GO/의 CPU 프로파일을 남긴다. 원본에는 없는,
이 프로그램을 빠르게 하면서 덧댄 장치다(\secref{go-native}). 프로파일로는 시간이 어디에 드는지 알아볼 수 있고, \GO/ 컴파일러의 프로파일
기반 최적화(PGO)도 할 수 있다. 패키지 디렉터리에 프로파일을 \.{default.pgo}라는 이름으로 두면 \.{go build}가 저절로 그것을
읽어, 자주 지나는 길을 더 과감하게 인라인하는 따위로 코드를 다듬는다. 그 파일은 \.{make pgo}가 글꼴 여러 개를 만들며 뜬다.
다만 저장소의 맨 위에 \.{default.pgo}로 두면 원본을 충실히 옮긴 판의 빌드에도 걸리므로, 저장소에는 \.{go-native.pgo}로
두고 이 판을 뽑아 빌드하는 디렉터리 \.{build/native}에 \.{default.pgo}로 복사한다.

프로파일을 멈추는 함수는 |main|이 맨 처음에 미루어 두므로 맨 나중에 불린다. 그래서 |endOfMF|로 끝나든 |finalEnd|로 끝나든
마지막 순간까지 프로파일에 들어간다.

@<CPU 프로파일을 원하면 뜨기 시작하라@>=
if name := os.Getenv("MFCPUPROFILE"); name != "" {
	if f, err := os.Create(name); err == nil && pprof.StartCPUProfile(f) == nil {
		defer pprof.StopCPUProfile()
	}
}

@z

@x [49.1349] l.30930
func main() { // |startHere|
@y
func main() { // |startHere|
	@<CPU 프로파일을 원하면 뜨기 시작하라@>
@z

@x [49.1349] l.30933
	@<끼어들기 신호를 받으면...@>
@y
	@<끼어들기 신호를 받으면...@>
	@<파일 색인을 만들 고루틴을 띄우라@>
@z

@x [51.1364] l.31304
\smallskip\item{$\bullet$} 파일 입출력은 |os|와 |bufio| 패키지로 한다(3부). 워드 파일은 32비트 정수 아홉 개를 리틀
엔디언으로 쓴다(48부).

\smallskip\item{$\bullet$} 입력 파일은 먼저 현재 디렉터리에서, 다음에 환경 변수 \.{MFINPUTS}가 가리키는 곳에서, 마지막으로
\.{kpsewhich}가 알려 주는 입력 디렉터리들을 한 번 훑어 만든 표에서 찾는다(\secref{external-name}). 기반 파일은 \.{MFBASES}에서 찾는다(38부).
@y
\smallskip\item{$\bullet$} 파일 입출력은 |os|와 |bufio| 패키지로 한다(3부). 워드 파일은 메모리 워드의 8바이트를
놓인 그대로 쓴다(48부).

\smallskip\item{$\bullet$} 입력 파일은 먼저 현재 디렉터리에서, 다음에 환경 변수 \.{MFINPUTS}가 가리키는 곳에서, 마지막으로
고루틴들이 배포판의 파일 목록 데이터베이스를 읽어 만든 색인에서 찾는다(\secref{external-name}). 기반 파일은 \.{MFBASES}에서 찾는다(38부).
@z
