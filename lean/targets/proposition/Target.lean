import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Sum
import Mathlib.Tactic.Ring

universe u

/- The coefficient and determinant definitions follow TrureTuring's
D5/S3/Combinatorics/Hankel/StaircaseSchurIndependence.lean at
0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5. -/

/-- The values of the complete homogeneous generators from one common finite sample. -/
def AnzisStaircaseSchurIndependence.coefficient {F : Type u} [Field F] {N : ℕ}
    (h : Fin (2 * N - 1) → F) (j : ℤ) : F :=
  if j = 0 then 1
  else if hj : 0 < j ∧ j.toNat ≤ 2 * N - 1 then
    h ⟨j.toNat - 1, by omega⟩
  else 0

/-- Jacobi–Trudi determinant of the staircase partition of length k. -/
def AnzisStaircaseSchurIndependence.staircaseDet {F : Type u} [Field F] (h : ℤ → F) (k : ℕ) : F :=
  (Matrix.of fun i j : Fin k => h ((k : ℤ) - 2 * (i.val : ℤ) + j.val)).det

open scoped Classical in
/-- Anzis et al., Conjecture 8.7, expressed as the count of each zero/nonzero pattern. -/
noncomputable def wishpool_target_prop : Prop :=
  ∀ (F : Type u) [Field F] [Fintype F] (N : ℕ) (S Z : Finset ℕ) (parity : Fin 2),
    1 ≤ N → Z ⊆ S → (∀ k ∈ S, 1 ≤ k ∧ k ≤ N ∧ k % 2 = parity.val) →
    Fintype.card {h : Fin (2 * N - 1) → F //
      ∀ k ∈ S, AnzisStaircaseSchurIndependence.staircaseDet
        (AnzisStaircaseSchurIndependence.coefficient h) k = 0 ↔ k ∈ Z} =
    Fintype.card F ^ (2 * N - 1 - S.card) * (Fintype.card F - 1) ^ (S.card - Z.card)
