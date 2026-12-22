/-!
# Fermat's Last Theorem — Formal Statement & Exponent Reduction Lemmas

This module defines `FermatsLastTheoremFor n` and `FermatsLastTheorem`, and
provides machine-checked proofs of:
- `flt_of_dvd`: if FLT holds for `d` and `d ∣ n`, then FLT holds for `n`.
- `pythagorean_triple_exists`: `n > 2` is sharp (`3^2 + 4^2 = 5^2`).
- `flt_for_mul_four`: all multiples of `4` reduce to the `n = 4` case.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.FermatsLastTheorem

/-- Fermat's Last Theorem for a fixed exponent `n`. -/
def FermatsLastTheoremFor (n : Nat) : Prop :=
  ∀ a b c : Nat, 0 < a → 0 < b → 0 < c → a ^ n + b ^ n ≠ c ^ n

/-- Fermat's Last Theorem: for every integer `n > 2`, there are no positive
    integer solutions to `a^n + b^n = c^n`. -/
def FermatsLastTheorem : Prop :=
  ∀ n : Nat, 2 < n → FermatsLastTheoremFor n

/-- Helper: any positive natural number raised to any natural power is positive. -/
theorem pos_pow {a : Nat} (ha : 0 < a) : ∀ k : Nat, 0 < a ^ k
  | 0 => by decide
  | k + 1 => Nat.mul_pos (pos_pow ha k) ha

/-- Exponent-divisibility reduction: if Fermat's Last Theorem holds for `d`
    and `d ∣ n`, then it holds for `n`. -/
theorem flt_of_dvd {d n : Nat} (hd : d ∣ n) (hflt : FermatsLastTheoremFor d) :
    FermatsLastTheoremFor n := by
  let ⟨k, hk⟩ := hd
  subst hk
  intro a b c ha hb hc heq
  have h1 : (a ^ k) ^ d + (b ^ k) ^ d = (c ^ k) ^ d := by
    rw [← Nat.pow_mul, ← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm k d]
    exact heq
  exact hflt (a ^ k) (b ^ k) (c ^ k) (pos_pow ha k) (pos_pow hb k) (pos_pow hc k) h1

/-- Sharpness of `n > 2`: for `n = 2`, the Pythagorean triple `(3, 4, 5)`
    satisfies `3^2 + 4^2 = 5^2`. -/
theorem pythagorean_triple_exists : ¬ FermatsLastTheoremFor 2 := by
  intro h
  have h345 := h 3 4 5 (by decide) (by decide) (by decide)
  exact h345 (by decide)

/-- Every multiple of `4` reduces directly to the `n = 4` case. -/
theorem flt_for_mul_four (h4 : FermatsLastTheoremFor 4) (k : Nat) :
    FermatsLastTheoremFor (4 * k) :=
  flt_of_dvd ⟨k, rfl⟩ h4

end FormalMathArchive.FermatsLastTheorem
