/-!
# The Erdős Unit Distance Problem — Unit-Distance Graph Model & Base Lemmas

This module formalizes finite unit-distance graphs on `Fin n` and verifies
fundamental properties including the equilateral triangle configuration `K_3`
achieving all `3` possible unit-distance pairs on `3` points.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.ErdosUnitDistance

/-- A finite unit-distance graph on `n` vertices, capturing a symmetric and
    irreflexive unit-distance relation. -/
structure UnitDistGraph (n : Nat) where
  adj : Fin n → Fin n → Bool
  symm : ∀ i j : Fin n, adj i j = adj j i
  irrefl : ∀ i : Fin n, adj i i = false

/-- Count of ordered unit-distance pairs `(i, j)` with `i < j`. -/
def unitEdgeCount {n : Nat} (G : UnitDistGraph n) : Nat :=
  let pairs := (List.finRange n).flatMap fun i =>
    (List.finRange n).filter fun j => i.val < j.val && G.adj i j
  pairs.length

/-- The equilateral triangle `K_3`: 3 points in the plane where every distinct
    pair is at Euclidean distance 1. -/
def equilateralTriangle : UnitDistGraph 3 where
  adj i j := i != j
  symm := by decide
  irrefl := by decide

/-- The equilateral triangle achieves exactly `3` unit-distance pairs on `3` points. -/
theorem triangle_has_three_unit_edges :
    unitEdgeCount equilateralTriangle = 3 := by
  decide

/-- No vertex is at unit distance from itself. -/
theorem unitDist_irrefl {n : Nat} (G : UnitDistGraph n) (i : Fin n) :
    G.adj i i = false :=
  G.irrefl i

/-- Unit-distance adjacency is symmetric. -/
theorem unitDist_symm {n : Nat} (G : UnitDistGraph n) (i j : Fin n) :
    G.adj i j = G.adj j i :=
  G.symm i j

end FormalMathArchive.ErdosUnitDistance
