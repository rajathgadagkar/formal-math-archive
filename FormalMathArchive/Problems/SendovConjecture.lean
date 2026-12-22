/-!
# Sendov's Conjecture — Exact Disk Model & Verified Degree-2 Base Case

This module formalizes points in an integer-scaled closed disk of radius `R`
and proves the degree-2 case of Sendov's Conjecture (`sendov_degree_two`):
for any two roots `r1, r2` in the closed disk of radius `R`, their midpoint
(the unique critical point of `(z - r1)(z - r2)`) lies within distance `R`
of both roots.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.SendovConjecture

/-- A point in the plane with integer coordinates (representing rational points
    after clearing a common denominator `R`). -/
structure DiskPoint where
  x : Int
  y : Int

/-- Squared Euclidean norm `x^2 + y^2`. -/
def normSq (p : DiskPoint) : Int :=
  p.x * p.x + p.y * p.y

/-- Squared Euclidean distance `(p.x - q.x)^2 + (p.y - q.y)^2`. -/
def distSq (p q : DiskPoint) : Int :=
  (p.x - q.x) * (p.x - q.x) + (p.y - q.y) * (p.y - q.y)

/-- `p` lies in the closed disk of radius `R`. -/
def inClosedDisk (R : Int) (p : DiskPoint) : Prop :=
  normSq p ≤ R * R

/-- Helper: every integer square is non-negative. -/
theorem sq_nonneg (a : Int) : 0 ≤ a * a := by
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  · have hneg : 0 ≤ -a := by omega
    have hmul : 0 ≤ (-a) * (-a) := Int.mul_nonneg hneg hneg
    rw [Int.neg_mul_neg] at hmul
    exact hmul

/-- Parallelogram inequality for integers: `(b - a)^2 ≤ 2 a^2 + 2 b^2`. -/
theorem sq_sub_le_two_sq (a b : Int) :
    (b - a) * (b - a) ≤ 2 * (a * a) + 2 * (b * b) := by
  have hnn : 0 ≤ (a + b) * (a + b) := sq_nonneg (a + b)
  have h1 : (a + b) * (a + b) = a * a + a * b + b * a + b * b := by
    simp only [Int.add_mul, Int.mul_add]
    omega
  have h2 : (b - a) * (b - a) = b * b - b * a - a * b + a * a := by
    simp only [Int.sub_mul, Int.mul_sub]
    omega
  have hcomm : b * a = a * b := Int.mul_comm b a
  omega

/-- Degree-2 Sendov Conjecture (exact cleared-denominator form):
    For `p(z) = (z - r1)(z - r2)` with `|r1| ≤ R` and `|r2| ≤ R`,
    the unique critical point `c = (r1 + r2) / 2` satisfies `|c - r1| ≤ R`,
    equivalently `|r2 - r1|^2 ≤ 4 R^2`. -/
theorem sendov_degree_two {R : Int} {r1 r2 : DiskPoint}
    (h1 : inClosedDisk R r1) (h2 : inClosedDisk R r2) :
    distSq r2 r1 ≤ 4 * (R * R) := by
  unfold inClosedDisk normSq at h1 h2
  unfold distSq
  have hx := sq_sub_le_two_sq r1.x r2.x
  have hy := sq_sub_le_two_sq r1.y r2.y
  omega

end FormalMathArchive.SendovConjecture
