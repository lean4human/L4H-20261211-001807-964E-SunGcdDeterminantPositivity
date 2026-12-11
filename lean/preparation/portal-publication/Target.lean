import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    0 < Matrix.det
      (show Matrix (Fin n) (Fin n) ℤ from
        fun i j =>
          (Int.gcd (((i.val : ℤ) + 1) - ((j.val : ℤ) + 1)) (n : ℤ) : ℤ))
