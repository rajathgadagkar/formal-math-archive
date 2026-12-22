/-!
# The Köthe Conjecture — Ring-Theoretic Specification & Commutative Case

This module formalizes associative rings, nilpotent elements, nil left and
two-sided ideals, and Köthe's Conjecture, and proves that Köthe's Conjecture
holds immediately for every commutative ring (`kothe_for_commutative`).

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.KotheConjecture

/-- An associative (not necessarily unital or commutative) ring. -/
structure AssocRing (R : Type) where
  zero : R
  add : R → R → R
  neg : R → R
  mul : R → R → R
  mul_zero : ∀ x : R, mul x zero = zero
  zero_mul : ∀ x : R, mul zero x = zero

/-- `k`-th power of `x` (for `k + 1 ≥ 1`). -/
def powSucc {R : Type} (S : AssocRing R) (x : R) : Nat → R
  | 0 => x
  | k + 1 => S.mul (powSucc S x k) x

/-- An element `x` is nilpotent if `x^(k+1) = 0` for some `k`. -/
def IsNilpotent {R : Type} (S : AssocRing R) (x : R) : Prop :=
  ∃ k : Nat, powSucc S x k = S.zero

/-- `I` is a left ideal of `R`. -/
def IsLeftIdeal {R : Type} (S : AssocRing R) (I : R → Prop) : Prop :=
  I S.zero ∧
  (∀ x y : R, I x → I y → I (S.add x y)) ∧
  (∀ r x : R, I x → I (S.mul r x))

/-- `I` is a two-sided ideal of `R`. -/
def IsTwoSidedIdeal {R : Type} (S : AssocRing R) (I : R → Prop) : Prop :=
  IsLeftIdeal S I ∧ (∀ x r : R, I x → I (S.mul x r))

/-- An ideal is nil if every element in it is nilpotent. -/
def IsNil {R : Type} (S : AssocRing R) (I : R → Prop) : Prop :=
  ∀ x : R, I x → IsNilpotent S x

/-- An ideal is nonzero if it contains a nonzero element. -/
def IsNonzero {R : Type} (S : AssocRing R) (I : R → Prop) : Prop :=
  ∃ x : R, I x ∧ x ≠ S.zero

/-- Köthe's Conjecture for a ring `R`: if `R` has no nonzero nil two-sided ideal,
    then `R` has no nonzero nil left ideal. -/
def KotheFor {R : Type} (S : AssocRing R) : Prop :=
  (∀ I : R → Prop, IsTwoSidedIdeal S I → IsNil S I → ¬ IsNonzero S I) →
  (∀ I : R → Prop, IsLeftIdeal S I → IsNil S I → ¬ IsNonzero S I)

/-- `0` is nilpotent in every associative ring. -/
theorem nilpotent_zero {R : Type} (S : AssocRing R) : IsNilpotent S S.zero :=
  ⟨0, rfl⟩

/-- In a commutative ring, every left ideal is automatically two-sided. -/
theorem commutative_leftIdeal_is_twoSided {R : Type} (S : AssocRing R)
    (hcomm : ∀ x y : R, S.mul x y = S.mul y x)
    {I : R → Prop} (hI : IsLeftIdeal S I) :
    IsTwoSidedIdeal S I := by
  refine ⟨hI, ?_⟩
  intro x r hx
  rw [hcomm x r]
  exact hI.2.2 r x hx

/-- Köthe's Conjecture holds unconditionally for all commutative rings. -/
theorem kothe_for_commutative {R : Type} (S : AssocRing R)
    (hcomm : ∀ x y : R, S.mul x y = S.mul y x) :
    KotheFor S := by
  intro hnoTwo I hleft hnil
  exact hnoTwo I (commutative_leftIdeal_is_twoSided S hcomm hleft) hnil

end FormalMathArchive.KotheConjecture
