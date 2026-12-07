#!/bin/bash
# Rubicon instrument run: RUBSER vs the hand-authored expected bytes
# (A3 v1.0, docs/a3-serialization-runner.md). One-shot: restarts the
# env, loads RUBSER + IN01..IN22, cycles GUARD/setup/SERIALIZE/CLEANUP,
# reports PASS/FAIL + sha256s, stops the env.
set -u
cd "$HOME/rsm-main" || exit 1
export RSM_DBFILE="$HOME/rubicon-corpus/corpus.dat"
CS="$HOME/rubicon-corpus"

echo "== input pins =="
sha256sum "$CS/rubser.rsm" "$CS/instrument.rsm"

echo "== env (re)start =="
./rsm -k >/dev/null 2>&1 || true
./rsm -j 4 -g 64 -r 16 >/dev/null || { echo ENV_START_FAILED; exit 1; }
echo ENV_STARTED

echo "== load RUBSER + instrument =="
./rsm -x "open 1:(\"$CS/rubser.rsm\":\"read\") use 1 read code xecute code"
./rsm -x "open 1:(\"$CS/instrument.rsm\":\"read\") use 1 read code xecute code"

# expected serial sha256 (hand-authored expected bytes; corpus/instrument/expected-bytes.md)
declare -A ESHA=(
 [IN01]=8d109c0c834724e126dfb29b8c45f209940a320f55491ffcdff2b9566b1686af
 [IN02]=e0ab22c102631e92420751aad0bab9e7178bb13a7695b6d6e49bbdda0c0f6a70
 [IN03]=3acea506c592652f22df04f0d61dec3f6ed08618d48a590fc75d0dc7b5ec6e3e
 [IN04]=ed8bd2c1acac30ab2070fd046f971abc636ca31404439f6c76825cfda6f81acd
 [IN05]=6ff6d51e1d3446e2ef0410a02dff03f24ebc58950122139759531bec410b78ae
 [IN06]=7db1f19a6d125088276d7f75ed4b358e837e549ac300e280c8e034bacc34b94c
 [IN07]=39030c5709b881d13a05a3d3baae2941e931b287a26e02303b61b5bb2a1f54bb
 [IN08]=19b8878d03a9602f3aba24ec17aabe7d4bce77628fe18437f358afeacdbdcc77
 [IN09]=6b5e062390589efdf20405c4bd681d35fe8be96e9fa929b2aea9c68dbe3bdc06
 [IN10]=6c10a126364cd20e8b2f5f869a3d90f29a1d63cb7e16490b8013e06705d359bc
 [IN11]=d1afaf4df3dca0bab29e90c4543d9b77d2fdd6c729e54ea3f428dafe4a65c356
 [IN12]=7e46208301872b9ba38dc1204ea192afcfe045f8ce916fd8d5fdf47ba5495ca5
 [IN13]=e76ed1a5b8fc2bd1385552b068e20ee5ea7f748173d7f4c202ec820853548d5b
 [IN14]=d7237fa6d1f11ce4dac9e24b37cb3a680e6683bcf04973f3bfdf8dd34bc38cd3
 [IN15]=12f0256ff01a24b7c8aa1f51fea77acd52386cc9a13cd0f4fa0153a87f78e562
 [IN16]=5692eb61f878af35fd0b10a6ebcfec0973e2acdfefdf11ad50ea254106a8987e
 [IN17]=023ed9b465b594c1b047da555250b6b6517d83f343cefd4674dae667c646c666
 [IN18]=23a400e49eccaafc2e23e9a4f310276e7b486bfab423f91b597ac689abdcb09f
 [IN19]=23a400e49eccaafc2e23e9a4f310276e7b486bfab423f91b597ac689abdcb09f
 [IN20]=912417b23f4a5ffe981fa0c678fa533987c732a51a646fb0a3e6391e709a7e89
 [IN21]=5444d39861d07999c1dc3941d107340c6149f7ce71ec129fb8d0b82f995e9f61
 [IN22]=0b538a026b3c2df0658f9c9b7f1852740a3be71ce1d4bf53e121d64d8f715519
)
G19_EXPECT=$'A\nAA\nB\nZ'
C20_EXPECT=$'KILLED 3\nEND'

PASS=0; FAIL=0
for C in IN01 IN02 IN03 IN04 IN05 IN06 IN07 IN08 IN09 IN10 IN11 IN12 IN13 \
         IN14 IN15 IN16 IN17 IN18 IN19 IN20 IN21 IN22; do
  ST=PASS
  G1=$(./rsm -x 'DO GUARD^RUBSER HALT')
  [ "$G1" = "END" ] || { ST=FAIL; echo "$C pre-guard not END: [$G1]"; }
  ./rsm -x 'DO ^'"$C"' HALT' >/dev/null || { ST=FAIL; echo "$C setup error"; }
  ./rsm -x 'DO SERIALIZE^RUBSER HALT'
  GOT=$(sha256sum "$CS/rubicon-serial.dat" | cut -d' ' -f1)
  [ "$GOT" = "${ESHA[$C]}" ] || { ST=FAIL; echo "$C serial sha got=$GOT want=${ESHA[$C]}"; }
  if [ "$C" = "IN19" ]; then
    G2=$(./rsm -x 'DO GUARD^RUBSER HALT')
    [ "$G2" = "$G19_EXPECT" ] || { ST=FAIL; echo "$C guard listing got: [$G2]"; }
  fi
  if [ "$C" = "IN20" ]; then
    C1=$(./rsm -x 'DO CLEANUP^RUBSER HALT')
    [ "$C1" = "$C20_EXPECT" ] || { ST=FAIL; echo "$C cleanup got: [$C1]"; }
  else
    ./rsm -x 'DO CLEANUP^RUBSER HALT' >/dev/null
  fi
  G3=$(./rsm -x 'DO GUARD^RUBSER HALT')
  [ "$G3" = "END" ] || { ST=FAIL; echo "$C residue after cleanup: [$G3]"; }
  if [ "$ST" = "PASS" ]; then PASS=$((PASS+1)); else FAIL=$((FAIL+1)); fi
  echo "$C $ST"
done

echo "== env stop =="
./rsm -k >/dev/null && echo ENV_STOPPED
echo "RESULT PASS=$PASS FAIL=$FAIL OF 22"
