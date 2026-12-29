module

public import Quarter.SmallSlope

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

end Quarter
