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
    make -f GNUmakefile -n 2>/dev/null | grep -m1 'gcc'   # [3] exact command line
    sha256sum rsm                                  # [4] oracle binary sha256
    ./rsm -e 'W "T4",! HALT' 2>/dev/null || ./rsm --version   # smoke test

Report [1]-[4] in the chat; they become the R-PR4 pin entry in
the register and prereg §5, recorded verbatim.

## Notes

- -fwrapv is load-bearing: it makes signed overflow WRAP (defined)
  in the oracle. The Ruby render must match that defined behavior
  (render policy; prereg §5).
- The built ./rsm is the SOLE oracle for all corpus expected
  outputs. Archive the binary and its sha256 in the register;
  if the node is rebuilt, the sha256 must be reproduced before
  corpus generation continues (deviation entry otherwise).
- Keep the build log: append `2>&1 | tee oracle-build.log` to the
  make command and commit oracle-build.log to the register repo.
