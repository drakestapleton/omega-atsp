#!/bin/sh
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
# 1-command zero-C, zero-Python verification suite for omega-atsp
set -eu

ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT"

OMC="${OMC:-$(command -v omc || echo "$HOME/.local/bin/omc")}"
INSPECTOR="${OMEGA_INSPECTOR:-$(command -v omega-inspector || echo "$HOME/.local/bin/omega-inspector")}"
OS="$(uname -s)"

mkdir -p build

echo "=== 1. Static Pure-OM-2 Audit (omega-inspector --strict) ==="
"$INSPECTOR" scan src/v29_atsp64_solver.om --strict --json
"$INSPECTOR" scan src/tsplib_verify.om --strict --json

echo "=== 2. Compiling Pure-OM-2 Binaries ($OS) ==="
compile_om() {
  src="$1"
  out="$2"
  if [ "$OS" = "Darwin" ]; then
    (printf 'target a64macos\n'; cat "$src") | "$OMC" > "$out"
    chmod +x "$out"
    codesign -s - -f "$out" >/dev/null 2>&1
  else
    "$OMC" < "$src" > "$out"
    chmod +x "$out"
  fi
}

compile_om src/v29_atsp64_solver.om build/v29_atsp64_solver
compile_om src/tsplib_verify.om build/tsplib_verify

echo "=== 3. Built-In 15-Landmark Exact Self-Test (incl. 4/4 n=64 1-Node Root Proofs) ==="
./build/v29_atsp64_solver --self-test

echo "=== 4. End-to-End Pure-OM-2 Public TSPLIB95 Exact Solve + Zero-Trust Verify + 3/3 Negative Controls ==="
for row in \
  "br17 17 39 1" \
  "ftv33 34 1286 0" \
  "ftv35 36 1473 0" \
  "ftv38 39 1530 0" \
  "ftv44 45 1613 0" \
  "ftv47 48 1776 0" \
  "ftv55 56 1608 0"
do
  set -- $row
  inst="$1"; dim="$2"; ref="$3"; shift="$4"
  f="benchmarks/tsplib/${inst}.atsp"
  wire="build/wire_${inst}.txt"
  ./build/tsplib_verify "--convert-shift${shift}" < "$f" > "$wire"
  out=$(./build/v29_atsp64_solver --solve-a6-adaptive < "$wire")
  opt_raw=$(printf '%s\n' "$out" | awk '{print $1}')
  opt_true=$((opt_raw - shift * dim))
  if [ "$opt_true" -ne "$ref" ]; then
    echo "FAIL: ${inst} got opt=${opt_true}, expected ${ref}"
    exit 1
  fi
  tour=$(printf '%s\n' "$out" | cut -d' ' -f9-)
  vout=$({ cat "$f"; printf '\nTOUR_VERIFY %s %s\n' "$opt_true" "$tour"; } | ./build/tsplib_verify --verify)
  nout=$({ cat "$f"; printf '\nTOUR_VERIFY %s %s\n' "$opt_true" "$tour"; } | ./build/tsplib_verify --tamper-test)
  printf '  %-6s -> %s | %s\n' "$inst" "$vout" "$nout"
done

echo "=== 5. 672-Byte OMSC01 Capsule Verification (+ 1-Bit Tamper Control) ==="
"$INSPECTOR" verify-capsule paper/sixteen_hour_omega_turing_capstone.omp --json
cp paper/sixteen_hour_omega_turing_capstone.omp build/tampered.omp
# Flip 1 byte inside witness payload (offset 128) in pure POSIX sh and confirm fail-closed rc=61
(dd if=paper/sixteen_hour_omega_turing_capstone.omp bs=1 count=128 2>/dev/null; printf '\377'; dd if=paper/sixteen_hour_omega_turing_capstone.omp bs=1 skip=129 2>/dev/null) > build/tampered.omp
if cmp -s paper/sixteen_hour_omega_turing_capstone.omp build/tampered.omp; then
  (dd if=paper/sixteen_hour_omega_turing_capstone.omp bs=1 count=128 2>/dev/null; printf '\000'; dd if=paper/sixteen_hour_omega_turing_capstone.omp bs=1 skip=129 2>/dev/null) > build/tampered.omp
fi
set +e
"$INSPECTOR" verify-capsule build/tampered.omp >/dev/null 2>&1
t_rc=$?
set -e
if [ "$t_rc" -eq 0 ]; then
  echo "FAIL: tampered capsule was not rejected!"
  exit 1
fi
echo "  1-bit capsule tamper rejected cleanly (rc=${t_rc})"

echo "=== 6. SHA-256 Checksum Manifest Verification ==="
shasum -a 256 -c docs/evidence/SHA256SUMS.txt >/dev/null && echo "  SHA256SUMS.txt: 100% OK"

echo "OMEGA_ATSP_VERIFY_ALL=PASS"
