/-!
# Birch and Swinnerton-Dyer Conjecture — Elliptic Curve Model & Rank Specification

This module defines short Weierstrass elliptic curves over `Int`, their
discriminant, point membership, and the abstract BSD rank-equality predicate,
verifying the classic congruent-number curve `y^2 = x^3 - x`.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.BirchSwinnertonDyer

/-- A short Weierstrass curve `y^2 = x^3 + A*x + B` with integer coefficients. -/
structure WeierstrassCurve where
  A : Int
  B : Int
  deriving DecidableEq, Repr

/-- Discriminant `Δ = -16 * (4 A^3 + 27 B^2)`. -/
def discriminant (E : WeierstrassCurve) : Int :=
  -16 * (4 * (E.A * E.A * E.A) + 27 * (E.B * E.B))

/-- Non-singularity condition `Δ ≠ 0`. -/
def isNonSingular (E : WeierstrassCurve) : Prop :=
  discriminant E ≠ 0

/-- An integer point `(x, y)` lies on `E`. -/
def onCurve (E : WeierstrassCurve) (x y : Int) : Prop :=
  y * y = x * x * x + E.A * x + E.B

/-- The congruent-number elliptic curve `E : y^2 = x^3 - x`. -/
def congruentCurve : WeierstrassCurve :=
  { A := -1, B := 0 }

/-- `y^2 = x^3 - x` is non-singular (`Δ = 64 ≠ 0`). -/
theorem congruent_curve_nonsingular : isNonSingular congruentCurve := by
  unfold isNonSingular discriminant congruentCurve
  decide

/-- `(0, 0)` lies on `y^2 = x^3 - x`. -/
theorem origin_on_congruent_curve : onCurve congruentCurve 0 0 := by
  unfold onCurve congruentCurve
  decide

/-- `(1, 0)` lies on `y^2 = x^3 - x`. -/
theorem unit_on_congruent_curve : onCurve congruentCurve 1 0 := by
  unfold onCurve congruentCurve
  decide

/-- Abstract rank part of the Birch and Swinnerton-Dyer Conjecture. -/
def BSDRankConjecture (algRank anRank : WeierstrassCurve → Nat) : Prop :=
  ∀ E : WeierstrassCurve, isNonSingular E → algRank E = anRank E

/-- Under BSD, algebraic rank and analytic rank have identical parity. -/
theorem bsd_parity_agreement {algRank anRank : WeierstrassCurve → Nat}
    (hbsd : BSDRankConjecture algRank anRank)
    (E : WeierstrassCurve) (hns : isNonSingular E) :
    algRank E % 2 = anRank E % 2 := by
  rw [hbsd E hns]

end FormalMathArchive.BirchSwinnertonDyer
