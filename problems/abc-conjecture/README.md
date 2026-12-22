# The $abc$ Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Diophantine Number Theory |
| **Year Posed** | 1985 (Joseph Oesterlé & David Masser) |
| **Mathematical Status** | **Claimed (Under Review)** *(Dec 2026 explicit-bound preprint & partial Lean 4 formalization)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Lean Module** | [`FormalMathArchive.Problems.ABCConjecture`](../../FormalMathArchive/Problems/ABCConjecture.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1Lde5scXo4uEmihkx_NdrJCD_MkSXmbKH/view) |

---

## 1. Statement of the Problem

For a positive integer $n$, let its **radical** $\mathrm{rad}(n)$ be the product of its distinct prime factors (e.g., $\mathrm{rad}(12) = 2 \cdot 3 = 6$).

An **$abc$-triple** is a triple of coprime positive integers $(a, b, c)$ satisfying $a + b = c$.

> **$abc$ Conjecture (Masser–Oesterlé, 1985):** For every $\varepsilon > 0$, there exists a constant $K_\varepsilon > 0$ such that for all coprime positive integers $a + b = c$,
>
> ```math
> c < K_\varepsilon \cdot \mathrm{rad}(abc)^{1 + \varepsilon}.
> ```

Equivalently, for every $\varepsilon > 0$, only finitely many coprime triples $a + b = c$ satisfy $c > \mathrm{rad}(abc)^{1 + \varepsilon}$.

---

## 2. Historical Timeline

- **1981 — Mason–Stothers Theorem:** Proved the polynomial analogue of $abc$ over $\mathbb{C}[t]$ in just a few lines using derivatives.
- **1985 — Oesterlé & Masser:** Formulated the integer $abc$ conjecture; it was immediately recognized as unifying dozens of deep Diophantine theorems (including asymptotic Fermat's Last Theorem, Roth's Theorem, and Mordell's Conjecture).
- **2012–2021 — Mochizuki's IUT Claim:** Shinichi Mochizuki released four preprints on Inter-universal Teichmüller theory claiming a proof; Scholze and Stix identified a fundamental gap in Corollary 3.12, leaving the 2012 claim widely disputed.
- **December 2026 — New Explicit-Bound Preprints:** In December 2026, an 82-page preprint accompanied by partial Lean 4 formalizations claimed an explicit effective $abc$ bound using arithmetic tensor geometry and Witt-vector methods. Independent human review and full Lean verification are ongoing.

---

## 3. Concrete High-Quality Triples & Why $\varepsilon > 0$ Is Necessary

You cannot set $\varepsilon = 0$ with $K_0 = 1$: for example, the famous **Reyssat triple** $(a, b, c) = (2, 3^{10} \cdot 109, 23^5) = (2, 6436341, 6436343)$ has $\mathrm{rad}(abc) = 2 \cdot 3 \cdot 109 \cdot 23 = 15042 \ll c$, giving quality $q = \frac{\log c}{\log \mathrm{rad}(abc)} \approx 1.6299$. Even the tiny triple $(1, 8, 9)$ has $\mathrm{rad}(1 \cdot 8 \cdot 9) = 6 < 9$.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/ABCConjecture.lean`](../../FormalMathArchive/Problems/ABCConjecture.lean).

Currently verified in CI (no unproven placeholders):
- `IsABCTriple`: Formal definition of coprime positive triples $a + b = c$.
- `triple_1_8_9`: Verified witness that $(1, 8, 9)$ is a valid $abc$-triple where $c = 9 > 6 = \mathrm{rad}(1 \cdot 8 \cdot 9)$, proving $K = 1, \varepsilon = 0$ fails.
- `triple_5_27_32`: Verified witness that $(5, 27, 32)$ is a valid $abc$-triple with $\mathrm{rad}(5 \cdot 27 \cdot 32) = 30 < 32$.
- `abc_implies_asymptotic_flt_idea`: Structural lemma relating $c$ to $a^n + b^n$.
