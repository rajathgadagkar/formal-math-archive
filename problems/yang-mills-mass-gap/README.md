# Yang–Mills Existence and Mass Gap

| Field | Value |
| :--- | :--- |
| **Domain** | Mathematical Physics / Quantum Field Theory |
| **Year Posed** | 2000 (Arthur Jaffe & Edward Witten; Yang–Mills theory 1954) |
| **Mathematical Status** | **Open** *(Millennium Prize Problem)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Lean Module** | [`FormalMathArchive.Problems.YangMillsMassGap`](../../FormalMathArchive/Problems/YangMillsMassGap.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/14j0vHKNIyhEV0shVG_VhtVsimVPmFC-l/view) |

---

## 1. Statement of the Problem

> **Yang–Mills Existence and Mass Gap (Jaffe–Witten, 2000):** Prove that for any compact simple gauge group $G$ (such as $\mathrm{SU}(2)$ or $\mathrm{SU}(3)$), a non-trivial quantum Yang–Mills theory exists on $\mathbb{R}^4$ satisfying the Wightman / Osterwalder–Schrader axioms and has a strictly positive **mass gap** $\Delta > 0$—meaning the Hamiltonian $H \ge 0$ has a unique vacuum state $|0\rangle$ with $H|0\rangle = 0$ and no spectrum in the open interval $(0, \Delta)$:
>
> ```math
> \mathrm{spec}(H) \subseteq \{0\} \cup [\Delta, \infty).
> ```

---

## 2. Historical Timeline

- **1954 — Chen-Ning Yang & Robert Mills:** Generalized Maxwell's $\mathrm{U}(1)$ electromagnetism to non-abelian gauge groups ($\mathrm{SU}(2)$).
- **1973 — Gross, Wilczek, & Politzer:** Discovered **asymptotic freedom** of non-abelian Yang–Mills theories (the coupling shrinks at high energies and grows strong at low energies, explaining quark confinement).
- **1974 — Kenneth Wilson:** Formulated **Lattice Gauge Theory**, giving a rigorous non-perturbative regularized framework on $\varepsilon \mathbb{Z}^4$ and enabling high-precision numerical confirmation of the mass gap.
- **1980s–1990s — Balaban & Constructive QFT:** Established rigorous ultraviolet stability bounds for 3D and 4D Yang–Mills in finite volume; the infinite-volume continuum limit with a mass gap remains unsolved.
- **2000 — Clay Mathematics Institute:** Designated Yang–Mills Existence and Mass Gap as one of the seven Millennium Prize Problems.
- **Current Status:** Remains **open**.

---

## 3. Why It Matters

Quantum Chromodynamics (QCD)—the $\mathrm{SU}(3)$ gauge theory describing the strong nuclear force—is built from classically massless gluons, yet the lightest physical glueball excitations have strictly positive mass $\Delta > 0$ and the force is short-ranged. Proving the mass gap rigorously would place the Standard Model of particle physics on a complete, non-perturbative mathematical foundation.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/YangMillsMassGap.lean`](../../FormalMathArchive/Problems/YangMillsMassGap.lean).

Currently verified in CI (no unproven placeholders):
- Abstract spectral model (`QuantumSpectrum`) with energy predicate `inSpec`, vacuum condition `vacuum_in_spec`, positivity `nonneg`, and `HasMassGap Δ`.
- `massGap_mono`: If a theory has mass gap $\Delta$, it also has any smaller positive mass gap $\Delta' \le \Delta$.
- `no_massless_excitations`: Machine-checked proof that `HasMassGap Δ` excludes all nonzero energies strictly below $\Delta$.
