module

public import Quarter.SmallSlope
public import Quarter.LargeSlope

/-! Integer form of the two nonzero residue classes modulo three in Theorem 1. -/
@[expose] public section

namespace Quarter

/-- For n = pk and p ≥ 5 prime, the inequality s ≤ ρₚ n after
clearing denominators. No rounded numerical approximation is used. -/
def BelowRoot (p k s : ℕ) : Prop :=
  (p % 3 = 1 ∧ 3*s ≤ (2*p+1)*k) ∨
  (p % 3 = 2 ∧ 3*p*s + k ≤ p*(2*p+1)*k)

theorem BelowRoot.lt_order {p k s : ℕ} (h : BelowRoot p k s)
    (hp : 5 ≤ p) (hk : 0 < k) : s < p*k := by
  have h₁ : 3*s ≤ (2*p+1)*k := by
    rcases h with ⟨_, he⟩ | ⟨_, he⟩
    · exact he
    apply Nat.le_of_mul_le_mul_left _ (show 0 < p by omega)
    nlinarith only [he, Nat.zero_le k]
  nlinarith only [h₁, Nat.mul_lt_mul_of_pos_right (show 1 < p by omega) hk]

theorem root_parameters {p k s : ℕ} (hp : 5 ≤ p) (h : BelowRoot p k s) :
    ∃ t d : ℕ, d < p ∧
      3*p*t*(t+1) + 2*(p-1)*(p*t+d) = 6*t*(p*t+d) ∧
      p*s ≤ (p*t+d)*k := by
  let u := p / 3
  rcases h with ⟨hmod, hgap⟩ | ⟨hmod, hgap⟩
  · have ep : p = 3*u+1 := by omega
    refine ⟨2*u+1, 0, by omega, ?_, ?_⟩
    · rw [show p - 1 = 3*u by omega, ep]
      ring
    · have hb : s ≤ (2*u+1)*k := by rw [ep] at hgap; nlinarith only [hgap]
      rw [add_zero, mul_assoc]
      exact Nat.mul_le_mul_left p hb
  · have ep : p = 3*u+2 := by omega
    refine ⟨2*u+1, 2*u+1, by omega, ?_, ?_⟩
    · rw [show p - 1 = 3*u+1 by omega, ep]
      ring
    · rw [ep] at hgap ⊢
      nlinarith only [hgap]

theorem residue_margin {p k j r m C : ℕ} (hp : 5 ≤ p) (hn : 30 ≤ p*k)
    (hm : 3 ≤ m) (hsize : m = k*j+r) (hr : r < k)
    (hc : 2*C + k*j = k*j*j + 2*j*r) (hg : BelowRoot p k (m+4)) :
    3*C + 2*(p-1) < m*(p-1) := by
  by_cases hj : 2*j ≤ p-1
  · exact small_slope hp hn hm hsize hr hc hj
  obtain ⟨t, d, hd, hroot, hgap⟩ := root_parameters hp hg
  exact large_slope (by omega) hsize hr hc (by omega) hd hroot hgap

end Quarter
