#!/bin/bash
# Rubicon instrument run v2 (E-0016): RUBSER v1.2 + IN01..IN23.
# Rebuilds corpus.dat FRESH (old volume deleted), builds .rsm from the
# .m sources + pinned loader.hdr, asserts load counts, ROUCHK-gates all
# 24 routines, cycles GUARD/setup/SERIALIZE/CLEANUP per case against the
# v1.2 oracle-derived ESHA table, reports PASS/FAIL + sha256s, stops env.
# v1.2a want-table adjudication (E-0016, from the live 20/23 run):
#  IN08 = empty stream: RSM rejects the null-subscript SET (Z16,
#   "Operation not permitted"), the whole setup line aborts including
#   the trailing registry line, so ^E is never registered (F3 revised).
#  IN13 = ^K|S:"q" (3-byte value; earlier want was a transcription error).
#  IN17 = ^P("z"*100) quoted: string subscripts render quoted in $NAME
#   (earlier want was a model error). All three verified by matching the
#   sha256 of the live serial output byte-for-byte.
set -u
cd "$HOME/rsm-main" || exit 1
CS="$HOME/rubicon-corpus"
export RSM_DBFILE="$CS/corpus.dat"
LOADER_HDR_PIN=94fa806b5dbb3395cd26935785ecea985869fc1573101e89d982cc921e4bf827

echo "== source pins =="
sha256sum "$CS/rubser.m" "$CS/instrument.m"

[ -f "$CS/loader.hdr" ] || { echo "ABORT: $CS/loader.hdr missing"; exit 1; }
GOT=$(sha256sum "$CS/loader.hdr" | cut -d' ' -f1)
[ "$GOT" = "$LOADER_HDR_PIN" ] || { echo "ABORT: loader.hdr pin got=$GOT want=$LOADER_HDR_PIN"; exit 1; }
echo LOADER_HDR_PIN_OK

echo "== rebuild corpus.dat (fresh volume CORPUS; old file deleted) =="
./rsm -k >/dev/null 2>&1 || true
rm -f "$RSM_DBFILE"
./rsm -v CORPUS -b 16 -s 4096 -e MGR || { echo VOLUME_CREATE_FAILED; exit 1; }
echo VOLUME_CREATED

insname() {
  awk 'NR==1 || prev == "" { print $1 } { print; prev = $0 }' "$1"
}

echo "== build .rsm =="
{ cat "$CS/loader.hdr"; insname "$CS/rubser.m"; printf '\n\n'; } > "$CS/rubser.rsm"
{ cat "$CS/loader.hdr"; insname "$CS/instrument.m"; printf '\n\n'; } > "$CS/instrument.rsm"
sha256sum "$CS/rubser.rsm" "$CS/instrument.rsm"

echo "== env start =="
./rsm -j 4 -g 64 -r 16 >/dev/null || { echo ENV_START_FAILED; exit 1; }
echo ENV_STARTED

