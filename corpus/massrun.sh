#!/bin/bash
# Rubicon mass-batch runner v1 (generalizes the E-0018 pilot
# pipeline to any batch file; same gates: pin-check, asserted
# loads, ROUCHK, REGG/GUARD/10s-cap/SERIALIZE/CLEANUP/CORPG v1.1,
# R3 double-run invariance, capture table).
# Usage: bash massrun.sh <batch>   e.g. bash massrun.sh mass01
# Requires in ~/rubicon-corpus: <batch>.m, <batch>.sha256,
# pilotaux.m, rubser.m, loader.hdr. Items write only ^A..^Z.
set -u
cd "$HOME/rsm-main" || exit 1
CS="$HOME/rubicon-corpus"
BATCH="${1:?usage: massrun.sh <batch>}"
BM="$CS/$BATCH.m"
export RSM_DBFILE="$CS/corpus.dat"
LOADER_HDR_PIN=94fa806b5dbb3395cd26935785ecea985869fc1573101e89d982cc921e4bf827
PILOTAUX_PIN=35ec1673303f9b02e333479f81d4682b24455f4bd36d84dc79b359e6f5867a22
RUBSER_PIN=467bc944675f56a411f29824bba3a2eb075bda7717272a4ec125eaacbdc18860

echo "== batch =="
[ -f "$BM" ] || { echo "ABORT: $BM missing"; exit 1; }
GOT=$(sha256sum "$BM" | cut -d' ' -f1)
WANT=$(cut -d' ' -f1 "$CS/$BATCH.sha256")
[ "$GOT" = "$WANT" ] || { echo "ABORT: $BATCH.m pin got=$GOT want=$WANT"; exit 1; }
echo BATCH_PIN_OK
ITEMS=$(awk '$1 ~ /^CS/ {print $1}' "$BM")
N=$(printf '%s\n' $ITEMS | wc -l | tr -d ' ')
[ "$N" -gt 0 ] || { echo "ABORT: no items found in $BM"; exit 1; }
echo "ITEMS=$N"

echo "== infra pins =="
for F in rubser.m pilotaux.m; do
  [ -f "$CS/$F" ] || { echo "ABORT: $F missing"; exit 1; }
done
GOT=$(sha256sum "$CS/rubser.m" | cut -d' ' -f1)
[ "$GOT" = "$RUBSER_PIN" ] || { echo "ABORT: rubser.m pin got=$GOT"; exit 1; }
GOT=$(sha256sum "$CS/pilotaux.m" | cut -d' ' -f1)
[ "$GOT" = "$PILOTAUX_PIN" ] || { echo "ABORT: pilotaux.m pin got=$GOT"; exit 1; }
GOT=$(sha256sum "$CS/loader.hdr" | cut -d' ' -f1)
[ "$GOT" = "$LOADER_HDR_PIN" ] || { echo "ABORT: loader.hdr pin got=$GOT"; exit 1; }
echo INFRA_PINS_OK

echo "== rebuild corpus.dat (fresh volume CORPUS; old file deleted) =="
./rsm -k >/dev/null 2>&1 || true
rm -f "$RSM_DBFILE"
./rsm -v CORPUS -b 16 -s 4096 -e MGR >/dev/null || { echo VOLUME_CREATE_FAILED; exit 1; }
echo VOLUME_CREATED

insname() {
  awk 'NR==1 || prev == "" { print $1 } { print; prev = $0 }' "$1"
}

echo "== build .rsm =="
{ cat "$CS/loader.hdr"; insname "$CS/rubser.m"; printf '\n\n'; } > "$CS/rubser.rsm"
{ cat "$CS/loader.hdr"; insname "$BM"; printf '\n\n'; } > "$CS/$BATCH.rsm"
{ cat "$CS/loader.hdr"; insname "$CS/pilotaux.m"; printf '\n\n'; } > "$CS/pilotaux.rsm"
sha256sum "$CS/rubser.rsm" "$CS/$BATCH.rsm" "$CS/pilotaux.rsm"

