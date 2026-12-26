<p align="center"><img src="assets/profile.jpg" width="240" alt="omega-atsp emblem" /></p>

# omega-atsp

**Loop 3 Permissionless Scoreboards: Autonomously Invented Exact Asymmetric Traveling Salesman Problem (ATSP) Solver & Public TSPLIB95 Suite in 100% Pure Seeded Omega (`OM-2`)**

> **Zero-Ask Open-Source Pledge:** Nothing for sale, no login, no email wall, no waitlist, no telemetry, no trackers, no C/GCC/Python/floating-point dependencies in the solver or verifier. Verify every tour, checksum, and Lean 4 theorem offline on your own machine in seconds.

---

## Machine-Native Habitat & Loop 3 Positioning (Permissionless Scoreboards, Not Gatekeepers)

`omega-atsp` is the exact combinatorial optimization scoreboard engine inside the **Machine-Native Habitat & Closed-Loop Compounding** stack — an AlphaZero-style deterministic self-play environment for AI agents on bare silicon.

- **Loop 3 (Permissionless Scoreboards, Not Gatekeepers):** Zero cold-outreach pitches to skeptical maintainers and zero waiting in line for journal peer review. External credibility comes strictly from self-verifying, permissionless exact optima on canonical public optimization leaderboards (TSPLIB95 / ATSP) and reproducible single-command offline verification challenges (`sh verify.sh`).
- **Non-Negotiable Epistemic Floor:** `0 sorry`, `0 native_decide`, `-DwarningAsError=true`, mandatory load-bearing negative controls and mutation kills (`40/40` Lean 4 `neg_ctrl_*` + `3/3` broken-tour tamper kills per instance), multi-node bit-exact MacBook ARM64 == DGX Spark AArch64 parity, `gpu_verdict: NOT_RUN` (`CPU_ONLY`), and explicit `OUT_OF_RANGE` / `BUDGET_EXHAUSTED` / `NOT_QUALIFIED` boundaries.

## What This Unlocks

Real-world delivery routing, wafer-fab tool scheduling, warehouse picking, and drone flight planning are **asymmetric**: driving uphill, taking one-way streets, or switching a chip-etching recipe from state A to state B costs something completely different from going in reverse. Finding the **provably shortest** closed route through $n$ stops — not just a "good guess," but a mathematically certified global optimum — is the **Asymmetric Traveling Salesman Problem (ATSP)**.

Think of conventional branch-and-bound ATSP solvers like a dispatcher checking thousands of dead-end detour maps one road at a time. **`omega-atsp`** embeds an autonomously discovered, formally verified **22-bit five-operator graph refuter (`v20_star`)** and **Tour-First Guided Primal** (`A6-ATSP64-Root` & `A6-ATSP64-Adaptive`) inside a standalone, sub-600 KiB pure-Omega native executable:
- Before exploring a branch, it asks: *"Does any closed loop even exist among the roads cheap enough to beat our current best route?"*
- On real public **TSPLIB95** delivery and scheduling instances up to 56 cities, it cuts search nodes by up to **`48.3×`** (`ftv35`: `5,456 -> 113` nodes) and **`43.1×`** (`ftv44`: `5,512 -> 128` nodes), solving **`br17`**, **`ftv47`**, and **`ftv55`** (`n = 56`) to **100% provable exact optimality in under 0.6 seconds** where baseline Carpaneto–Toth (`A0-CT`) times out.
- Every single emitted tour is checked edge-by-edge by a zero-trust pure-OM-2 verifier (`src/tsplib_verify.om`) directly against the unmodified TSPLIB95 distance matrix, with mandatory 1-edge swap, duplicate-vertex, and off-by-1 negative controls.

---

## Public TSPLIB95 Head-to-Head Benchmark (`MacBook Apple Silicon` & `DGX Spark Grace`)

Measured with the unmodified frozen Paper #372 solver (`src/v29_atsp64_solver.om`, `AT_EXACT_OP_CAP = 50,000,000`, `MAX_N = 64`; **bit-exact MacBook == DGX Spark SHA-256 parity** `e9b54eb6edce89d2ed980c4d3f9ae7d27ab3497b84f28571a61ae51f1ef8e5c1`):

