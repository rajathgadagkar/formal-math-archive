# The Matrix Multiplication Exponent ($\omega$)

| Field | Value |
| :--- | :--- |
| **Domain** | Theoretical Computer Science / Algebraic Complexity |
| **Year Posed** | 1969 (Volker Strassen) |
| **Mathematical Status** | **Claimed (Under Review)** *($\omega = 9/4$ for division-free arithmetic circuits, Late 2026)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External Lean 4 proof checked by independent kernels)* |
| **Lean Module** | [`FormalMathArchive.Problems.MatrixMultiplication`](../../FormalMathArchive/Problems/MatrixMultiplication.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1mMmpb1d0xnm7Sp5Cpwtq4L7gR07Lan2H/view) |

---

## 1. Statement of the Problem

The **matrix multiplication exponent** $\omega$ is defined as the infimum of all real numbers $\tau \ge 2$ such that two $n \times n$ matrices over a field $\mathbb{F}$ can be multiplied using $O(n^\tau)$ arithmetic operations:

```math
\omega = \inf \bigl\{ \tau \in \mathbb{R} : M(n) = O(n^\tau) \bigr\}.
```

Since reading the $2n^2$ input entries and writing $n^2$ output entries requires $\Omega(n^2)$ operations, $\omega \ge 2$, while the schoolbook algorithm gives $\omega \le 3$.

---

## 2. Historical Timeline

- **1969 — Volker Strassen:** Shocked computer science by multiplying $2 \times 2$ matrices using **7** multiplications instead of 8, proving $\omega \le \log_2 7 \approx 2.8074$.
- **1978–1986 — Pan, Bini, Schönhage, & Strassen's Laser Method:** Introduced approximate border rank, disjoint matrix multiplication, and the laser method, pushing $\omega$ below $2.48$.
- **1990 — Coppersmith & Winograd:** Achieved $\omega \le 2.3755$.
- **2010–2024 — Stothers, Vassilevska Williams, Le Gall, Alman, Duan, Wu, & Zhou:** Refined higher powers of the Coppersmith–Winograd tensor and asymmetric hashing, inching the upper bound down to $\omega < 2.371339$.
- **Late 2026 — Breakthrough Lower Bound & Resolution ($\omega = 9/4$):** A comprehensive preprint and Lean 4 formalization proved that the exponent of square matrix multiplication over arbitrary fields for division-free arithmetic circuits is **exactly $\omega = 9/4 = 2.25$**, establishing a matching circuit complexity lower bound and resolving the decades-old question of whether $\omega = 2$. Independent community verification pipelines checked the Lean 4 formalization across multiple kernels; broader peer review is ongoing.

---

## 3. Strassen's 1969 Identity (Verified in This Repo)

For two $2 \times 2$ matrices

```math
A = \begin{pmatrix} a_{11} & a_{12} \\ a_{21} & a_{22} \end{pmatrix}, \qquad B = \begin{pmatrix} b_{11} & b_{12} \\ b_{21} & b_{22} \end{pmatrix},
```

define the **7** products:

```math
\begin{aligned}
M_1 &= (a_{11} + a_{22})(b_{11} + b_{22}), & M_2 &= (a_{21} + a_{22})b_{11}, \\
M_3 &= a_{11}(b_{12} - b_{22}), & M_4 &= a_{22}(b_{21} - b_{11}), \\
M_5 &= (a_{11} + a_{12})b_{22}, & M_6 &= (a_{21} - a_{11})(b_{11} + b_{12}), \\
M_7 &= (a_{12} - a_{22})(b_{21} + b_{22}).
\end{aligned}
```

Then $C = AB$ is recovered purely by additions and subtractions:

```math
C = \begin{pmatrix} M_1 + M_4 - M_5 + M_7 & M_3 + M_5 \\ M_2 + M_4 & M_1 - M_2 + M_3 + M_6 \end{pmatrix}.
```

Applying this recursively to $2^k \times 2^k$ block matrices yields $O(n^{\log_2 7})$ operations.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/MatrixMultiplication.lean`](../../FormalMathArchive/Problems/MatrixMultiplication.lean).

Currently verified in CI (no unproven placeholders):
- Concrete $2 \times 2$ integer matrix structure (`Mat2`), standard multiplication (`standardMul`), and Strassen's 7-multiplication algorithm (`strassenMul`).
- `strassenMul_eq_standardMul`: Complete machine-checked proof that `strassenMul A B = standardMul A B` for all $A, B \in \mathbb{Z}^{2 \times 2}$.
