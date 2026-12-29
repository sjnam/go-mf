#!/bin/sh
# 글꼴 몇 개를 이 번역의 METAFONT와 진짜 METAFONT(TeX Live의 mf-nowin)로 만들어서
# TFM, GF, 기록 파일을 비교한다. TFM과 GF는 바이트 단위로 견주고, 기록 파일은 첫 줄(배너)만
# 빼고 견준다.
#
# 이 번역은 원본의 fix_date_and_time처럼 늘 1776년 7월 4일 정오를 날짜로 쓴다. mf-nowin에도
# TeX Live의 SOURCE_DATE_EPOCH와 FORCE_SOURCE_DATE=1로 같은 날짜를 주므로, GF 서문의 날짜
# 주석까지 같아야 한다.
#
#   tests/compare.sh                      기본 글꼴들을 200dpi와 600dpi로 비교한다
#   tests/compare.sh cmr10 cmbx12         주어진 글꼴들만 비교한다
#   tests/compare.sh -n [글꼴...]         go-native 판(build/native/mf)으로 만든다
#
# 필요한 것: build/mf (make build) 또는 build/native/mf (make native), TeX Live의 mf-nowin, kpsewhich
set -e

TOP=$(cd "$(dirname "$0")/.." && pwd)
MF=$TOP/build/mf
WORK=$TOP/build/compare
if [ "$1" = "-n" ]; then
  MF=$TOP/build/native/mf; WORK=$TOP/build/native/compare; shift
fi
FONTS=${*:-"cmr10 cmbx12 cmti10 cmmi10 cmsy10 cmex10 cmtt10 cmss10 cmcsc10 cmfib8 logo10"}
OURS=$WORK/ours
REAL=$WORK/real
rm -rf "$OURS" "$REAL"; mkdir -p "$OURS" "$REAL"

# mf-nowin의 날짜를 1776년 7월 4일 정오(UTC)로 고정한다
SOURCE_DATE_EPOCH=-6106017600
FORCE_SOURCE_DATE=1
export SOURCE_DATE_EPOCH FORCE_SOURCE_DATE

# 각자 plain 기반을 만든다
(cd "$OURS" && "$MF" -ini plain dump </dev/null >/dev/null 2>&1)
(cd "$REAL" && mf-nowin -ini plain dump </dev/null >/dev/null 2>&1)

fail=0
for mag in 1 3; do                       # lowres(200dpi)와 그 세 배(600dpi)
  dpi=$((200 * mag))
  for f in $FONTS; do
    kpsewhich "$f.mf" >/dev/null || { echo "$f.mf를 찾을 수 없다"; continue; }
    job="\\mode=lowres; mag=$mag; batchmode; input $f"
    (cd "$OURS" && "$MF" "&plain $job" </dev/null >/dev/null 2>&1) || true
    (cd "$REAL" && mf-nowin "&plain $job" </dev/null >/dev/null 2>&1) || true
    msg=""
    for x in "$REAL/$f.tfm" "$OURS/$f.tfm" "$REAL/$f.${dpi}gf" "$OURS/$f.${dpi}gf"; do
      [ -f "$x" ] || msg="$msg ${x#$WORK/}없음"
    done
    cmp -s "$REAL/$f.tfm" "$OURS/$f.tfm" || msg="$msg TFM"
    cmp -s "$REAL/$f.${dpi}gf" "$OURS/$f.${dpi}gf" || msg="$msg GF"
    [ "$(sed 1d "$REAL/$f.log")" = "$(sed 1d "$OURS/$f.log")" ] || msg="$msg log"
    if [ -z "$msg" ]; then
      printf '  %-8s %4sdpi  같다\n' "$f" "$dpi"
    else
      printf '  %-8s %4sdpi  다르다:%s\n' "$f" "$dpi" "$msg"; fail=1
    fi
  done
done
exit $fail