echo "== env start =="
./rsm -j 4 -g 64 -r 16 >/dev/null || { echo ENV_START_FAILED; exit 1; }
echo ENV_STARTED

echo "== load (asserted) =="
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/rubser.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded 1 routines" || { echo "ABORT: rubser load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/$BATCH.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded $N routines" || { echo "ABORT: batch load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/pilotaux.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded 3 routines" || { echo "ABORT: aux load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
echo LOADED_OK

echo "== ROUCHK gate =="
for R in RUBSER REGG CORPG JOBPK $ITEMS; do
  OUT=$(timeout 10 ./rsm -x "W \$&%ROUCHK(\"$R\")" </dev/null | tr -d '\r')
  [ "$OUT" = "0" ] || { echo "ABORT: ROUCHK $R: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
done
echo ROUCHK_OK

INVAR_OK=0; INVAR_BAD=0; DROP=0
for RUN in 1 2; do
  echo "== run $RUN =="
  : > "$CS/$BATCH-run$RUN.tsv"
  P=0; F=0
  for C in $ITEMS; do
    ST=PASS
    timeout 10 ./rsm -x 'DO ^REGG HALT' </dev/null >/dev/null
    G1=$(timeout 10 ./rsm -x 'DO GUARD^RUBSER HALT' </dev/null | tr -d '\r')
    [ "$G1" = "END" ] || { ST=FAIL; echo "$C pre-guard not END: [$G1]"; }
    OUT=$(timeout 10 ./rsm -x "DO ^$C HALT" </dev/null | tr -d '\r'); RC=$?
    if [ $RC -eq 124 ]; then
      echo "$C TIMEOUT-DROP (10s cap, A3)"
      ST=DROP
    fi
    case "$OUT" in *"Error occurred"*) echo "$C NOTE deterministic-error-text (review)";; esac
    timeout 10 ./rsm -x 'DO SERIALIZE^RUBSER HALT' </dev/null >/dev/null
    SS=$(sha256sum "$CS/rubicon-serial.dat" | cut -d' ' -f1)
    OS=$(printf '%s' "$OUT" | sha256sum | cut -d' ' -f1)
    timeout 10 ./rsm -x 'DO CLEANUP^RUBSER HALT' </dev/null >/dev/null
    R2=$(timeout 10 ./rsm -x 'DO ^CORPG HALT' </dev/null | tr -d '\r')
    [ "$R2" = "END" ] || { ST=FAIL; echo "$C residue after cleanup: [$R2]"; }
    printf '%s\t%s\t%s\t%s\n' "$C" "$OS" "$SS" "$ST" >> "$CS/$BATCH-run$RUN.tsv"
    if [ "$ST" = "PASS" ]; then P=$((P+1)); else F=$((F+1)); fi
  done
  echo "RUN$RUN PASS=$P FAIL=$F OF $N"
done

echo "== invariance (R3 double-run) =="
while IFS=$'\t' read -r C OS SS ST; do
  if [ "$ST" != "PASS" ]; then DROP=$((DROP+1)); continue; fi
  ROW=$(awk -F'\t' -v c="$C" '$1==c {print $2"\t"$3}' "$CS/$BATCH-run2.tsv")
  if [ "$ROW" = "${OS}"$'\t'"${SS}" ]; then INVAR_OK=$((INVAR_OK+1)); else INVAR_BAD=$((INVAR_BAD+1)); echo "$C INVARIANCE FAIL run2=[$ROW] run1=[$OS $SS]"; fi
done < "$CS/$BATCH-run1.tsv"

cp "$CS/$BATCH-run1.tsv" "$CS/$BATCH-capture.tsv"
echo "capture table: $CS/$BATCH-capture.tsv"

echo "== env stop =="
./rsm -k >/dev/null && echo ENV_STOPPED
echo "RESULT INVAR_OK=$INVAR_OK INVAR_BAD=$INVAR_BAD DROP=$DROP OF $N"
