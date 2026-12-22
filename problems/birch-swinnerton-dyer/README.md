# The Birch and Swinnerton-Dyer Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Arithmetic Geometry / Number Theory |
| **Year Posed** | 1965 (Bryan Birch & Peter Swinnerton-Dyer) |
| **Mathematical Status** | **Claimed (Under Review)** *(Rank part claimed Dec 2026; Refined formula open)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External Lean 4 formalization under initial review)* |
| **Lean Module** | [`FormalMathArchive.Problems.BirchSwinnertonDyer`](../../FormalMathArchive/Problems/BirchSwinnertonDyer.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1dlPMUh8Rd2k5uok_7B6WXxyM8Szt0gIF/view) |

---

## 1. Statement of the Problem

Let $E / \mathbb{Q}$ be an elliptic curve defined by a Weierstrass equation $y^2 = x^3 + Ax + B$ ($4A^3 + 27B^2 \neq 0$). By the **Mordell–Weil Theorem**, its group of rational points $E(\mathbb{Q})$ is finitely generated:

```math
E(\mathbb{Q}) \cong E(\mathbb{Q})_{\mathrm{tors}} \oplus \mathbb{Z}^{r_{\mathrm{alg}}},
```

where $r_{\mathrm{alg}} \ge 0$ is the **algebraic rank** of $E$.

Associated to $E$ is its **Hasse–Weil $L$-function** $L(E, s) = \prod_p L_p(E, p^{-s})^{-1}$, which (by the Modularity Theorem) extends to an entire function on $\mathbb{C}$. Let $r_{\mathrm{an}} = \mathrm{ord}_{s=1} L(E, s)$ be its **analytic rank** (order of vanishing at $s = 1$).

> **Birch and Swinnerton-Dyer Conjecture (Rank Part):**
>
> ```math
> r_{\mathrm{alg}}(E) = r_{\mathrm{an}}(E).
> ```
>
> **Refined BSD Formula:** Expresses the leading Taylor coefficient $\frac{L^{(r)}(E, 1)}{r!}$ in terms of the real period $\Omega_E$, regulator $R_E$, Tamagawa numbers $c_p$, torsion order $|E(\mathbb{Q})_{\mathrm{tors}}|$, and the (conjecturally finite) Tate–Shafarevich group $|\mathrm{Sha}(E)|$.

---

## 2. Historical Timeline

- **1965 — Birch & Swinnerton-Dyer:** Formulated the conjecture from pioneering EDSAC-2 computer experiments counting points on elliptic curves modulo primes.
- **1977 — Coates & Wiles:** Proved that for CM curves, $L(E, 1) \neq 0 \implies r_{\mathrm{alg}} = 0$.
- **1986–1989 — Gross–Zagier & Kolyvagin:** Proved the rank part of BSD for all modular elliptic curves with analytic rank $r_{\mathrm{an}} \in \{0, 1\}$, and proved finiteness of $\mathrm{Sha}(E)$ in those cases.
- **2000 — Clay Mathematics Institute:** Named BSD one of the seven Millennium Prize Problems.
- **December 19–20, 2026 — Claimed Proof of the Rank Part:** A massive 896-page preprint and companion Lean 4 repository claimed a proof of the rank part ($r_{\mathrm{alg}} = r_{\mathrm{an}}$) for **all** elliptic curves over $\mathbb{Q}$. Initial automated checks on core Lean components passed mechanical verification, while full community peer review and the refined leading-coefficient formula remain active.

---

## 3. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/BirchSwinnertonDyer.lean`](../../FormalMathArchive/Problems/BirchSwinnertonDyer.lean).

Currently verified in CI (no unproven placeholders):
- Exact Weierstrass curve model (`WeierstrassCurve`) over `Int` with discriminant `discriminant E := -16 * (4 * A^3 + 27 * B^2)` and point-on-curve predicate `onCurve`.
- `congruent_curve_nonsingular`: Verified non-singularity of $E : y^2 = x^3 - x$ ($\Delta = 64 \neq 0$).
- `origin_on_congruent_curve` and `unit_on_congruent_curve`: Machine-checked rational points $(0,0)$ and $(1,0)$ on $y^2 = x^3 - x$.
- Abstract `BSDRankConjecture` specification and `bsd_parity_agreement` (parity of algebraic and analytic ranks agree under BSD).