| TSPLIB95 Instance | Cities ($n$) | Proven OPT | `A0-CT` Baseline (Nodes / Mac ms / Spark ms) | `A3-adaptive` (Nodes / Mac ms / Spark ms) | **`A6-ATSP64-Root`** (OPT / Nodes / Mac ms / Spark ms) | **`A6-ATSP64-Adaptive`** (OPT / Nodes / `v20p` / Mac ms / Spark ms) | Zero-Trust Verify + `3/3` Tamper |
|---|---:|---:|---|---|---|---|---|
| `br17` | 17 | **39** | FAIL (`112,471` / `724.7` / `1064.7`) | **39** (`26,691` / `411.9` / `489.1`) | **39** (`26,691` / `423.7` / `556.5`) | **39** (`8,182` / `499` / `511.4` / `584.0`) | **PASS** (`3/3`) |
| `ftv33` | 34 | **1286** | **1286** (`12,637` / `469.5` / `652.7`) | **1286** (`1,779` / `177.2` / `240.5`) | **1286** (`1,181` / `131.6` / `351.5`) | **1286** (`1,120` / `19` / `231.4` / `286.2`) | **PASS** (`3/3`) |
| `ftv35` | 36 | **1473** | **1473** (`5,456` / `230.6` / `291.5`) | **1473** (`583` / `68.6` / `86.0`) | **1473** (`155` / `42.2` / `228.5`) | **1473** (`113` / `8` / `102.8` / `233.1`) | **PASS** (`3/3`) |
| `ftv38` | 39 | **1530** | **1530** (`2,836` / `163.1` / `184.8`) | **1530** (`452` / `58.3` / `72.5`) | **1530** (`185` / `39.7` / `91.5`) | **1530** (`134` / `14` / `106.8` / `90.4`) | **PASS** (`3/3`) |
| `ftv44` | 45 | **1613** | **1613** (`5,512` / `306.4` / `434.4`) | **1613** (`912` / `116.7` / `148.0`) | **1613** (`454` / `81.1` / `97.4`) | **1613** (`128` / `5` / `86.4` / `115.3`) | **PASS** (`3/3`) |
| `ftv47` | 48 | **1776** | FAIL (`8,111` / `610.8` / `838.9`) | **1776** (`2,124` / `307.5` / `324.2`) | **1776** (`947` / `163.1` / `136.7`) | **1776** (`437` / `22` / `239.1` / `318.2`) | **PASS** (`3/3`) |
| `ftv55` | 56 | **1608** | FAIL (`6,172` / `569.9` / `816.4`) | FAIL (`3,902` / `527.2` / `432.7`) | **1608** (`2,004` / `357.8` / `513.7`) | **1608** (`1,681` / `48` / `545.3` / `872.9`) | **PASS** (`3/3`) |
| `ft53` *(500M cap)* | 53 | **6905** | CAP@50M | CAP@50M | **6905** (`3,655` nd / `910.5 ms` Mac) | **6905** (`3,497` nd / `52` `v20p` / `1273.9 ms`) | **PASS** (`3/3`) |
| `p43` | 43 | 5620 | CAP (`ub0=5684`) | CAP (`ub0=5684`) | CAP (`ub0=5624`, `lb0=148`) | CAP (`ub0=5624`, `159` `v20p`) | `BUDGET_EXHAUSTED` |
| `ry48p` | 48 | 14422 | CAP (`ub0=15575`) | CAP (`ub0=15575`) | CAP (`ub0=14859`, `lb0=12517`) | CAP (`ub0=14859`, `170` `v20p`) | `BUDGET_EXHAUSTED` |
| `ftv64` / `ft70` | 65 / 70 | 1839 / 38673 | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `OUT_OF_RANGE` (`MAX_N = 64`) | `OUT_OF_RANGE` (`MAX_N = 64`) | Archived `.atsp` |

