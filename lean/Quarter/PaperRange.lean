module

public import Quarter.Threshold

/-! Integer endpoints for the residue obstruction and the published range. -/
@[expose] public section

namespace Quarter

/-- The floor in the paper's bound, before subtracting the margin. -/
def paperFloor (p n : ℕ) : ℕ :=
  if p ≤ 3 then 3 * n / 4
  else if p % 3 = 1 then (2 * p + 1) * n / (3 * p)
  else ((p * (2 * p + 1) - 1) * n) / (3 * p * p)

/-- The inclusive upper endpoint of the range for the residue obstruction. -/
def obstructionEnd (p n : ℕ) : ℕ :=
  if p = 3 then (3 * n - 3) / 4
  else if p % 3 = 1 then paperFloor p n - 2
  else paperFloor p n - 1

theorem sub_end_iff {m x d : ℕ} (hm : 2 ≤ m) : m ≤ x - d ↔ m + d ≤ x := by
  omega

theorem quotient_floor_iff {p k a b x : ℕ} (hp : 0 < p) (hb : 0 < b) :
    b * x ≤ a * k ↔ x ≤ a * (p * k) / (b * p) := by
  rw [Nat.le_div_iff_mul_le (Nat.mul_pos hb hp),
    show x * (b * p) = b * x * p by ring, show a * (p * k) = a * k * p by ring]
  exact ⟨fun h => Nat.mul_le_mul_right p h, fun h => Nat.le_of_mul_le_mul_right h hp⟩

/-- Express the piecewise arithmetic test as a single bound on m. -/
theorem range_iff_end {p k m : ℕ} (hp : Nat.Prime p) (hm : 2 ≤ m) :
    ResidueRange p k m ↔ m ≤ obstructionEnd p (p * k) := by
  by_cases h₂ : p = 2
  · subst p
    rw [ResidueRange, ite_eq_left rfl, obstructionEnd, ite_eq_right (by decide : (2 : ℕ) ≠ 3),
      ite_eq_right (by decide : (2 : ℕ) % 3 ≠ 1), paperFloor, ite_eq_left (by decide : (2 : ℕ) ≤ 3)]
    omega
  by_cases h₃ : p = 3
  · subst p
    rw [ResidueRange, ite_eq_right h₂, ite_eq_left rfl, obstructionEnd, ite_eq_left rfl]
    omega
  have hbig : ¬ p ≤ 3 := by have := hp.two_le; omega
  rw [ResidueRange, ite_eq_right h₂, ite_eq_right h₃, obstructionEnd, ite_eq_right h₃]
  by_cases hmod : p % 3 = 1
  · have he : LargeRange p k m ↔ 3 * (m + 2) ≤ (2 * p + 1) * k := by
      unfold LargeRange
      omega
    rw [he, ite_eq_left hmod, sub_end_iff hm, paperFloor, ite_eq_right hbig, ite_eq_left hmod]
    exact quotient_floor_iff hp.pos (by decide)
  have hmod₂ : p % 3 = 2 := by
    by_contra h
    have hd : 3 ∣ p := Nat.dvd_of_mod_eq_zero (by omega)
    have := hp.eq_one_or_self_of_dvd 3 hd
    omega
  have hp₀ := hp.pos
  have hcoef : (p * (2 * p + 1) - 1) * k + k = p * (2 * p + 1) * k := by
    have hpos : 1 ≤ p * (2 * p + 1) := Nat.mul_pos hp₀ (by omega)
    calc
      _ = (p * (2 * p + 1) - 1 + 1) * k := by rw [Nat.add_mul, one_mul]
      _ = _ := by rw [Nat.sub_add_cancel hpos]
  have he : LargeRange p k m ↔ 3 * p * (m + 1) ≤ (p * (2 * p + 1) - 1) * k := by
    unfold LargeRange
    omega
  rw [he, ite_eq_right hmod, sub_end_iff hm, paperFloor, ite_eq_right hbig, ite_eq_right hmod]
  exact quotient_floor_iff hp₀ (by omega)

/-- A margin of two places works for every quotient order. -/
theorem two_place_range {p n m : ℕ} (hm : 2 ≤ m) (h : m + 2 ≤ paperFloor p n) :
    m ≤ obstructionEnd p n := by
  unfold obstructionEnd
  split
  · rename_i he
    subst p
    rw [paperFloor, ite_eq_left (by decide : (3 : ℕ) ≤ 3)] at h
    omega
  split
  · exact (sub_end_iff hm).mpr h
  · exact (sub_end_iff hm).mpr (by omega)

/-- The twenty-place margin in the paper lies within the obstruction range. -/
theorem paper_range {p n m : ℕ} (hm : 2 ≤ m) (h : m + 20 ≤ paperFloor p n) :
    m ≤ obstructionEnd p n :=
  two_place_range hm (by omega)

end Quarter
