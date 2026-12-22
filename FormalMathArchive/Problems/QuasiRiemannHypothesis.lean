import FormalMathArchive.Problems.RiemannHypothesis

/-!
# Quasi-Riemann Hypothesis — Half-Plane Bounds & Implication from RH

This module formalizes exact rational half-plane bounds `Re(ρ) ≤ θNum / θDen`
for non-trivial zeros of `ζ(s)` and proves:
- `quasiRH_mono`: monotonicity in `θ`.
- `rh_implies_quasiRH`: the full Riemann Hypothesis (`θ = 1/2`) implies
  `QuasiRH` for every `θ ≥ 1/2`.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.QuasiRiemannHypothesis

open FormalMathArchive.RiemannHypothesis

/-- Rational bound `Re(p) ≤ θNum / θDen` (cleared denominators: `p.reNum * θDen ≤ θNum * p.reDen`). -/
def reLeRat (p : CriticalPoint) (θNum : Int) (θDen : Nat) : Prop :=
  p.reNum * (θDen : Int) ≤ θNum * (p.reDen : Int)

/-- The Quasi-Riemann Hypothesis for threshold `θ = θNum / θDen`:
    all non-trivial zeros satisfy `Re(ρ) ≤ θ`. -/
def QuasiRH (isNonTrivialZero : CriticalPoint → Prop) (θNum : Int) (θDen : Nat) : Prop :=
  ∀ p : CriticalPoint, isNonTrivialZero p → reLeRat p θNum θDen

/-- Monotonicity: if `θ1 ≤ θ2` (with same positive denominator `d`), then
    `QuasiRH θ1` implies `QuasiRH θ2`. -/
theorem quasiRH_mono {isNonTrivialZero : CriticalPoint → Prop}
    {θ1 θ2 : Int} {d : Nat} (hle : θ1 ≤ θ2)
    (hq : QuasiRH isNonTrivialZero θ1 d) :
    QuasiRH isNonTrivialZero θ2 d := by
  intro p hp
  have h1 := hq p hp
  unfold reLeRat at *
  have hden : (0 : Int) ≤ (p.reDen : Int) := Int.natCast_nonneg p.reDen
  have hmul : θ1 * (p.reDen : Int) ≤ θ2 * (p.reDen : Int) :=
    Int.mul_le_mul_of_nonneg_right hle hden
  omega

/-- The full Riemann Hypothesis (`Re(ρ) = 1/2`) implies `QuasiRH` for every
    threshold `θNum / θDen ≥ 1/2` (i.e., `θDen ≤ 2 * θNum`). -/
theorem rh_implies_quasiRH {isNonTrivialZero : CriticalPoint → Prop}
    {θNum : Int} {θDen : Nat} (hge : (θDen : Int) ≤ 2 * θNum)
    (hrh : RiemannHypothesisFor isNonTrivialZero) :
    QuasiRH isNonTrivialZero θNum θDen := by
  intro p hp
  have hon : 2 * p.reNum = (p.reDen : Int) := hrh p hp
  unfold reLeRat
  have hden : (0 : Int) ≤ (p.reDen : Int) := Int.natCast_nonneg p.reDen
  have h1 : (p.reDen : Int) * (θDen : Int) ≤ (p.reDen : Int) * (2 * θNum) :=
    Int.mul_le_mul_of_nonneg_left hge hden
  have h2 : (p.reDen : Int) * (θDen : Int) = 2 * (p.reNum * (θDen : Int)) := by
    rw [← hon]
    simp only [Int.mul_assoc]
  have h3 : (p.reDen : Int) * (2 * θNum) = 2 * (θNum * (p.reDen : Int)) := by
    rw [Int.mul_comm (p.reDen : Int) (2 * θNum), Int.mul_assoc]
  omega

end FormalMathArchive.QuasiRiemannHypothesis
