# `omega-atsp` Verification & Public TSPLIB95 Receipt

**Date:** 2026-12-07
**Hardware Scope:** CPU-ONLY — Apple Silicon MacBook (`a64macos`, 8 cores) + NVIDIA DGX Spark (`spark-b87b`, Grace `aarch64`, 20 cores).
**Primary Capstone Paper:** Zenodo DOI [`10.5281/zenodo.24860366`](https://zenodo.org/records/24860366) (*Sixteen Hours of Pure-Omega Turing Discovery: From 5-Town Road Networks to 64-Vertex Classical Giants, Hypohamiltonian Digraphs, and Exact Bottleneck & Min-Sum ATSP*).

## 1. Pure-OM-2 Static Audit (`omega-inspector scan --strict --json`)

| Source File | Verdict | `rc` | Functions | `max_regs` | `reg_over` | `unbounded_while` | `call_cycles` | SHA-256 |
|---|---|---:|---:|---:|---:|---:|---:|---|
| `src/v29_atsp64_solver.om` | `CLEAN` | `0` | `256` | `15` | `0` | `0` | `0` | `cad1504cab61ec1e11d961f1f97a1b209498360089124ce48d5c5dc2541e1820` |
| `src/tsplib_verify.om` | `CLEAN` | `0` | `18` | `13` | `0` | `0` | `0` | Verified in `SHA256SUMS.txt` |

## 2. Formal Lean 4 Soundness Proofs (Zero Mathlib)

- **Files:** `proofs/SixteenHourOmegaTuringCapstoneLaw.lean` (`158` theorems, `22` `neg_ctrl_*`) and `proofs/ExactMinSumAtsp48Law.lean` (`116` theorems, `18` `neg_ctrl_*`), verified under Lean `4.36.0` (`docs/evidence/atsp_capstone_lean436.txt`, `docs/evidence/atsp_minsum_lean436.txt`, `rc = 0`).
- sorry_count: 0
- native_decide_count: 0
- axioms: [propext, Classical.choice, Quot.sound]
- broken_model_controls: 40/40 refuted (`22/22` in `SixteenHourOmegaTuringCapstoneLaw.lean` + `18/18` in `ExactMinSumAtsp48Law.lean`, all `REFUTED_AS_EXPECTED`, proving non-vacuity of reduced-cost `v20_star` pruning, Tour-First gate, and Edmonds/DFJ impossibility walls).

## 3. Public TSPLIB95 Exact Head-to-Head Results (Frozen `AT_EXACT_OP_CAP = 50,000,000`)

All 40 solver runs (`4` modes × `10` instances with $n \le 64$) plus `7/7` exact tour verifications and `21/21` (`3/3` × `7`) broken-tour negative controls produced **100% bit-exact identical output** on MacBook Apple Silicon (`a64macos`) and NVIDIA DGX Spark Grace (`aarch64`):
- **Bit-exact SHA-256 (`tsplib_pure_om_mac.txt == tsplib_pure_om_spark.txt`):** `e9b54eb6edce89d2ed980c4d3f9ae7d27ab3497b84f28571a61ae51f1ef8e5c1`
- **Extended `500M`-op check (`tsplib_ft53_500m.txt`):** `ft53` ($n=53$) closes to exact optimum `6905` in `910.5 ms` (`3,655` nodes, `61,821,435` ops) with `TSPLIB_VERIFY PASS` and `3/3` negative controls caught (`swap_cost=7137`).

| Instance | $n$ | Known OPT | `A0-CT` (Nodes / Mac ms / Spark ms) | `A3-adaptive` (Nodes / Mac ms / Spark ms) | **`A6-ATSP64-Root`** (OPT / Nodes / Mac ms / Spark ms) | **`A6-ATSP64-Adaptive`** (OPT / Nodes / `v20p` / Mac ms / Spark ms) | Pure-OM-2 Verify + Neg-Ctrl |
|---|---:|---:|---|---|---|---|---|
| `br17` (`+1` shift) | 17 | **39** | FAIL (`112,471` / `724.7` / `1064.7`) | **39** (`26,691` / `411.9` / `489.1`) | **39** (`26,691` / `423.7` / `556.5`) | **39** (`8,182` / `499` / `511.4` / `584.0`) | `PASS` (`swap=49`, `3/3`) |
| `ftv33` | 34 | **1286** | **1286** (`12,637` / `469.5` / `652.7`) | **1286** (`1,779` / `177.2` / `240.5`) | **1286** (`1,181` / `131.6` / `351.5`) | **1286** (`1,120` / `19` / `231.4` / `286.2`) | `PASS` (`swap=1364`, `3/3`) |
| `ftv35` | 36 | **1473** | **1473** (`5,456` / `230.6` / `291.5`) | **1473** (`583` / `68.6` / `86.0`) | **1473** (`155` / `42.2` / `228.5`) | **1473** (`113` / `8` / `102.8` / `233.1`) | `PASS` (`swap=1499`, `3/3`) |
| `ftv38` | 39 | **1530** | **1530** (`2,836` / `163.1` / `184.8`) | **1530** (`452` / `58.3` / `72.5`) | **1530** (`185` / `39.7` / `91.5`) | **1530** (`134` / `14` / `106.8` / `90.4`) | `PASS` (`swap=1608`, `3/3`) |
| `p43` (`+1` shift) | 43 | 5620 | CAP (`5,528`, `ub0=5684`) | CAP (`7,244`, `ub0=5684`) | CAP (`5,699`, `ub0=5624`) | CAP (`3,268` / `159`, `ub0=5624`) | `BUDGET_EXHAUSTED` (`lb0=148`) |
| `ftv44` | 45 | **1613** | **1613** (`5,512` / `306.4` / `434.4`) | **1613** (`912` / `116.7` / `148.0`) | **1613** (`454` / `81.1` / `97.4`) | **1613** (`128` / `5` / `86.4` / `115.3`) | `PASS` (`swap=1693`, `3/3`) |
| `ftv47` | 48 | **1776** | FAIL (`8,111` / `610.8` / `838.9`) | **1776** (`2,124` / `307.5` / `324.2`) | **1776** (`947` / `163.1` / `136.7`) | **1776** (`437` / `22` / `239.1` / `318.2`) | `PASS` (`swap=1922`, `3/3`) |
| `ry48p` | 48 | 14422 | CAP (`7,545`, `ub0=15575`) | CAP (`4,037`, `ub0=15575`) | CAP (`3,949`, `ub0=14859`) | CAP (`2,549` / `170`, `ub0=14859`) | `BUDGET_EXHAUSTED` (`lb0=12517`) |
| `ft53` | 53 | **6905** | CAP (`4,187`) | CAP (`3,205`) | CAP@50M (**6905** @500M: `3,655` nd, `910.5 ms`) | CAP@50M (**6905** @500M: `3,497` nd, `52` `v20p`, `1273.9 ms`) | `PASS @500M` (`swap=7137`, `3/3`) |
| `ftv55` | 56 | **1608** | FAIL (`6,172` / `569.9` / `816.4`) | FAIL (`3,902` / `527.2` / `432.7`) | **1608** (`2,004` / `357.8` / `513.7`) | **1608** (`1,681` / `48` / `545.3` / `872.9`) | `PASS` (`swap=1681`, `3/3`) |
| `ftv64` | 65 | 1839 | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `n > 64` (archived `.atsp`) |
| `ft70` | 70 | 38673 | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `OUT_OF_RANGE` | `n > 64` (archived `.atsp`) |

## 4. 672-Byte `OMSC01` Proof Capsule

- `paper/sixteen_hour_omega_turing_capstone.omp`: `omega-inspector verify-capsule` returns `rc = 0 PASS` (`omh08_x0 = 0x33f016850089e987`, `root_digest = 0xf1878a191e8f71d4`); 1-bit tamper rejected fail-closed (`rc = 61`).
