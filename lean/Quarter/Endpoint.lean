module

public import Quarter.Definitions

/-! The last occupied labels near the endpoint of the cost inequality. -/
@[expose] public section

namespace Quarter

/-- At the endpoint the deficit is at least p. Equality requires a
partially occupied last class. -/
theorem endpoint {p k j r m C : ℕ} (hp : 5 ≤ p) (hn : 10 ≤ p * k) (hm : 3 ≤ m)
    (hsize : m = k * j + r) (hr : r < k) (hc : 2 * C + k * j = k * j * j + 2 * j * r)
    (hj : p - 1 < 2 * j)
    (hgap : (p % 3 = 1 ∧ 3 * (m + 2) ≤ (2 * p + 1) * k) ∨
      (p % 3 = 2 ∧ 3 * p * (m + 1) + k ≤ p * (2 * p + 1) * k)) :
    3 * C + p ≤ m * (p - 1) ∧ (r = 0 → 3 * C + p < m * (p - 1)) := by
  have hk : 1 ≤ k := by
    by_contra! h
    apply not_lt_of_ge hn
    rw [show k = 0 by omega, mul_zero]
    decide
  have hmulp : m * (p - 1) + m = m * p := by
    calc
      _ = m * (p - 1 + 1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = _ := by rw [show p - 1 + 1 = p by omega]
  have strict : 3 * C + p + m < m * p →
      3 * C + p ≤ m * (p - 1) ∧ (r = 0 → 3 * C + p < m * (p - 1)) := by omega
  -- Moving one step back from the end of the class increases the deficit by a.
  let a := 3 * j + 1 - p
  have ha : a + p = 3 * j + 1 := by omega
  have htail := Nat.mul_le_mul_left a (show r + 1 ≤ k by omega)
  have hid : 2 * (3 * C + m + a * k) + k * (j + 1) * (2 * p) =
      2 * (m * p + a * r) + k * (j + 1) * (3 * j + 2) := by
    rw [hsize]
    nlinarith only [hc, congrArg (fun z => z * k) ha, congrArg (fun z => z * r) ha]
  by_cases hbulk : 3 * j + 5 ≤ 2 * p
  · apply strict
    have hmargin : 2 * p < 3 * (j + 1) + 2 * a := by omega
    nlinarith only [hid, htail, hmargin, Nat.mul_le_mul_right (j + 1) hk,
      Nat.mul_le_mul_left (k * (j + 1)) hbulk]
  rw [hsize] at hgap
  have htop : 3 * j < 2 * p + 1 := by
    by_contra! h
    have hmul := Nat.mul_le_mul_right k h
    rcases hgap with ⟨_, h₁⟩ | ⟨_, h₂⟩
    · nlinarith only [hmul, h₁, Nat.zero_le r]
    · nlinarith only [Nat.mul_le_mul_left p hmul, h₂, hp, hk, Nat.zero_le (p * r)]
  rcases hgap with ⟨hmod, h₁⟩ | ⟨hmod, h₂⟩
  · apply strict
    have he : 3 * j + 2 = 2 * p := by omega
    have hmiss : r + 2 ≤ k := by
      nlinarith only [h₁, congrArg (fun z => z * k) he]
    nlinarith only [hid, congrArg (fun z => k * (j + 1) * z) he,
      Nat.mul_le_mul_left a hmiss, show p < 2 * a by omega]
  have cases₂ : 3 * j + 4 = 2 * p ∨ 3 * j + 1 = 2 * p := by omega
  rcases cases₂ with he | he
  · apply strict
    nlinarith only [hid, congrArg (fun z => k * (j + 1) * z) he, htail,
      Nat.mul_le_mul_right (j + 1) hk, show p < j + 1 + a by omega]
  -- In this final class the deficit is k*j - p*r.
  have hlast : 3 * C + m + k * j = m * p + p * r := by
    rw [hsize]
    nlinarith only [hc, congrArg (fun z => k * j * z) he, congrArg (fun z => r * z) he]
  have hlimit : p * r + p ≤ k * j := by
    nlinarith only [h₂, congrArg (fun z => p * k * z) he, congrArg (fun z => k * z) he]
  refine ⟨by omega, ?_⟩
  intro hrzero
  rw [hrzero, mul_zero] at hlimit hlast
  have hk₂ : 2 ≤ k := by
    by_contra! h
    have hunit : k = 1 := by omega
    rw [hunit, one_mul] at hlimit hsize
    nlinarith only [hm, hsize, hrzero, hlimit, he]
  have htwice := Nat.mul_le_mul_right j hk₂
  omega

end Quarter
