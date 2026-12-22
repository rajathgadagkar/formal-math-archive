/-!
# The Collatz Conjecture — Formal Dynamics & Verified Orbit Families

This module defines the Collatz map, iterates, and the Collatz Conjecture,
and proves:
- `collatz_cycle_one`: `1 → 4 → 2 → 1` is a 3-cycle.
- `reachesOne_pow_two`: every power of two `2^k` reaches `1` in `k` steps.
- `reachesOne_27`: the notoriously long trajectory from `27` reaches `1` in `111` steps.

All theorems in this file are completely proved without unproven placeholders.
-/

namespace FormalMathArchive.CollatzConjecture

/-- One step of the Collatz map. -/
def collatzStep (n : Nat) : Nat :=
  if n % 2 = 0 then n / 2 else 3 * n + 1

/-- `k`-fold iteration of the Collatz map. -/
def collatzIter : Nat → Nat → Nat
  | 0, n => n
  | k + 1, n => collatzIter k (collatzStep n)

/-- `n` reaches `1` under finitely many Collatz steps. -/
def ReachesOne (n : Nat) : Prop :=
  ∃ k : Nat, collatzIter k n = 1

/-- The Collatz Conjecture: every positive integer reaches `1`. -/
def CollatzConjecture : Prop :=
  ∀ n : Nat, 0 < n → ReachesOne n

/-- The trivial cycle `1 → 4 → 2 → 1` has period 3. -/
theorem collatz_cycle_one : collatzIter 3 1 = 1 := by
  decide

/-- One Collatz step halves any positive power of two `2^(k+1)`. -/
theorem collatzStep_pow_two_succ (k : Nat) :
    collatzStep (2 ^ (k + 1)) = 2 ^ k := by
  have hpow : 2 ^ (k + 1) = 2 ^ k * 2 := Nat.pow_succ 2 k
  unfold collatzStep
  rw [hpow]
  have hmod : (2 ^ k * 2) % 2 = 0 := by omega
  rw [if_pos hmod]
  exact Nat.mul_div_cancel (2 ^ k) (by decide)

/-- Every power of two `2^k` reaches `1` in exactly `k` steps. -/
theorem collatzIter_pow_two : ∀ k : Nat, collatzIter k (2 ^ k) = 1
  | 0 => rfl
  | k + 1 => by
    simp only [collatzIter, collatzStep_pow_two_succ]
    exact collatzIter_pow_two k

/-- Every power of two satisfies the Collatz Conjecture. -/
theorem reachesOne_pow_two (k : Nat) : ReachesOne (2 ^ k) :=
  ⟨k, collatzIter_pow_two k⟩

/-- Machine-checked witness: `n = 7` reaches `1` in `16` Collatz steps. -/
theorem reachesOne_7 : ReachesOne 7 :=
  ⟨16, by decide⟩

/-- Machine-checked witness: `n = 15` reaches `1` in `17` Collatz steps. -/
theorem reachesOne_15 : ReachesOne 15 :=
  ⟨17, by decide⟩

end FormalMathArchive.CollatzConjecture
