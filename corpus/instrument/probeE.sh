#!/bin/bash
# probeE (E-0016): scripted characterization of RSM findings F2/F3/F4
# against corpus-diag.dat (reused if present, else copied from corpus.dat;
# the pinned corpus.dat volume is never touched by this probe).
set -u
cd "$HOME/rsm-main" || exit 1
CS="$HOME/rubicon-corpus"
if [ ! -f "$CS/corpus-diag.dat" ]; then
  cp "$CS/corpus.dat" "$CS/corpus-diag.dat" || { echo DIAG_COPY_FAILED; exit 1; }
fi
export RSM_DBFILE="$CS/corpus-diag.dat"

./rsm -k >/dev/null 2>&1 || true
./rsm -j 4 -g 64 -r 16 >/dev/null || { echo ENV_START_FAILED; exit 1; }
echo ENV_STARTED

echo "== F4: interior valueless nodes =="
timeout 30 ./rsm -x 'S ^F(1)=1,^F(2,1)=2 W $D(^F(1)),!,$D(^F(2)),!,$Q(^F(1)),!,$D(^F(2))#2,!' </dev/null | tr -d '\r'
echo "expect: 1 / 10 / ^F(2,1) / 0"

echo "== F3: empty-string subscript =="
timeout 30 ./rsm -x 'S ^E("x")=1,^E("")=2 W $D(^E("")),!,$Q(^E),!,$O(^E("")),!,$O(^E("x")),!' </dev/null | tr -d '\r'
echo "expect: 1-or-0 (open question) / ^E("x") / x / empty"

echo "== F2: numeric/string key collision =="
timeout 30 ./rsm -x 'S ^D(1)=1,^D("1")=2,^D("a")=3 W $D(^D(1)),!,$D(^D("1")),!,$G(^D(1)),!,$Q(^D),!' </dev/null | tr -d '\r'
echo "expect: 1 / 1 / 2 / ^D(1)"

timeout 30 ./rsm -x 'K ^D,^E,^F' </dev/null >/dev/null
./rsm -k >/dev/null && echo ENV_STOPPED
