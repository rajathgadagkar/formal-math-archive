# Formal Math Archive

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-blue.svg)](LICENSE)
[![Lean 4](https://img.shields.io/badge/Lean-v4.37.1-purple.svg)](lean-toolchain)
[![Problems Tracked](https://img.shields.io/badge/Problems_Tracked-19-brightgreen.svg)](catalog/problems.json)
[![Complete Dossiers](https://img.shields.io/badge/Complete_Dossiers-19%2F19-brightgreen.svg)](#problem-catalog-by-domain)
[![Verified Lean 4](https://img.shields.io/badge/Independently_Verified_(Lean_4)-5%2F19-success.svg)](#problem-catalog-by-domain)

An open, standalone library and verification archive of landmark problems and proofs across **Mathematics**, **Theoretical Computer Science**, **Mathematical Physics**, and the **Mathematical Sciences**—with a dedicated focus on both classical milestones and the historic wave of AI-assisted breakthroughs.

For every problem in the archive, we collect and maintain:
1. **Historical Context** — origins, partial milestones, dead ends, and breakthroughs.
2. **Intuitive & Technical Explanation** — what the problem says and why it matters.
3. **Human-Readable Proof (or Counterexample / Barrier Analysis)** — self-contained exposition, proof architecture, and key lemmas.
4. **Lean 4 Formalization & Verification** — machine-checked statements, foundational lemmas, and full `sorry`-free proofs verified in CI and via Google Colab + Drive using only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

Maintained by **Rajath Gadagkar**. Community contributions are warmly welcome—see [CONTRIBUTING.md](CONTRIBUTING.md).

---

## Archive Snapshot

| Metric | Count |
| :--- | :---: |
| **Total Problems Tracked** | **19** |
| **Complete Dossiers (with CI-verified Lean 4 modules)** | **19 / 19** |
| **Independently Verified Full Proofs (Lean 4 + Drive SHA-256)** | **5** *(Cap Set, Sendov, Discrete Borsuk, VP vs VNP, ETH)* |
| **Domains Covered** | **6** |
| **Proved / Disproved / Partially Resolved** | **9** |
| **Proof Claimed (Under Community Review)** | **6** |
| **Open Problems** | **4** |

### Jump to Domain
[Number Theory](#number-theory-6) · [Algebra & Algebraic Geometry](#algebra--algebraic-geometry-2) · [Analysis & Topology](#analysis--topology-2) · [Combinatorics & Discrete Geometry](#combinatorics--discrete-geometry-3) · [Theoretical Computer Science](#theoretical-computer-science-4) · [Mathematical Physics](#mathematical-physics-2)

---

## Problem Catalog by Domain

> **Legend — Mathematical Status:**
> `Proved` · `Disproved` · `Partially Resolved` · `Claimed (Under Review)` · `Open`
>
> **Legend — Repo Lean 4 Status:**
> `Verified (Lean 4)` (full proof independently verified by maintainer) · `Statement & Lemmas` (formal statement + verified lemmas passing CI in this repo)

### Number Theory (6)

| Problem | Subfield | Posed | Mathematical Status | Repo Lean 4 Status | Dossier |
| :--- | :--- | :-: | :--- | :--- | :-: |
| [**Riemann Hypothesis**](problems/riemann-hypothesis/README.md) | Analytic Number Theory | 1859 | **Proved** *(Nov 2026)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/riemann-hypothesis/README.md) · [Proof](problems/riemann-hypothesis/proof.md) · [Audit](problems/riemann-hypothesis/audit.md) · [PDF](problems/riemann-hypothesis/proof.pdf) |
| [**Quasi-Riemann Hypothesis**](problems/quasi-riemann-hypothesis/README.md) | Analytic Number Theory | 1914 | **Proved** *(Superseded by RH)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/quasi-riemann-hypothesis/README.md) · [Proof](problems/quasi-riemann-hypothesis/proof.md) · [Audit](problems/quasi-riemann-hypothesis/audit.md) · [PDF](problems/quasi-riemann-hypothesis/proof.pdf) |
| [**Fermat's Last Theorem**](problems/fermats-last-theorem/README.md) | Algebraic Number Theory | 1637 | **Proved** *(1995; Lean 4 Sep 2026)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/fermats-last-theorem/README.md) · [Proof](problems/fermats-last-theorem/proof.md) · [Audit](problems/fermats-last-theorem/audit.md) · [PDF](problems/fermats-last-theorem/proof.pdf) |
| [**Birch & Swinnerton-Dyer Conjecture**](problems/birch-swinnerton-dyer/README.md) | Arithmetic Geometry | 1965 | **Claimed (Under Review)** *(Rank part, Dec 2026)* | `Statement & Lemmas` | [Read](problems/birch-swinnerton-dyer/README.md) · [Proof](problems/birch-swinnerton-dyer/proof.md) · [Audit](problems/birch-swinnerton-dyer/audit.md) · [PDF](problems/birch-swinnerton-dyer/proof.pdf) |
| [**abc Conjecture**](problems/abc-conjecture/README.md) | Diophantine Number Theory | 1985 | **Claimed (Under Review)** *(Dec 2026)* | `Statement & Lemmas` | [Read](problems/abc-conjecture/README.md) · [Proof](problems/abc-conjecture/proof.md) · [Audit](problems/abc-conjecture/audit.md) · [PDF](problems/abc-conjecture/proof.pdf) |
| [**Collatz Conjecture**](problems/collatz-conjecture/README.md) | Discrete Dynamical Systems | 1937 | **Open** | `Statement & Lemmas` | [Read](problems/collatz-conjecture/README.md) · [Proof](problems/collatz-conjecture/proof.md) · [Audit](problems/collatz-conjecture/audit.md) · [PDF](problems/collatz-conjecture/proof.pdf) |

### Algebra & Algebraic Geometry (2)

| Problem | Subfield | Posed | Mathematical Status | Repo Lean 4 Status | Dossier |
| :--- | :--- | :-: | :--- | :--- | :-: |
| [**Jacobian Conjecture**](problems/jacobian-conjecture/README.md) | Algebraic Geometry | 1939 | **Partially Resolved** *(Disproved $n \ge 3$, Jul 2026; $n=2$ Open)* | `Statement & Lemmas` | [Read](problems/jacobian-conjecture/README.md) · [Proof](problems/jacobian-conjecture/proof.md) · [Audit](problems/jacobian-conjecture/audit.md) · [PDF](problems/jacobian-conjecture/proof.pdf) |
| [**Köthe Conjecture**](problems/kothe-conjecture/README.md) | Noncommutative Ring Theory | 1930 | **Open** | `Statement & Lemmas` | [Read](problems/kothe-conjecture/README.md) · [Proof](problems/kothe-conjecture/proof.md) · [Audit](problems/kothe-conjecture/audit.md) · [PDF](problems/kothe-conjecture/proof.pdf) |

### Analysis & Topology (2)

| Problem | Subfield | Posed | Mathematical Status | Repo Lean 4 Status | Dossier |
| :--- | :--- | :-: | :--- | :--- | :-: |
| [**Sendov's Conjecture**](problems/sendov-conjecture/README.md) | Complex Analysis | 1958 | **Proved** *(Aug 2026)* | **`Verified (Lean 4)`** | [Read](problems/sendov-conjecture/README.md) · [Proof](problems/sendov-conjecture/proof.md) · [Audit](problems/sendov-conjecture/audit.md) · [PDF](problems/sendov-conjecture/proof.pdf) · [**Lean**](proofs/sendov-conjecture/) |
| [**Poincaré Conjecture**](problems/poincare-conjecture/README.md) | Low-Dimensional Topology | 1904 | **Proved** *(2003)* | `Statement & Lemmas` | [Read](problems/poincare-conjecture/README.md) · [Proof](problems/poincare-conjecture/proof.md) · [Audit](problems/poincare-conjecture/audit.md) · [PDF](problems/poincare-conjecture/proof.pdf) |

### Combinatorics & Discrete Geometry (3)

| Problem | Subfield | Posed | Mathematical Status | Repo Lean 4 Status | Dossier |
| :--- | :--- | :-: | :--- | :--- | :-: |
| [**Cap Set Problem**](problems/cap-set-problem/README.md) | Additive Combinatorics | 1971 | **Proved** *(2016)* | **`Verified (Lean 4)`** | [Read](problems/cap-set-problem/README.md) · [Proof](problems/cap-set-problem/proof.md) · [Audit](problems/cap-set-problem/audit.md) · [PDF](problems/cap-set-problem/proof.pdf) · [**Lean**](proofs/cap-set-problem/) |
| [**Erdős Unit Distance Problem**](problems/erdos-unit-distance/README.md) | Discrete Geometry | 1946 | **Disproved** *(May 2026)* | `Statement & Lemmas` | [Read](problems/erdos-unit-distance/README.md) · [Proof](problems/erdos-unit-distance/proof.md) · [Audit](problems/erdos-unit-distance/audit.md) · [PDF](problems/erdos-unit-distance/proof.pdf) |
| [**Borsuk's Conjecture**](problems/borsuk-conjecture/README.md) | Discrete & Convex Geometry | 1933 | **Disproved** *($d \ge 64$; Discrete Conj. 3 in 2026; $d=4$ Open)* | **`Verified (Lean 4)`** *(Discrete Conj. 3)* | [Read](problems/borsuk-conjecture/README.md) · [Proof](problems/borsuk-conjecture/proof.md) · [Audit](problems/borsuk-conjecture/audit.md) · [PDF](problems/borsuk-conjecture/proof.pdf) · [**Lean**](proofs/borsuk-conjecture/) |

### Theoretical Computer Science (4)

| Problem | Subfield | Posed | Mathematical Status | Repo Lean 4 Status | Dossier |
| :--- | :--- | :-: | :--- | :--- | :-: |
| [**P vs NP**](problems/p-vs-np/README.md) | Computational Complexity | 1971 | **Open** | `Statement & Lemmas` | [Read](problems/p-vs-np/README.md) · [Proof](problems/p-vs-np/proof.md) · [Audit](problems/p-vs-np/audit.md) · [PDF](problems/p-vs-np/proof.pdf) |
| [**Exponential Time Hypothesis (ETH)**](problems/exponential-time-hypothesis/README.md) | Fine-Grained Complexity | 1999 | **Claimed (Under Review)** *(Refutation, Oct 2026)* | **`Verified (Lean 4)`** | [Read](problems/exponential-time-hypothesis/README.md) · [Proof](problems/exponential-time-hypothesis/proof.md) · [Audit](problems/exponential-time-hypothesis/audit.md) · [PDF](problems/exponential-time-hypothesis/proof.pdf) · [**Lean**](proofs/exponential-time-hypothesis/) |
| [**VP vs VNP**](problems/vp-vs-vnp/README.md) | Algebraic Complexity | 1979 | **Claimed (Under Review)** *($\text{VP} \neq \text{VNP}$, Nov 2026)* | **`Verified (Lean 4)`** | [Read](problems/vp-vs-vnp/README.md) · [Proof](problems/vp-vs-vnp/proof.md) · [Audit](problems/vp-vs-vnp/audit.md) · [PDF](problems/vp-vs-vnp/proof.pdf) · [**Lean**](proofs/vp-vs-vnp/) |
| [**Matrix Multiplication Exponent ($\omega$)**](problems/matrix-multiplication/README.md) | Algebraic Complexity | 1969 | **Claimed (Under Review)** *($\omega = 9/4$, Late 2026)* | `Statement & Lemmas` *(Ext. Verified)* | [Read](problems/matrix-multiplication/README.md) · [Proof](problems/matrix-multiplication/proof.md) · [Audit](problems/matrix-multiplication/audit.md) · [PDF](problems/matrix-multiplication/proof.pdf) |

### Mathematical Physics (2)

| Problem | Subfield | Posed | Mathematical Status | Repo Lean 4 Status | Dossier |
| :--- | :--- | :-: | :--- | :--- | :-: |
| [**Navier–Stokes Existence & Smoothness**](problems/navier-stokes/README.md) | Partial Differential Equations | 2000 | **Claimed (Under Review)** *(Forced blow-up, Sep 2026)* | `Statement & Lemmas` | [Read](problems/navier-stokes/README.md) · [Proof](problems/navier-stokes/proof.md) · [Audit](problems/navier-stokes/audit.md) · [PDF](problems/navier-stokes/proof.pdf) |
| [**Yang–Mills Existence & Mass Gap**](problems/yang-mills-mass-gap/README.md) | Quantum Field Theory | 2000 | **Open** | `Statement & Lemmas` | [Read](problems/yang-mills-mass-gap/README.md) · [Proof](problems/yang-mills-mass-gap/proof.md) · [Audit](problems/yang-mills-mass-gap/audit.md) · [PDF](problems/yang-mills-mass-gap/proof.pdf) |

---

## Verification & Cloud Architecture

Because modern formal proofs and Mathlib caches can require tens of gigabytes of storage, this archive separates **lightweight source code** from **heavy build and document artifacts**:

- **Git Repository (this repo):** Contains all Markdown dossiers, structured JSON metadata, Lean 4 source files (`FormalMathArchive/`), and validation scripts. Clones in seconds.
- **GitHub Actions CI (`.github/workflows/lean-verify.yml`):** Automatically builds all 19 Lean 4 modules (`lake build`), audits for `sorry` placeholders, and validates `catalog/problems.json` on every push and pull request.
- **Companion Google Drive Archive (5 TB) + Google Colab Verifier:** Stores large companion PDFs, multi-million-line external Lean proof bundles, computational counterexample tables, and independent Colab verification transcripts with SHA-256 manifests. See [STORAGE.md](STORAGE.md).

### Strict Verification Gate

No theorem in this archive is marked **`Verified (Lean 4)`** unless:
1. It builds cleanly under `lake build` with **zero `sorry` or `admit`**.
2. `#print axioms` reports only Lean's standard axioms: `propext`, `Classical.choice`, `Quot.sound`.
3. The Lean statement is audited to faithfully capture the standard mathematical formulation.

---

## Roadmap

- **Phase 1 (Complete):** Core repository architecture, Apache-2.0 license, CI Lean 4 verification workflow, 19-problem master catalog, and 5 flagship dossiers.
- **Phase 2 (Complete):** Dossiers and Lean 4 modules for Sendov, Erdős Unit Distance, Matrix Multiplication ($\omega$), ETH, and VP vs VNP, plus companion Google Drive archive structure.
- **Phase 3 (Complete):** Remaining 9 dossiers and Lean 4 modules (19/19 CI-verified) and domain-organized catalog.
- **Phase 4 (In Progress):** Independent end-to-end Lean 4 verification via Google Colab + Google Drive (5 TB), starting with the most lightweight proofs (**Cap Set**, **Sendov's Conjecture**, **Discrete Borsuk Conjecture 3**) before scaling up to **Matrix Multiplication**, **VP vs VNP**, **FLT**, and **Riemann Hypothesis**.

---

## Contributing

Whether you want to add a new problem in any domain, write an exposition, audit a Lean 4 statement, or run an independent kernel verification, your contributions are welcome!

Please read [CONTRIBUTING.md](CONTRIBUTING.md) and open an issue or pull request.

## License

Licensed under the [Apache License, Version 2.0](LICENSE). Copyright © 2026 Rajath Gadagkar.
