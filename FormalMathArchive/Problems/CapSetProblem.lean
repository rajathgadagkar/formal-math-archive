/-!
# The Cap Set Problem — F_3^n Formalization & Verified Base Cases

This module defines the finite field `F_3` (`Z3`), the vector space `VecF3 n`,
3-term arithmetic progressions, and cap sets, and proves:
- `z3_three_ap_iff`: in `F_3`, `x + z = 2y ↔ x + y + z = 0`.
- `capSet_subset`: every subset of a cap set is a cap set.
- `dim1_cap_size_two`: `{0, 1}` is a valid cap set in `F_3^1`.
- `dim1_all_not_capSet`: all of `F_3^1` (size 3) is not a cap set.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.CapSetProblem

/-- The finite field with 3 elements, `F_3 = {0, 1, 2}`. -/
inductive Z3 where
  | zero
  | one
  | two
  deriving DecidableEq, Repr

namespace Z3

def add : Z3 → Z3 → Z3
  | zero, b => b
  | a, zero => a
  | one, one => two
  | one, two => zero
  | two, one => zero
  | two, two => one

/-- In `F_3`, three elements satisfy `x + z = y + y` if and only if `x + y + z = 0`. -/
theorem three_ap_iff (x y z : Z3) :
    add x z = add y y ↔ add (add x y) z = zero := by
  cases x <;> cases y <;> cases z <;> decide

end Z3

/-- Vectors in `F_3^n`. -/
abbrev VecF3 (n : Nat) := Fin n → Z3

/-- Three vectors in `F_3^n` form a non-trivial 3-term arithmetic progression
    (an affine line) if they are not all equal and sum to `0` coordinatewise. -/
def Is3AP {n : Nat} (x y z : VecF3 n) : Prop :=
  (x ≠ y ∨ y ≠ z) ∧ ∀ i : Fin n, Z3.add (Z3.add (x i) (y i)) (z i) = Z3.zero

/-- A subset `A ⊆ F_3^n` is a cap set if it contains no non-trivial 3-term AP. -/
def IsCapSet {n : Nat} (A : VecF3 n → Prop) : Prop :=
  ∀ x y z : VecF3 n, A x → A y → A z → ¬ Is3AP x y z

/-- Every subset of a cap set is a cap set. -/
theorem capSet_subset {n : Nat} {A B : VecF3 n → Prop}
    (hsub : ∀ x, A x → B x) (hB : IsCapSet B) : IsCapSet A :=
  fun x y z hx hy hz => hB x y z (hsub x hx) (hsub y hy) (hsub z hz)

/-- In dimension `n = 1`, the 2-element set `{0, 1}` is a cap set. -/
theorem dim1_cap_size_two :
    IsCapSet (fun v : VecF3 1 => v ⟨0, by decide⟩ ≠ Z3.two) := by
  intro x y z hx hy hz ⟨hne, hsum⟩
  have h0 := hsum ⟨0, by decide⟩
  cases hxv : x ⟨0, by decide⟩ <;>
  cases hyv : y ⟨0, by decide⟩ <;>
  cases hzv : z ⟨0, by decide⟩
  all_goals
    try (exfalso; exact hx hxv)
    try (exfalso; exact hy hyv)
    try (exfalso; exact hz hzv)
    try (rw [hxv, hyv, hzv] at h0; cases h0)
  · cases hne with
    | inl hxy =>
      apply hxy
      funext i
      have hiLt := i.isLt
      have hi : i = ⟨0, by decide⟩ := Fin.ext (by omega)
      rw [hi, hxv, hyv]
    | inr hyz =>
      apply hyz
      funext i
      have hiLt := i.isLt
      have hi : i = ⟨0, by decide⟩ := Fin.ext (by omega)
      rw [hi, hyv, hzv]
  · cases hne with
    | inl hxy =>
      apply hxy
      funext i
      have hiLt := i.isLt
      have hi : i = ⟨0, by decide⟩ := Fin.ext (by omega)
      rw [hi, hxv, hyv]
    | inr hyz =>
      apply hyz
      funext i
      have hiLt := i.isLt
      have hi : i = ⟨0, by decide⟩ := Fin.ext (by omega)
      rw [hi, hyv, hzv]

/-- In dimension `n = 1`, the full space `F_3^1` (size 3) is NOT a cap set. -/
theorem dim1_all_not_capSet : ¬ IsCapSet (fun _ : VecF3 1 => True) := by
  intro hcap
  let x : VecF3 1 := fun _ => Z3.zero
  let y : VecF3 1 := fun _ => Z3.one
  let z : VecF3 1 := fun _ => Z3.two
  apply hcap x y z trivial trivial trivial
  constructor
  · left
    intro heq
    have h0 : x ⟨0, by decide⟩ = y ⟨0, by decide⟩ := congrFun heq ⟨0, by decide⟩
    cases h0
  · intro i
    rfl

end FormalMathArchive.CapSetProblem
