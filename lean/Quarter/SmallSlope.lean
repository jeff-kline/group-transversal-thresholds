module

public import Quarter.Definitions

/-! A strict cost bound when the last occupied label is at most half the maximum. -/
@[expose] public section

namespace Quarter

/-- The cost of the cheapest list leaves room for two changes of label. -/
theorem small_slope {p k j r m C : ℕ} (hp : 5 ≤ p) (hn : 30 ≤ p * k) (hm : 3 ≤ m)
    (hsize : m = k * j + r) (hr : r < k) (hc : 2 * C + k * j = k * j * j + 2 * j * r)
    (hj : 2 * j ≤ p - 1) : 3 * C + 2 * (p - 1) < m * (p - 1) := by
  have hcost : 2 * C ≤ m * j := by
    rw [hsize]
    nlinarith only [hc, Nat.mul_le_mul_right j hr.le]
  by_cases hsmall : m ≤ 8
  · -- For short lists, use the lower bound on the size of the group.
    have hpk : 24 ≤ k * (p - 1) := by
      have h : 4 * p ≤ 5 * (p - 1) := by omega
      nlinarith only [hn, Nat.mul_le_mul_right k h]
    have hsquare : k * (2 * C) ≤ m * m := by
      calc
        _ ≤ k * (m * j) := Nat.mul_le_mul_left k hcost
        _ = m * (k * j) := by ring
        _ ≤ m * m := Nat.mul_le_mul_left m (by omega)
    have hnum : 3 * (m * m) + 96 < 48 * m := by
      interval_cases m <;> decide
    have heq : m = 2 + (m - 2) := by omega
    rw [heq] at hsquare hnum ⊢
    by_contra! hbad
    nlinarith only [hsquare, hnum, Nat.mul_le_mul_left k hbad,
      Nat.mul_le_mul_right (m - 2) hpk]
  · have hlarge : 8 < m := by omega
    have hpos : 0 < p - 1 := by omega
    nlinarith only [hcost, Nat.mul_le_mul_left m hj, Nat.mul_lt_mul_of_pos_right hlarge hpos]

end Quarter
