# Formal Math Archive

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![Lean 4](https://img.shields.io/badge/Lean-v4.37.1-purple.svg)](lean-toolchain)
[![Problems Tracked](https://img.shields.io/badge/Problems_Tracked-19-brightgreen.svg)](catalog/problems.json)
[![Complete Dossiers](https://img.shields.io/badge/Complete_Dossiers-10%2F19-informational.svg)](#problem-status-tracker)

An open, standalone library and verification archive of landmark problems and proofs across **Mathematics**, **Theoretical Computer Science**, **Mathematical Physics**, and the **Mathematical Sciences**—with a dedicated focus on both classical milestones and the historic wave of AI-assisted breakthroughs.

For every problem in the archive, we aim to collect and maintain:
1. **Historical Context** — origins, partial milestones, dead ends, and breakthroughs.
2. **Intuitive & Technical Explanation** — what the problem says and why it matters.
3. **Human-Readable Proof (or Counterexample / Barrier Analysis)** — self-contained exposition, proof architecture, and key lemmas.
4. **Lean 4 Formalization & Verification** — machine-checked statements, foundational lemmas, and full `sorry`-free proofs verified in CI using only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

Maintained by **Rajath Gadagkar**. Community contributions are warmly welcome—see [CONTRIBUTING.md](CONTRIBUTING.md).

---

## Archive Snapshot

| Metric | Count |
| :--- | :---: |
| **Total Problems Tracked** | **19** |
| **Complete Dossiers (with Lean 4 modules)** | **10** |
| **Proved / Disproved / Partially Resolved** | **9** |
| **Proof Claimed (Under Community Review)** | **6** |
| **Open Problems** | **4** |

---

## Problem Status Tracker

> **Legend — Mathematical Status:**
> `Proved` · `Disproved` · `Partially Resolved` · `Claimed (Under Review)` · `Open`
>
> **Legend — Lean 4 Status (in this repo):**
> `Verified (Lean 4)` (full `sorry`-free proof in CI) · `Statement & Lemmas` (formal statement + verified lemmas in this repo) · `External Lean 4 Available` (external Lean 4 proof exists, pending local integration) · `In Progress` · `Not Started`

| # | Problem | Field | Posed | Mathematical Status | Repo Lean 4 Status | Dossier |
| :-: | :--- | :--- | :-: | :--- | :--- | :-: |
| 1 | [**Riemann Hypothesis**](problems/riemann-hypothesis/README.md) | Number Theory | 1859 | **Proved** *(Nov 2026)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/riemann-hypothesis/README.md) |
| 2 | **Quasi-Riemann Hypothesis** | Number Theory | 1914 | **Proved** *(Superseded by RH)* | `External Lean 4 Available` | Planned |
| 3 | [**Fermat's Last Theorem**](problems/fermats-last-theorem/README.md) | Number Theory | 1637 | **Proved** *(1995; Lean 4 Sep 2026)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/fermats-last-theorem/README.md) |
| 4 | **Birch & Swinnerton-Dyer Conjecture** | Number Theory | 1965 | **Claimed (Under Review)** *(Rank part, Dec 2026)* | `External Lean 4 Available` | Planned |
| 5 | **abc Conjecture** | Number Theory | 1985 | **Claimed (Under Review)** *(Dec 2026)* | `In Progress` | Planned |
| 6 | **Collatz Conjecture** | Number Theory | 1937 | **Open** | `Not Started` | Planned |
| 7 | [**Jacobian Conjecture**](problems/jacobian-conjecture/README.md) | Algebraic Geometry | 1939 | **Partially Resolved** *(Disproved $n \ge 3$, Jul 2026; $n=2$ Open)* | `Statement & Lemmas` | [Read](problems/jacobian-conjecture/README.md) |
| 8 | **Köthe Conjecture** | Algebra | 1930 | **Open** | `Not Started` | Planned |
| 9 | [**Sendov's Conjecture**](problems/sendov-conjecture/README.md) | Complex Analysis | 1958 | **Proved** *(Aug 2026)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/sendov-conjecture/README.md) |
| 10 | [**Cap Set Problem**](problems/cap-set-problem/README.md) | Combinatorics | 1971 | **Proved** *(2016)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/cap-set-problem/README.md) |
| 11 | [**Erdős Unit Distance Problem**](problems/erdos-unit-distance/README.md) | Discrete Geometry | 1946 | **Disproved** *(May 2026)* | `Statement & Lemmas` | [Read](problems/erdos-unit-distance/README.md) |
| 12 | **Borsuk's Conjecture** | Discrete Geometry | 1933 | **Disproved** *($d \ge 64$; Discrete Conj. 3 in 2026; $d=4$ Open)* | `External Lean 4 Available` | Planned |
| 13 | **Poincaré Conjecture** | Topology | 1904 | **Proved** *(2003)* | `In Progress` | Planned |
| 14 | **Navier–Stokes Existence & Smoothness** | Mathematical Physics | 2000 | **Claimed (Under Review)** *(Forced blow-up, Sep 2026)* | `In Progress` | Planned |
| 15 | **Yang–Mills Existence & Mass Gap** | Mathematical Physics | 2000 | **Open** | `Not Started` | Planned |
| 16 | [**P vs NP**](problems/p-vs-np/README.md) | Theoretical CS | 1971 | **Open** | `Statement & Lemmas` | [Read](problems/p-vs-np/README.md) |
| 17 | [**Exponential Time Hypothesis (ETH)**](problems/exponential-time-hypothesis/README.md) | Theoretical CS | 1999 | **Claimed (Under Review)** *(Refutation, Oct 2026)* | `Statement & Lemmas` | [Read](problems/exponential-time-hypothesis/README.md) |
| 18 | [**VP vs VNP**](problems/vp-vs-vnp/README.md) | Theoretical CS | 1979 | **Claimed (Under Review)** *($\text{VP} \neq \text{VNP}$, Nov 2026)* | `Statement & Lemmas` | [Read](problems/vp-vs-vnp/README.md) |
| 19 | [**Matrix Multiplication Exponent ($\omega$)**](problems/matrix-multiplication/README.md) | Theoretical CS | 1969 | **Claimed (Under Review)** *($\omega = 9/4$, Late 2026)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/matrix-multiplication/README.md) |

---

## Verification & Cloud Architecture

Because modern formal proofs and Mathlib caches can require tens of gigabytes of storage, this archive separates **lightweight source code** from **heavy build and document artifacts**:

- **Git Repository (this repo):** Contains all Markdown dossiers, structured JSON metadata, Lean 4 source files (`FormalMathArchive/`), and validation scripts. Clones in seconds.
- **GitHub Actions CI (`.github/workflows/lean-verify.yml`):** Automatically fetches precompiled Mathlib caches (`lake exe cache get`), runs `lake build`, audits for `sorry` placeholders, and validates `catalog/problems.json` on every push and pull request.
- **Companion Google Drive Archive (5 TB):** Stores large companion PDFs, multi-million-line external Lean proof bundles, computational counterexample tables, and `.olean` snapshots with SHA-256 verification manifests. See [STORAGE.md](STORAGE.md).

### Strict Verification Gate

No theorem in this archive is marked **`Verified (Lean 4)`** unless:
1. It builds cleanly under `lake build` with **zero `sorry` or `admit`**.
2. `#print axioms` reports only Lean's standard axioms: `propext`, `Classical.choice`, `Quot.sound`.
3. The Lean statement is audited to faithfully capture the standard mathematical formulation.

---

## Repository Layout

```text
formal-math-archive/
├── README.md                              # Master dashboard & status matrix
├── LICENSE                                # Apache License 2.0
├── CONTRIBUTING.md                        # Contribution guidelines & verification standards
├── CODE_OF_CONDUCT.md                     # Community code of conduct
├── STORAGE.md                             # Google Drive external archive policy
├── lean-toolchain                         # Pinned Lean 4 version (v4.36.0)
├── lakefile.toml                          # Lake & Mathlib configuration
├── FormalMathArchive.lean                 # Root Lean 4 library entrypoint
├── FormalMathArchive/
│   └── Problems/                          # Lean 4 problem modules compiled by CI
│       ├── RiemannHypothesis.lean
│       ├── FermatsLastTheorem.lean
│       ├── JacobianConjecture.lean
│       ├── CapSetProblem.lean
│       └── PvsNP.lean
├── catalog/
│   └── problems.json                      # Machine-readable registry of all tracked problems
├── problems/
│   ├── riemann-hypothesis/                # Full dossier + metadata.json
│   ├── fermats-last-theorem/              # Full dossier + metadata.json
│   ├── jacobian-conjecture/               # Full dossier + metadata.json
│   ├── cap-set-problem/                   # Full dossier + metadata.json
│   └── p-vs-np/                           # Full dossier + metadata.json
├── scripts/
│   └── update_readme_stats.py             # Catalog & dossier integrity validator
└── .github/
    ├── workflows/lean-verify.yml          # Automated Lean 4 + catalog CI
    ├── ISSUE_TEMPLATE/                    # New problem & proof submission templates
    └── pull_request_template.md
```

---

## Roadmap

- **Phase 1 (Complete):** Core repository architecture, Apache-2.0 license, CI Lean 4 verification workflow, 19-problem master catalog, and 5 flagship dossiers with Lean 4 modules.
- **Phase 2 (Complete):** Complete dossiers and Lean 4 modules for **Sendov's Conjecture**, **Erdős Unit Distance Problem**, **Matrix Multiplication ($\omega = 9/4$)**, **Exponential Time Hypothesis**, and **VP vs VNP**, plus companion Google Drive archive structure.
- **Phase 3 (Next):** Complete dossiers for **Navier–Stokes**, **Birch & Swinnerton-Dyer**, **abc Conjecture**, **Borsuk's Conjecture**, **Poincaré Conjecture**, **Yang–Mills**, **Collatz**, **Köthe**, and **Quasi-Riemann**.
- **Phase 4:** Integrate self-contained Lean 4 proofs (or verified compact refactorings) and link SHA-256-checked Google Drive proof bundles for multi-million-line formalizations.

---

## Contributing

Whether you want to write a clear exposition of a classical theorem, audit a Lean 4 statement, port a lemma, or track a breaking proof claim, your contributions are welcome!

Please read [CONTRIBUTING.md](CONTRIBUTING.md) and open an issue or pull request.

## License

Licensed under the [Apache License, Version 2.0](LICENSE). Copyright © 2026 Rajath Gadagkar.
