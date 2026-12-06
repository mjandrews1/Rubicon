# RSM oracle build recipe — fleet node (T-4 handoff)

Run this on the Ubuntu fleet node you designate as the oracle
build machine, and report the marked outputs back to the chat.
The recipe pins the build to the EXACT subject source (do not
use `git clone` HEAD; use the verified tarball/commit).

## Prerequisites (Ubuntu Server)

    sudo apt-get update && sudo apt-get install -y gcc make libcrypt-dev

## Build

    # Obtain the source at the pinned commit. Option A: copy the
    # already-extracted tree from the Mac:
    #   ~/Projects/mumps-research/rsm-v1.83.1/   (complete v1.83.1 source)
    # Option B: from ~/Downloads/rsm-main.tar.gz (verified: main HEAD
    # == tag v1.83.1 commit ad679d0e9d82558daa930d87d35ca36833b7dff6):
    tar xzf rsm-main.tar.gz && cd rsm-main

    # Default release build, EXACTLY the project's documented toolchain
    # (GNUmakefile defaults: CC=gcc, -std=c11 -fsigned-char -fwrapv,
    # CPPFLAGS -Iinclude -D_FILE_OFFSET_BITS=64 -D_DEFAULT_SOURCE,
    # LDLIBS -lcrypt -lm). Do NOT pass dbver or extra flags.
    make -f GNUmakefile          # produces ./rsm

## Report back (the four pins + oracle sha)

    gcc --version | head -1                       # [1] exact gcc version
    uname -a                                       # [2] build host kernel
    sha256sum rsm                                  # [4] oracle binary sha256

    # [3] exact command line (CORRECTED 2026-12-06): `make -n | grep gcc`
    # prints NOTHING once the build is complete (everything up to date);
    # the executed compile/link lines live in oracle-build.log - the log
    # IS the pin. Record its sha256 alongside [4]:
    sha256sum oracle-build.log

    # Smoke test (CORRECTED 2026-12-06): M commands execute via -x, NOT
    # -e (-e names the initial UCI environment in start mode; --version
    # is not a flag; -V is the short version string). Executing M code
    # requires a database volume and a started environment:
    export RSM_DBFILE=~/rsm-main/rubicon-oracle.dat
    ./rsm -v RUBICON -b 4 -s 1000 -e MGR          # one-time volume create
    ./rsm -j 4 -g 64 -r 16                        # init + start environment
    ./rsm -x 'W "T4",! HALT'                      # expect: T4
    ./rsm -k                                      # shut down environment

Report [1]-[4] in the chat; they become the R-PR4 pin entry in
the register and prereg §5, recorded verbatim.

## Notes

- RECIPE CORRECTION 2026-12-06 (build day): the original smoke line
  used `-e` and `--version`, both wrong — the built binary's own help
  (pasted from the build host) shows `-x` executes M commands and
  `-V` prints the short version. The first build attempt's smoke step
  therefore printed the help menu instead of running M code; corrected
  above; the oracle build report register entry records the fix.

- -fwrapv is load-bearing: it makes signed overflow WRAP (defined)
  in the oracle. The Ruby render must match that defined behavior
  (render policy; prereg §5).
- The built ./rsm is the SOLE oracle for all corpus expected
  outputs. Archive the binary and its sha256 in the register;
  if the node is rebuilt, the sha256 must be reproduced before
  corpus generation continues (deviation entry otherwise).
- Keep the build log: append `2>&1 | tee oracle-build.log` to the
  make command and commit oracle-build.log to the register repo.
