import Target

open scoped BigOperators

/-- Each entry records whether two indices have the same residue. -/
def SunGcd.residueMatrix (n d : ℕ) : Matrix (Fin n) (Fin n) ℤ :=
  fun i j => if i.val % d = j.val % d then 1 else 0

theorem SunGcd.residueMatrix_posSemidef {n d : ℕ} (hd : 0 < d) :
    (residueMatrix n d).PosSemidef := by
  let residue (i : Fin n) : Fin d := ⟨i.val % d, Nat.mod_lt _ hd⟩
  have heq : residueMatrix n d = (1 : Matrix (Fin d) (Fin d) ℤ).submatrix residue residue := by
    ext i j
    simp [residueMatrix, Matrix.submatrix_apply, Matrix.one_apply, residue, Fin.ext_iff]
  rw [heq]
  exact Matrix.PosSemidef.one.submatrix residue

theorem SunGcd.residueMatrix_self (n : ℕ) : residueMatrix n n = 1 := by
  ext i j
  simp [residueMatrix, Matrix.one_apply, Nat.mod_eq_of_lt i.isLt, Nat.mod_eq_of_lt j.isLt,
    Fin.ext_iff]

theorem SunGcd.dvd_diff_iff {n d : ℕ} (i j : Fin n) :
    d ∣ ((i.val : ℤ) - (j.val : ℤ)).natAbs ↔ i.val % d = j.val % d := by
  rw [← Int.natCast_dvd_natCast, Int.dvd_natAbs, ← Int.modEq_iff_dvd,
    Int.natCast_modEq_iff]
  exact eq_comm

theorem SunGcd.entry_sum {n : ℕ} (hn : 0 < n) (i j : Fin n) :
    (Int.gcd (((i.val : ℤ) + 1) - ((j.val : ℤ) + 1)) (n : ℤ) : ℤ) =
      ∑ d ∈ n.divisors, (d.totient : ℤ) * residueMatrix n d i j := by
  let a := ((i.val : ℤ) - (j.val : ℤ)).natAbs
  have hdiff : (i.val : ℤ) + 1 - ((j.val : ℤ) + 1) = (i.val : ℤ) - (j.val : ℤ) := by ring
  rw [hdiff, Int.gcd_def, Int.natAbs_natCast]
  change (↑(a.gcd n) : ℤ) = _
  have hfilter : n.divisors.filter (fun d => d ∣ a) = (a.gcd n).divisors := by
    ext d
    simp only [Finset.mem_filter, Nat.mem_divisors, Nat.dvd_gcd_iff]
    have hne : a.gcd n ≠ 0 := by
      intro h
      have := Nat.gcd_dvd_right a n
      rw [h, Nat.zero_dvd] at this
      omega
    simp [hn.ne', hne, and_comm]
  calc
    (↑(a.gcd n) : ℤ) = ∑ d ∈ (a.gcd n).divisors, (d.totient : ℤ) := by
      exact_mod_cast (Nat.sum_totient (a.gcd n)).symm
    _ = ∑ d ∈ n.divisors, (d.totient : ℤ) * residueMatrix n d i j := by
      rw [← hfilter, Finset.sum_filter]
      refine Finset.sum_congr rfl fun d _ => ?_
      simp [a, residueMatrix, dvd_diff_iff (d := d) i j]

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  let term (d : ℕ) : Matrix (Fin n) (Fin n) ℤ := (d.totient : ℤ) • SunGcd.residueMatrix n d
  have hsum :
      (show Matrix (Fin n) (Fin n) ℤ from fun i j =>
        (Int.gcd (((i.val : ℤ) + 1) - ((j.val : ℤ) + 1)) (n : ℤ) : ℤ)) =
      ∑ d ∈ n.divisors, term d := by
    ext i j
    rw [Matrix.sum_apply]
    change _ = ∑ d ∈ n.divisors, (d.totient : ℤ) * SunGcd.residueMatrix n d i j
    exact SunGcd.entry_sum hn i j
  rw [hsum]
  have hnmem : n ∈ n.divisors := Nat.mem_divisors.mpr ⟨dvd_refl _, hn.ne'⟩
  rw [← Finset.sum_erase_add _ _ hnmem]
  apply Matrix.PosDef.det_pos
  apply Matrix.PosDef.posSemidef_add
  · apply Matrix.posSemidef_sum
    intro d hd
    have hdpos : 0 < d := Nat.pos_of_dvd_of_pos
      (Nat.mem_divisors.mp (Finset.mem_of_mem_erase hd)).1 hn
    exact (SunGcd.residueMatrix_posSemidef hdpos).smul (Int.natCast_nonneg _)
  · dsimp [term]
    rw [SunGcd.residueMatrix_self]
    simpa using (Matrix.PosDef.intCast (n := Fin n) (R := ℤ) (n.totient : ℤ)
      (by exact_mod_cast Nat.totient_pos.mpr hn))
