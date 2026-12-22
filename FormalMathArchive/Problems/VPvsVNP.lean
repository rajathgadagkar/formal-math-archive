/-!
# VP vs VNP — Determinant vs Permanent & Characteristic-2 Collapse

This module formalizes the 2×2 determinant and permanent over `Int` and proves:
- `perm2_sub_det2`: `perm2 a b c d - det2 a b c d = 2 * (b * c)`.
- `det2_eq_perm2_mod2`: `det2` and `perm2` are congruent modulo `2`, explaining
  why Valiant's separation `VP ≠ VNP` requires `char(F) ≠ 2`.
- `det2_ne_perm2_witness`: explicit integer matrix where `det ≠ perm`.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.VPvsVNP

/-- Determinant of a 2×2 integer matrix `[[a, b], [c, d]]`. -/
def det2 (a b c d : Int) : Int :=
  a * d - b * c

/-- Permanent of a 2×2 integer matrix `[[a, b], [c, d]]`. -/
def perm2 (a b c d : Int) : Int :=
  a * d + b * c

/-- Exact difference between the 2×2 permanent and determinant. -/
theorem perm2_sub_det2 (a b c d : Int) :
    perm2 a b c d - det2 a b c d = 2 * (b * c) := by
  unfold perm2 det2
  omega

/-- Characteristic-2 collapse: for every 2×2 integer matrix, `det(M) ≡ perm(M) (mod 2)`. -/
theorem det2_eq_perm2_mod2 (a b c d : Int) :
    det2 a b c d % 2 = perm2 a b c d % 2 := by
  unfold det2 perm2
  omega

/-- In characteristic 0, determinant and permanent are distinct polynomials:
    for the all-ones 2×2 matrix, `det = 0 ≠ 2 = perm`. -/
theorem det2_ne_perm2_witness : det2 1 1 1 1 ≠ perm2 1 1 1 1 := by
  decide

end FormalMathArchive.VPvsVNP
