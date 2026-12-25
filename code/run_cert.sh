#!/usr/bin/env bash
# Builds the certificate at -O0 and -O2, runs its eight parts on at most 2 threads, compares the
# outputs byte for byte, and audits the binaries. About five minutes.
set -euo pipefail
cd "$(dirname "$0")"; mkdir -p build ../results
F="-std=c99 -Wall -Wextra -Werror -ffp-contract=off -frounding-math -fno-fast-math -mno-fma -fno-builtin"
for o in 0 2; do gcc -O$o $F cert_all_channels.c -o build/cert_O$o; done
for o in 2 0; do for p in 0 1 2 3 4 5 6 7; do echo "$o $p"; done; done |
  xargs -P 2 -L 1 bash -c './build/cert_O$0 $1 > build/out_O$0_$1.txt'
for o in 0 2; do cat build/out_O${o}_{0,1,2,3,4,5,6,7}.txt > build/cert_O$o.txt
  [ "$(grep -c '^PART PASSED$' build/cert_O$o.txt)" = 8 ]; done
if grep -q ABORT build/cert_O?.txt; then exit 1; fi
cmp build/cert_O0.txt build/cert_O2.txt
cp build/cert_O2.txt ../results/cert_all_channels.txt
{ for o in 0 2; do b=build/cert_O$o; objdump -d --no-show-raw-insn $b > build/d_O$o.txt
    c() { grep -cE "$1" build/d_O$o.txt || true; }
    echo "cert_O$o: FMA $(c '\bvfn?m(add|sub)'), sqrt $(c '\bv?sqrt[sp][sd]'), x87 $(c '\sf(ld|st|add|mul|div|sub|sqrt|ild|ist)[a-z]*\s'), SSE floating arithmetic $(c '\bv?(add|sub|mul|div)[sp][sd]\b')"
    echo "cert_O$o undefined symbols: $(nm -u $b | awk '{print $NF}' | sort | tr '\n' ' ')"
  done
  echo "O0 and O2 outputs: identical"; } > ../results/binary_audit.txt
{ gcc --version | head -1; echo "flags: $F"; } > ../results/build_record.txt
(cd .. && sha256sum code/cert_all_channels.c results/cert_all_channels.txt > results/SHA256SUMS)
cat ../results/binary_audit.txt; echo "CERTIFICATE PASSED"
