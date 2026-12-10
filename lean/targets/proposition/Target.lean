import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.WellKnown

open scoped BigOperators

def hannaA078122IsSourceMatrix (M : Matrix ℕ ℕ ℕ) : Prop :=
  M.IsLowerTriangular ∧
    (∀ n : ℕ, M n 0 = 1) ∧
    (∀ n : ℕ, M n n = 1) ∧
    ∀ (m : ℕ) (i j : Fin (m + 1)),
      ((M.submatrix (fun a : Fin (m + 1) => a.val)
        (fun a : Fin (m + 1) => a.val)) ^ 3) i j = M (i.val + 1) (j.val + 1)

noncomputable def hannaA078122PartitionSeries (d : ℕ) : PowerSeries ℚ :=
  (∏ j ∈ Finset.range (d + 1),
    ((1 : PowerSeries ℚ) - PowerSeries.X ^ (3 ^ j)))⁻¹

def wishpool_target_prop : Prop :=
  (∃ M : Matrix ℕ ℕ ℕ, hannaA078122IsSourceMatrix M) ∧
    ∀ M : Matrix ℕ ℕ ℕ, hannaA078122IsSourceMatrix M →
      ∀ (n k : ℕ), 0 < n → k < n →
        (M n k : ℚ) =
          PowerSeries.coeff (3 ^ n - 3 ^ (n - k)) (hannaA078122PartitionSeries (n - k))