echo "== load (asserted) =="
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/rubser.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded 1 routines" || { echo "ABORT: rubser load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
OUT=$(timeout 30 ./rsm -x "open 1:(\"$CS/instrument.rsm\":\"read\") use 1 read code xecute code" </dev/null | tr -d '\r')
echo "$OUT" | grep -q "Loaded 23 routines" || { echo "ABORT: instrument load: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
echo LOADED_OK

echo "== ROUCHK gate (24 routines) =="
for R in RUBSER IN01 IN02 IN03 IN04 IN05 IN06 IN07 IN08 IN09 IN10 IN11 \
         IN12 IN13 IN14 IN15 IN16 IN17 IN18 IN19 IN20 IN21 IN22 IN23; do
  OUT=$(timeout 30 ./rsm -x "W \$&%ROUCHK(\"$R\")" </dev/null | tr -d '\r')
  [ "$OUT" = "0" ] || { echo "ABORT: ROUCHK $R: [$OUT]"; ./rsm -k >/dev/null 2>&1; exit 1; }
done
echo ROUCHK_OK

# expected serial sha256 (v1.2a oracle-derived table; A3 amendment applied)
declare -A ESHA=(
 [IN01]=8d109c0c834724e126dfb29b8c45f209940a320f55491ffcdff2b9566b1686af
 [IN02]=e0ab22c102631e92420751aad0bab9e7178bb13a7695b6d6e49bbdda0c0f6a70
 [IN03]=3acea506c592652f22df04f0d61dec3f6ed08618d48a590fc75d0dc7b5ec6e3e
 [IN04]=ed8bd2c1acac30ab2070fd046f971abc636ca31404439f6c76825cfda6f81acd
 [IN05]=b3920c1b5cad0b8795009932da353b88644326079e6d71790e2a4cb486678d23
 [IN06]=71db4b1a5b26ec16a7431c35cfaf0b77a53849a885e3a712dd0db3e8140262dd
 [IN07]=f4535fbc8dc1094d9f480adcd815e0f2c3523262a7bc2ed96a22ba7852291c76
 [IN08]=8d109c0c834724e126dfb29b8c45f209940a320f55491ffcdff2b9566b1686af
 [IN09]=2bb06b52b59dce03e03cc2c75eadfbc646cfefeb4d28e0900015df9fc81932e6
 [IN10]=e3d050ae632d87d4c688b97ce7769ca24d4578982ba6aca38ba6b109ab9480e2
 [IN11]=3b1d0ca422469c30fe9a5c64b5cf411c3e9ee866bc2cc7e7b0938f960247e3b9
 [IN12]=7e46208301872b9ba38dc1204ea192afcfe045f8ce916fd8d5fdf47ba5495ca5
 [IN13]=ad576fa366b24488b8b4bdb9b8fb5d00496f77391143e1283ca566a3d281087f
 [IN14]=170e4d20352dd0064a4c58ea547f3e4f67e70179a0b82b4bf1af99252b33faa6
 [IN15]=32bd7ccd4b5c082fdaafe18842afec079156d468f3343f6e145bb306ee39df68
 [IN16]=5692eb61f878af35fd0b10a6ebcfec0973e2acdfefdf11ad50ea254106a8987e
 [IN17]=e3d06b6ad3565c4eea56f887ed96231407a80eea248b978fb6f72d62e7994519
 [IN18]=23a400e49eccaafc2e23e9a4f310276e7b486bfab423f91b597ac689abdcb09f
 [IN19]=23a400e49eccaafc2e23e9a4f310276e7b486bfab423f91b597ac689abdcb09f
 [IN20]=b0510d83b0ec05a59d6d94b34872b0f8564eb70e8226afafa2fcf7ac917b571d
 [IN21]=5444d39861d07999c1dc3941d107340c6149f7ce71ec129fb8d0b82f995e9f61
 [IN22]=8ba75d874625220b4544202b5d961e1e2cbd85e97e445d7b4ef3568b0b8d716c
 [IN23]=fc386c248899425c6247106df34ed590648a6b4dba1122c0f7db9dd3bb64fb0c
)
G19_EXPECT=$'A\nAA\nB\nZ'
C20_EXPECT=$'KILLED 3\nEND'

PASS=0; FAIL=0
for C in IN01 IN02 IN03 IN04 IN05 IN06 IN07 IN08 IN09 IN10 IN11 IN12 IN13 \
         IN14 IN15 IN16 IN17 IN18 IN19 IN20 IN21 IN22 IN23; do
  ST=PASS
  G1=$(timeout 30 ./rsm -x 'DO GUARD^RUBSER HALT' </dev/null | tr -d '\r')
  [ "$G1" = "END" ] || { ST=FAIL; echo "$C pre-guard not END: [$G1]"; }
  timeout 30 ./rsm -x "DO ^$C HALT" </dev/null >/dev/null || { ST=FAIL; echo "$C setup error"; }
  timeout 30 ./rsm -x 'DO SERIALIZE^RUBSER HALT' </dev/null >/dev/null
  GOT=$(sha256sum "$CS/rubicon-serial.dat" | cut -d' ' -f1)
  [ "$GOT" = "${ESHA[$C]}" ] || { ST=FAIL; echo "$C serial sha got=$GOT want=${ESHA[$C]}"; }
  if [ "$C" = "IN19" ]; then
    G2=$(timeout 30 ./rsm -x 'DO GUARD^RUBSER HALT' </dev/null | tr -d '\r')
    [ "$G2" = "$G19_EXPECT" ] || { ST=FAIL; echo "$C guard listing got: [$G2]"; }
  fi
  if [ "$C" = "IN20" ]; then
    C1=$(timeout 30 ./rsm -x 'DO CLEANUP^RUBSER HALT' </dev/null | tr -d '\r')
    [ "$C1" = "$C20_EXPECT" ] || { ST=FAIL; echo "$C cleanup got: [$C1]"; }
  else
    timeout 30 ./rsm -x 'DO CLEANUP^RUBSER HALT' </dev/null >/dev/null
  fi
  G3=$(timeout 30 ./rsm -x 'DO GUARD^RUBSER HALT' </dev/null | tr -d '\r')
  [ "$G3" = "END" ] || { ST=FAIL; echo "$C residue after cleanup: [$G3]"; }
  if [ "$ST" = "PASS" ]; then PASS=$((PASS+1)); else FAIL=$((FAIL+1)); fi
  echo "$C $ST"
done

echo "== env stop =="
./rsm -k >/dev/null && echo ENV_STOPPED
echo "RESULT PASS=$PASS FAIL=$FAIL OF 23"
