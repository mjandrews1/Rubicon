#!/bin/bash
# Rubicon A5 pilot-batch runner (E-0014/E-0016; C3 chain proof:
# volume, load, run, serialize, cleanup, invariance, capture).
# Rebuilds corpus.dat FRESH (old file deleted). Expected outputs are
# ORACLE-DERIVED per the A3 amendment: this run CAPTURES stdout sha +
# serial sha per item and enforces the R3 double-run invariance check.
# Allowed-globals convention: items write only ^A..^Z; REGG registers
# the set before each item; CORPG checks for residue after cleanup.
set -u
cd "$HOME/rsm-main" || exit 1
CS="$HOME/rubicon-corpus"
export RSM_DBFILE="$CS/corpus.dat"
LOADER_HDR_PIN=94fa806b5dbb3395cd26935785ecea985869fc1573101e89d982cc921e4bf827

echo "== source pins =="
sha256sum "$CS/pilot.m" "$CS/pilotaux.m"

RUBSER_PIN=467bc944675f56a411f29824bba3a2eb075bda7717272a4ec125eaacbdc18860
GOT=$(sha256sum "$CS/rubser.m" | cut -d' ' -f1)
[ "$GOT" = "$RUBSER_PIN" ] || { echo "ABORT: rubser.m pin got=$GOT want=$RUBSER_PIN (RUBSER v1.2 required)"; exit 1; }
echo RUBSER_PIN_OK

[ -f "$CS/loader.hdr" ] || { echo "ABORT: loader.hdr missing"; exit 1; }
GOT=$(sha256sum "$CS/loader.hdr" | cut -d' ' -f1)
[ "$GOT" = "$LOADER_HDR_PIN" ] || { echo "ABORT: loader.hdr pin got=$GOT"; exit 1; }
echo LOADER_HDR_PIN_OK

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
{ cat "$CS/loader.hdr"; insname "$CS/pilot.m"; printf '\n\n'; } > "$CS/pilot.rsm"
{ cat "$CS/loader.hdr"; insname "$CS/pilotaux.m"; printf '\n\n'; } > "$CS/pilotaux.rsm"
sha256sum "$CS/rubser.rsm" "$CS/pilot.rsm" "$CS/pilotaux.rsm"

echo "== env start =="
./rsm -j 4 -g 64 -r 16 >/dev/null || { echo ENV_START_FAILED; exit 1; }
echo ENV_STARTED

echo "== load (asserted) =="
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/rubser.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded 1 routines" || { echo "ABORT: rubser load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/pilot.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded 50 routines" || { echo "ABORT: pilot load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/pilotaux.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded 3 routines" || { echo "ABORT: aux load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
echo LOADED_OK

echo "== ROUCHK gate (54 routines) =="
NAMES="RUBSER REGG CORPG JOBPK CS00001 CS00002 CS00003 CS00004 CS00005 CS00006 CS00007 CS00008 CS00009 CS00010 CS00011 CS00012 CS00013 CS00014 CS00015 CS00016 CS00017 CS00018 CS00019 CS00020 CS00021 CS00022 CS00023 CS00024 CS00025 CS00026 CS00027 CS00028 CS00029 CS00030 CS00031 CS00032 CS00033AAAAAAAAAAAAAAAAAAAAAAAAA cs00034 CS00035 CS00036 CS00037 CS00038 CS00039 CS00040 CS00041 CS00042 CS00043 CS00044 CS00045 CS00046 CS00047 CS00048 CS00049 CS00050"
for R in $NAMES; do
  OUT=$(timeout 10 ./rsm -x "W \$&%ROUCHK(\"$R\")" </dev/null | tr -d '\r')
  [ "$OUT" = "0" ] || { echo "ABORT: ROUCHK $R: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
done
echo ROUCHK_OK

ITEMS="CS00001 CS00002 CS00003 CS00004 CS00005 CS00006 CS00007 CS00008 CS00009 CS00010 CS00011 CS00012 CS00013 CS00014 CS00015 CS00016 CS00017 CS00018 CS00019 CS00020 CS00021 CS00022 CS00023 CS00024 CS00025 CS00026 CS00027 CS00028 CS00029 CS00030 CS00031 CS00032 CS00033AAAAAAAAAAAAAAAAAAAAAAAAA cs00034 CS00035 CS00036 CS00037 CS00038 CS00039 CS00040 CS00041 CS00042 CS00043 CS00044 CS00045 CS00046 CS00047 CS00048 CS00049 CS00050"

declare -A O1 S1
INVAR_OK=0; INVAR_BAD=0; DROP=0
for RUN in 1 2; do
  echo "== run $RUN =="
  : > "$CS/pilot-run$RUN.tsv"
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
    printf '%s\t%s\t%s\t%s\n' "$C" "$OS" "$SS" "$ST" >> "$CS/pilot-run$RUN.tsv"
    if [ "$ST" = "PASS" ]; then P=$((P+1)); else F=$((F+1)); fi
  done
  echo "RUN$RUN PASS=$P FAIL=$F OF 50"
done

echo "== invariance (R3 double-run) =="
while IFS=$'\t' read -r C OS SS ST; do
  if [ "$ST" != "PASS" ]; then DROP=$((DROP+1)); continue; fi
  ROW=$(awk -F'\t' -v c="$C" '$1==c {print $2"\t"$3}' "$CS/pilot-run2.tsv")
  if [ "$ROW" = "${OS}"$'\t'"${SS}" ]; then INVAR_OK=$((INVAR_OK+1)); else INVAR_BAD=$((INVAR_BAD+1)); echo "$C INVARIANCE FAIL run2=[$ROW] run1=[$OS $SS]"; fi
done < "$CS/pilot-run1.tsv"

cp "$CS/pilot-run1.tsv" "$CS/pilot-capture.tsv"
echo "capture table: $CS/pilot-capture.tsv"

echo "== env stop =="
./rsm -k >/dev/null && echo ENV_STOPPED
echo "RESULT RUN1 PASS/FAIL recorded, INVAR_OK=$INVAR_OK INVAR_BAD=$INVAR_BAD DROP=$DROP OF 50"
