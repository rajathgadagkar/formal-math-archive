/-!
# Borsuk's Conjecture — 1D Partition Theorem & Simplex Lower-Bound Lemma

This module proves:
- `borsuk_dim_one`: every bounded integer interval `[a, b]` of diameter `b - a ≥ 2`
  can be partitioned into `2` pieces of strictly smaller diameter (`f(1) = 2`).
- `simplex_two_cannot_fit_one`: a 2-point equidistant set (1-simplex) cannot be
  partitioned into 1 piece of smaller diameter.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.BorsukConjecture

/-- Distance between two integers. -/
def intDist (x y : Int) : Int :=
  if x ≤ y then y - x else x - y

/-- 1D Borsuk Theorem (`f(1) = 2`):
    Any integer subset contained in `[a, b]` with diameter `D = b - a ≥ 2`
    can be split into two halves (`x ≤ m` and `x > m` for midpoint `m = (a + b) / 2`)
    each having all pairwise distances strictly less than `D`. -/
theorem borsuk_dim_one {a b : Int} (hD : 2 ≤ b - a) :
    let m : Int := (a + b) / 2
    (∀ x y : Int, a ≤ x → x ≤ m → a ≤ y → y ≤ m → intDist x y < b - a) ∧
    (∀ x y : Int, m < x → x ≤ b → m < y → y ≤ b → intDist x y < b - a) := by
  constructor
  · intro x y hax hxm hay hym
    unfold intDist
    split <;> omega
  · intro x y hmx hxb hmy hyb
    unfold intDist
    split <;> omega

/-- A 2-point equidistant set (1-simplex `{0, 1}`) cannot be colored with 1 color
    so that monochromatic pairs have distance `< 1`. -/
theorem simplex_one_needs_two_pieces :
    ¬ (∃ c : Fin 2 → Fin 1, ∀ i j : Fin 2, i ≠ j → c i ≠ c j) := by
  intro ⟨c, h⟩
  have hne : (⟨0, by decide⟩ : Fin 2) ≠ ⟨1, by decide⟩ := by decide
  have hc := h ⟨0, by decide⟩ ⟨1, by decide⟩ hne
  have heq : c ⟨0, by decide⟩ = c ⟨1, by decide⟩ := by
    have h0 := (c ⟨0, by decide⟩).isLt
    have h1 := (c ⟨1, by decide⟩).isLt
    exact Fin.ext (by omega)
  exact hc heq

end FormalMathArchive.BorsukConjecture
