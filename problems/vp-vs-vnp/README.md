# VP vs VNP

| Field | Value |
| :--- | :--- |
| **Domain** | Theoretical Computer Science / Algebraic Complexity |
| **Year Posed** | 1979 (Leslie Valiant) |
| **Mathematical Status** | **Claimed (Under Review)** *($\mathrm{VP} \neq \mathrm{VNP}$ outside char $2$, November 2026)* |
| **Repo Lean 4 Status** | **`Verified (Lean 4)`** *(Independently verified Dec 22, 2026 — 18,946 Lake jobs)* |
| **Lean Module** | [`FormalMathArchive.Problems.VPvsVNP`](../../FormalMathArchive/Problems/VPvsVNP.lean) |
| **Artifacts** | [Proof Summary (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (`proof.pdf`)](proof.pdf) · [**Full Lean 4 Proof (`proofs/vp-vs-vnp/`)**](../../proofs/vp-vs-vnp/) |
| **Credits** | Conjecture: **Leslie Valiant** (1979); Separation proof & Lean 4 formalization: **Anthropic Formal Math team** (Nov 2026); Lean 4.37 toolchain maintenance & independent verification fork: **Kim Morrison** (`kim-em/vp-vnp`) |

---

## 1. Statement of the Problem

In algebraic complexity theory over a field $\mathbb{F}$:
- **$\mathrm{VP}$ (Valiant's $\mathrm{P}$):** Families of multivariate polynomials $\{f_n\}$ of polynomially bounded degree that can be computed by **polynomial-size arithmetic circuits** (gates $+, \times$, field constants). The **determinant** $\det_n(X)$ lies in $\mathrm{VP}$.
- **$\mathrm{VNP}$ (Valiant's $\mathrm{NP}$):** Families of polynomials $\{f_n\}$ expressible as exponential Boolean-hypercube sums of $\mathrm{VP}$ polynomials:

  ```math
  f_n(x) = \sum_{e \in \{0, 1\}^{m(n)}} g_n(x, e), \quad \{g_n\} \in \mathrm{VP}.
  ```

  The **permanent** $\mathrm{perm}_n(X) = \sum_{\sigma \in S_n} \prod_{i=1}^n X_{i, \sigma(i)}$ is **$\mathrm{VNP}$-complete** whenever $\mathrm{char}(\mathbb{F}) \neq 2$.

> **Valiant's Hypothesis ($\mathrm{VP}$ vs $\mathrm{VNP}$):** Over any field $\mathbb{F}$ with $\mathrm{char}(\mathbb{F}) \neq 2$, is $\mathrm{VP} \neq \mathrm{VNP}$?

*(In characteristic $2$, $-1 = 1$, so $\mathrm{perm}_n(X) = \det_n(X) \in \mathrm{VP}$!)*

---

## 2. Historical Timeline

- **1979 — Leslie Valiant:** Introduced $\mathrm{VP}$ and $\mathrm{VNP}$ and proved that the permanent is $\mathrm{VNP}$-complete (for $\mathrm{char}(\mathbb{F}) \neq 2$), framing the permanent vs. determinant problem as the algebraic analogue of $\mathrm{P}$ vs $\mathrm{NP}$.
- **2001–2018 — Geometric Complexity Theory (Mulmuley–Sohoni):** Proposed using algebraic geometry and representation theory of $\mathrm{GL}_n$ orbit closures to separate $\mathrm{perm}_n$ from $\det_m$.
- **2021 — Limaye, Srinivasan, & Tavenas:** Proved the first superpolynomial lower bounds for **constant-depth** arithmetic circuits over characteristic $0$.
- **November 2026 — Claimed Separation ($\mathrm{VP} \neq \mathrm{VNP}$):** AI-assisted research preprints accompanied by large Lean 4 formalizations claimed superpolynomial arithmetic circuit lower bounds (such as $\exp(\Omega((\log n)^{5/4}))$) for explicit $\mathrm{VNP}$ polynomial families including the permanent outside characteristic $2$. Community review and independent verification of the full Lean 4 formalizations are currently underway.

---

## 3. Why Characteristic 2 Is Excluded (Verified in This Repo)

For a $2 \times 2$ matrix $M$ with entries $(a, b)$ in the first row and $(c, d)$ in the second row:

```math
\det(M) = ad - bc, \qquad \mathrm{perm}(M) = ad + bc.
```

Their difference is $\mathrm{perm}(M) - \det(M) = 2bc$, which is always even—hence $\det(M) \equiv \mathrm{perm}(M) \pmod 2$. Over $\mathbb{F}_2$, the permanent collapses to the determinant and is efficiently computable via Gaussian elimination.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/VPvsVNP.lean`](../../FormalMathArchive/Problems/VPvsVNP.lean).

Currently verified in CI (no unproven placeholders):
- Concrete $2 \times 2$ determinant (`det2`) and permanent (`perm2`) over `Int`.
- `perm2_sub_det2`: Exact identity `perm2 a b c d - det2 a b c d = 2 * (b * c)`.
- `det2_eq_perm2_mod2`: Machine-checked proof that $\det(M) \equiv \mathrm{perm}(M) \pmod 2$, formally illustrating why $\mathrm{char}(\mathbb{F}) \neq 2$ is necessary for Valiant's separation.
- `det2_ne_perm2_witness`: Explicit integer matrix witness where $\det(M) \neq \mathrm{perm}(M)$ in characteristic $0$.