*Note on zero-weight TSPLIB arcs (`br17`, `p43`):* `src/tsplib_verify.om --convert-shift1` shifts every off-diagonal arc by `+1` (which shifts every Hamiltonian cycle's length by exactly `+n`, preserving optimality bijectively) and then verifies the emitted tour directly against the **unmodified** TSPLIB95 matrix.

---

## Verify It Yourself Today (1-Command Quickstart)

Prerequisites: Pure-Omega compiler [`omc`](https://interplane.io/drakestapleton/omega-mv) and [`omega-inspector`](https://github.com/drakestapleton/omega-inspector) (on Apple Silicon macOS via Homebrew: `brew tap drakestapleton/omega https://interplane.io/drakestapleton/homebrew-omega.git && brew install omc omega-inspector`).

```sh
sh verify.sh
```

`verify.sh` performs 6 end-to-end checks in ~4 seconds with zero C, zero GCC, and zero Python:
1. Static hazard scan (`omega-inspector scan --strict`) on `src/v29_atsp64_solver.om` and `src/tsplib_verify.om` (`2/2 CLEAN`).
2. Native pure-OM-2 compilation (Apple Silicon `a64macos` with ad-hoc `codesign -s - -f`, or Linux AArch64 static ELF).
3. Built-in 15-landmark `--self-test` (including `4/4` exact `n = 64` 1-node zero-branching root optimality proofs).
4. Live pure-OM-2 solve + zero-trust tour verification + `3/3` broken-tour negative controls (1-edge swap, duplicate vertex, forged `opt - 1`) across all 7 frozen-budget TSPLIB95 instances (`br17`, `ftv33`, `ftv35`, `ftv38`, `ftv44`, `ftv47`, `ftv55`).
5. Verification of the 672-byte `OMSC01` proof capsule (`paper/sixteen_hour_omega_turing_capstone.omp`) + 1-bit tamper rejection (`rc = 61`).
6. Full repository SHA-256 manifest verification (`shasum -a 256 -c docs/evidence/SHA256SUMS.txt`).

Optional formal kernel check (standalone zero-Mathlib Lean 4, `0 sorry`, `0 native_decide`, standard core axioms only):
```sh
lean proofs/SixteenHourOmegaTuringCapstoneLaw.lean
lean proofs/ExactMinSumAtsp48Law.lean
```

---

## What Is NOT Built / Honest Scope Boundaries

- **Bitmask Vertex Ceiling (`MAX_N = 64`):** `src/v29_atsp64_solver.om` uses 64-bit bit-parallel neighborhood operations (`u64`), so instances with $n > 64$ (such as `ftv64` at $n = 65$ and `ft70` at $n = 70$) are currently out of range (`OUT_OF_RANGE_N_GT_64`). Both `.atsp` files are archived in `benchmarks/tsplib/` as targets for future `u128` lifting.
- **Large Assignment-Problem Gap Instances (`p43`, `ry48p`):** Pure AP-based branch-and-bound without cutting planes (DFJ subtour-elimination LP / polyhedral cuts) hits its `50M` and `500M` op caps on `p43` (AP lower bound `148` vs optimum `5620`, though our guided primal already reaches `5624`, within `0.07%` of optimal) and `ry48p` (`lb0 = 12517` vs `14422`).
- **Scope:** All claims are scoped strictly to the archived pure-OM-2 sources, TSPLIB95 receipts in `docs/evidence/TSPLIB_RECEIPT.md`, 672-byte `OMSC01` capsule, and standalone Lean 4 proofs (`274` combined theorems across both `.lean` files, `40/40` broken-model negative controls refuted).

---

## Primary Publications & Provenance

| Artifact | Identifier / Path | Verification |
|---|---|---|
| **Capstone Paper #372 (Zenodo)** | [10.5281/zenodo.24860366](https://zenodo.org/records/24860366) | 158 Lean 4 theorems, 22 `neg_ctrl_*`, 3-node bit-exact `OMSC01` capsule |
| **Pure-OM-2 Exact ATSP Engine** | `src/v29_atsp64_solver.om` | `omega-inspector --strict CLEAN`, `MAX_N = 64`, bit-exact MacBook == Spark |
| **Pure-OM-2 TSPLIB Verifier** | `src/tsplib_verify.om` | `omega-inspector --strict CLEAN`, `3/3` tamper controls per instance |
| **Lean 4 Formal Proofs** | `proofs/SixteenHourOmegaTuringCapstoneLaw.lean`, `proofs/ExactMinSumAtsp48Law.lean` | `sorry_count: 0`, `native_decide_count: 0`, axioms: [propext, Classical.choice, Quot.sound], `40/40` `neg_ctrl_*` refuted |
| **Full Receipts & Checksums** | `docs/evidence/TSPLIB_RECEIPT.md`, `docs/evidence/SHA256SUMS.txt` | `omega-receipt-lint check` `ok: true` |

## License & Author

- **Author:** M. Drake Stapleton (ORCID [0009-0002-6890-7111](https://orcid.org/0009-0002-6890-7111))
- **License:** [MIT License](LICENSE) for first-party software and bundled docs (see [LICENSE](LICENSE) and [NOTICE](NOTICE)). Other items retain their original terms.
