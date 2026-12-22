/-!
# P vs NP — Reductions, Completeness, and the Collapse Theorem

This module formalizes decision problems, polynomial-time many-one reduction
systems, hardness, completeness, and proves:
- `reducible_refl` and `reducible_trans`: preorder properties of reductions.
- `collapse_of_complete_in_lower`: if a complexity class `P` is closed under
  polynomial-time reductions and contains any `NP`-complete problem, then
  `NP ⊆ P` (and hence `P = NP` whenever `P ⊆ NP`).
- `complete_transfer`: completeness transfers along polynomial-time reductions.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.PvsNP

/-- A decision problem (language) over an input type `α`. -/
abbrev DecisionProblem (α : Type) := α → Prop

/-- A complexity class is a collection of decision problems. -/
abbrev ComplexityClass (α : Type) := DecisionProblem α → Prop

/-- An abstract family of polynomial-time computable reduction functions
    closed under identity and composition. -/
structure ReductionSystem (α : Type) where
  IsPolyFn : (α → α) → Prop
  id_poly : IsPolyFn id
  comp_poly : ∀ {f g : α → α}, IsPolyFn f → IsPolyFn g → IsPolyFn (fun x => g (f x))

/-- `L1` is polynomial-time many-one reducible to `L2` (`L1 ≤_p L2`). -/
def Reducible {α : Type} (R : ReductionSystem α) (L1 L2 : DecisionProblem α) : Prop :=
  ∃ f : α → α, R.IsPolyFn f ∧ ∀ x : α, L1 x ↔ L2 (f x)

/-- Polynomial-time reducibility is reflexive. -/
theorem reducible_refl {α : Type} (R : ReductionSystem α) (L : DecisionProblem α) :
    Reducible R L L :=
  ⟨id, R.id_poly, fun _ => Iff.rfl⟩

/-- Polynomial-time reducibility is transitive. -/
theorem reducible_trans {α : Type} (R : ReductionSystem α)
    {L1 L2 L3 : DecisionProblem α}
    (h12 : Reducible R L1 L2) (h23 : Reducible R L2 L3) :
    Reducible R L1 L3 := by
  rcases h12 with ⟨f, hf, hiff1⟩
  rcases h23 with ⟨g, hg, hiff2⟩
  exact ⟨fun x => g (f x), R.comp_poly hf hg, fun x => (hiff1 x).trans (hiff2 (f x))⟩

/-- A problem `L` is `C`-hard if every problem in `C` reduces to `L`. -/
def HardFor {α : Type} (R : ReductionSystem α) (C : ComplexityClass α)
    (L : DecisionProblem α) : Prop :=
  ∀ A : DecisionProblem α, C A → Reducible R A L

/-- A problem `L` is `C`-complete if `L ∈ C` and `L` is `C`-hard. -/
def CompleteFor {α : Type} (R : ReductionSystem α) (C : ComplexityClass α)
    (L : DecisionProblem α) : Prop :=
  C L ∧ HardFor R C L

/-- A complexity class `C` is closed under polynomial-time reductions. -/
def ClosedUnderReduction {α : Type} (R : ReductionSystem α) (C : ComplexityClass α) : Prop :=
  ∀ {L1 L2 : DecisionProblem α}, Reducible R L1 L2 → C L2 → C L1

/-- Foundational Cook–Levin Collapse Theorem:
    If `P` is closed under polynomial-time reductions and contains any
    `NP`-complete problem `L`, then `NP ⊆ P` (and if `P ⊆ NP`, then `P = NP`). -/
theorem collapse_of_complete_in_lower {α : Type} (R : ReductionSystem α)
    {P NP : ComplexityClass α}
    (hP_closed : ClosedUnderReduction R P)
    (hP_sub_NP : ∀ L, P L → NP L)
    {L : DecisionProblem α}
    (hL_complete : CompleteFor R NP L)
    (hL_in_P : P L) :
    ∀ A : DecisionProblem α, P A ↔ NP A := by
  intro A
  constructor
  · exact hP_sub_NP A
  · intro hA_in_NP
    have hred : Reducible R A L := hL_complete.2 A hA_in_NP
    exact hP_closed hred hL_in_P

/-- Completeness transfers along polynomial-time reductions. -/
theorem complete_transfer {α : Type} (R : ReductionSystem α)
    {C : ComplexityClass α} {L1 L2 : DecisionProblem α}
    (h1 : CompleteFor R C L1) (h2_in : C L2) (hred : Reducible R L1 L2) :
    CompleteFor R C L2 := by
  refine ⟨h2_in, ?_⟩
  intro A hA
  exact reducible_trans R (h1.2 A hA) hred

end FormalMathArchive.PvsNP
