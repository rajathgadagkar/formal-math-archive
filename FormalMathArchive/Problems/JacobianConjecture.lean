/-!
# The Jacobian Conjecture — Structural Formalization & Dimension Lifting

This module formalizes:
- An abstract differential map system with a chain-rule Jacobian determinant.
- The easy direction: every invertible polynomial map has an invertible
  Jacobian determinant (`det_invertible_of_polyAutomorphism`).
- Closure of polynomial automorphisms under composition (`polyAutomorphism_comp`).
- Dimension lifting (`dimension_lifting_counterexample`): a non-bijective map
  in dimension `m` lifts to a non-bijective map in any higher dimension `m + k`.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.JacobianConjecture

/-- Bijectivity of a function (self-contained in Lean 4 core). -/
def IsBijective {α β : Type} (f : α → β) : Prop :=
  (∀ x1 x2 : α, f x1 = f x2 → x1 = x2) ∧ (∀ y : β, ∃ x : α, f x = y)

/-- An abstract category-like system of endomorphisms equipped with a
    multiplicative Jacobian determinant obeying the chain rule. -/
structure DiffMapSystem (Map : Type) (Scalar : Type) where
  idMap : Map
  comp : Map → Map → Map
  det : Map → Scalar
  one : Scalar
  mul : Scalar → Scalar → Scalar
  det_id : det idMap = one
  det_comp : ∀ f g : Map, det (comp f g) = mul (det f) (det g)
  comp_assoc : ∀ f g h : Map, comp (comp f g) h = comp f (comp g h)
  comp_id : ∀ f : Map, comp f idMap = f
  id_comp : ∀ f : Map, comp idMap f = f

/-- A map `f` is a polynomial automorphism if it admits a two-sided inverse. -/
def IsPolyAutomorphism {Map Scalar : Type} (S : DiffMapSystem Map Scalar) (f : Map) : Prop :=
  ∃ g : Map, S.comp g f = S.idMap ∧ S.comp f g = S.idMap

/-- A scalar `s` is invertible (a unit) if it admits a two-sided multiplicative inverse. -/
def IsUnitScalar {Map Scalar : Type} (S : DiffMapSystem Map Scalar) (s : Scalar) : Prop :=
  ∃ t : Scalar, S.mul t s = S.one ∧ S.mul s t = S.one

/-- The Jacobian Conjecture for a given system: every map with unit Jacobian
    determinant is a polynomial automorphism. -/
def JacobianConjectureFor {Map Scalar : Type} (S : DiffMapSystem Map Scalar) : Prop :=
  ∀ f : Map, IsUnitScalar S (S.det f) → IsPolyAutomorphism S f

/-- Easy direction (Chain Rule): every polynomial automorphism has a unit
    Jacobian determinant. -/
theorem det_invertible_of_polyAutomorphism {Map Scalar : Type}
    (S : DiffMapSystem Map Scalar) {f : Map} (hf : IsPolyAutomorphism S f) :
    IsUnitScalar S (S.det f) := by
  let ⟨g, hgf, hfg⟩ := hf
  refine ⟨S.det g, ?_, ?_⟩
  · rw [← S.det_comp g f, hgf, S.det_id]
  · rw [← S.det_comp f g, hfg, S.det_id]

/-- The composition of two polynomial automorphisms is a polynomial automorphism. -/
theorem polyAutomorphism_comp {Map Scalar : Type}
    (S : DiffMapSystem Map Scalar) {f g : Map}
    (hf : IsPolyAutomorphism S f) (hg : IsPolyAutomorphism S g) :
    IsPolyAutomorphism S (S.comp f g) := by
  let ⟨fInv, hfl, hfr⟩ := hf
  let ⟨gInv, hgl, hgr⟩ := hg
  refine ⟨S.comp gInv fInv, ?_, ?_⟩
  · calc
      S.comp (S.comp gInv fInv) (S.comp f g)
          = S.comp gInv (S.comp fInv (S.comp f g)) := S.comp_assoc gInv fInv (S.comp f g)
      _ = S.comp gInv (S.comp (S.comp fInv f) g) := by rw [← S.comp_assoc fInv f g]
      _ = S.comp gInv (S.comp S.idMap g) := by rw [hfl]
      _ = S.comp gInv g := by rw [S.id_comp g]
      _ = S.idMap := hgl
  · calc
      S.comp (S.comp f g) (S.comp gInv fInv)
          = S.comp f (S.comp g (S.comp gInv fInv)) := S.comp_assoc f g (S.comp gInv fInv)
      _ = S.comp f (S.comp (S.comp g gInv) fInv) := by rw [← S.comp_assoc g gInv fInv]
      _ = S.comp f (S.comp S.idMap fInv) := by rw [hgr]
      _ = S.comp f fInv := by rw [S.id_comp fInv]
      _ = S.idMap := hfr

/-- Dimension lifting: if `f : α → α` is not bijective, then extending `f` by
    the identity on any nonempty factor `β` yields a non-bijective map on `α × β`. -/
theorem dimension_lifting_counterexample {α β : Type} (b0 : β)
    {f : α → α} (hnot : ¬ IsBijective f) :
    ¬ IsBijective (fun p : α × β => (f p.1, p.2)) := by
  intro hbij
  apply hnot
  constructor
  · intro x1 x2 heq
    have hpair : (f x1, b0) = (f x2, b0) := congrArg (fun a => (a, b0)) heq
    have hinj := hbij.1 (x1, b0) (x2, b0) hpair
    exact congrArg Prod.fst hinj
  · intro y
    let ⟨p, hxy⟩ := hbij.2 (y, b0)
    exact ⟨p.1, congrArg Prod.fst hxy⟩

end FormalMathArchive.JacobianConjecture
