/-!
# Yang–Mills Existence and Mass Gap — Spectral Gap Specification & Lemmas

This module formalizes an abstract quantum Hamiltonian energy spectrum with
unique vacuum `0`, non-negativity, and positive mass gap `Δ > 0`, and proves:
- `massGap_mono`: any positive lower bound `Δ' ≤ Δ` is also a valid mass gap.
- `no_massless_excitations`: a positive mass gap excludes all strictly positive
  energies below `Δ`.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.YangMillsMassGap

/-- Abstract energy spectrum of a non-negative quantum Hamiltonian (scaled to `Int`). -/
structure QuantumSpectrum where
  inSpec : Int → Prop
  vacuum_in_spec : inSpec 0
  nonneg : ∀ E : Int, inSpec E → 0 ≤ E

/-- The spectrum has a strictly positive mass gap `Δ > 0`:
    every energy in `spec(H)` is either `0` (vacuum) or `≥ Δ`. -/
def HasMassGap (H : QuantumSpectrum) (Δ : Int) : Prop :=
  0 < Δ ∧ ∀ E : Int, H.inSpec E → E = 0 ∨ Δ ≤ E

/-- Monotonicity: if `H` has mass gap `Δ`, then it also has any smaller
    positive mass gap `0 < Δ' ≤ Δ`. -/
theorem massGap_mono {H : QuantumSpectrum} {Δ Δ' : Int}
    (hgap : HasMassGap H Δ) (hpos : 0 < Δ') (hle : Δ' ≤ Δ) :
    HasMassGap H Δ' := by
  refine ⟨hpos, ?_⟩
  intro E hE
  cases hgap.2 E hE with
  | inl h0 => exact Or.inl h0
  | inr hge => exact Or.inr (by omega)

/-- A positive mass gap `Δ` forbids any excitation with energy `0 < E < Δ`. -/
theorem no_massless_excitations {H : QuantumSpectrum} {Δ E : Int}
    (hgap : HasMassGap H Δ) (hpos : 0 < E) (hlt : E < Δ) :
    ¬ H.inSpec E := by
  intro hE
  cases hgap.2 E hE with
  | inl h0 => omega
  | inr hge => omega

end FormalMathArchive.YangMillsMassGap
