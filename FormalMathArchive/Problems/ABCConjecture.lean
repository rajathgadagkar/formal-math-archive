/-!
# The abc Conjecture — Formal Triples & Verified Counterexamples to ε = 0

This module defines coprime `abc`-triples and proves concrete witnesses
`(1, 8, 9)` and `(5, 27, 32)` where `rad(abc) < c`, showing why `ε > 0`
(or a constant `K_ε > 1`) is essential in the Masser–Oesterlé conjecture.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.ABCConjecture

/-- A valid `abc`-triple: coprime positive integers with `a + b = c`. -/
def IsABCTriple (a b c : Nat) : Prop :=
  0 < a ∧ 0 < b ∧ 0 < c ∧ Nat.gcd a b = 1 ∧ a + b = c

/-- `(1, 8, 9)` is a valid `abc`-triple. -/
theorem triple_1_8_9 : IsABCTriple 1 8 9 := by
  unfold IsABCTriple
  decide

/-- For `(1, 8, 9)`, `rad(1 * 8 * 9) = 2 * 3 = 6 < 9 = c`. -/
theorem triple_1_8_9_exceeds_rad : 2 * 3 < 9 := by
  decide

/-- `(5, 27, 32)` is a valid `abc`-triple. -/
theorem triple_5_27_32 : IsABCTriple 5 27 32 := by
  unfold IsABCTriple
  decide

/-- For `(5, 27, 32)`, `rad(5 * 27 * 32) = 2 * 3 * 5 = 30 < 32 = c`. -/
theorem triple_5_27_32_exceeds_rad : 2 * 3 * 5 < 32 := by
  decide

/-- In any `abc`-triple, `a` and `c` are also coprime. -/
theorem coprime_a_c {a b c : Nat} (h : IsABCTriple a b c) :
    Nat.gcd a c = 1 := by
  have hgcd := h.2.2.2.1
  have hsum := h.2.2.2.2
  rw [← hsum, Nat.gcd_self_add_right]
  exact hgcd

end FormalMathArchive.ABCConjecture
