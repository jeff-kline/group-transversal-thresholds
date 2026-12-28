module

public import Quarter.Weight

/-! A two-element obstruction using the two highest labels. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u

/-- Choose the second column from labels one and two to keep the rows distinct. -/
theorem pair_large {G : Type u} [Group G] {p k : ℕ} (c : G → ℕ)
    (hp : 5 ≤ p) (hk : 1 ≤ k) (hzero : c 1 = 0) (cap : ∀ x, c x ≤ p - 1)
    (fib : ∀ i : ℕ, i < p → ∃ S : Finset G, S.card = k ∧ ∀ x ∈ S, c x = i) :
    WeightObstruction c 2 := by
  have realize (i : ℕ) (hi : i < p) : ∃ x, c x = i := by
    obtain ⟨S, hs, hc⟩ := fib i hi
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < S.card by omega)
    exact ⟨x, hc x hx⟩
  obtain ⟨a, ha⟩ := realize (p - 1) (by omega)
  obtain ⟨b, hb⟩ := realize (p - 2) (by omega)
  have hab : a ≠ b := by
    intro e
    have := congrArg c e
    omega
  obtain ⟨i, hlo, hhi, hne⟩ : ∃ i : ℕ, 1 ≤ i ∧ i ≤ 2 ∧ c (a * b) ≠ i := by
    by_cases h : c (a * b) = 1
    · exact ⟨2, by decide, le_rfl, by omega⟩
    · exact ⟨1, le_rfl, by decide, h⟩
  obtain ⟨h, hh⟩ := realize i (by omega)
  have h1 : 1 ≠ h := by
    intro e
    have := congrArg c e
    omega
  have h2 : a * b ≠ h := fun e => hne ((congrArg c e).trans hh)
  let r := a * b * h⁻¹
  have hr : r * h = a * b := by simp [r]
  have hr1 : 1 ≠ r := by
    intro e
    exact h2 (by rw [← hr, ← e, one_mul])
  refine ⟨{1, r}, {1, h}, {a, b}, ?_, ?_, ?_, ?_, ?_⟩
  · exact Finset.card_pair hr1
  · exact Finset.card_pair h1
  · exact Finset.card_pair hab
  · intro A _ π
    simp only [Finset.prod_insert (show 1 ∉ ({r} : Finset G) by simp [hr1]),
      Finset.prod_insert (show 1 ∉ ({h} : Finset G) by simp [h1]),
      Finset.prod_insert (show a ∉ ({b} : Finset G) by simp [hab]),
      Finset.prod_singleton, map_one, one_mul]
    rw [← map_mul, hr, map_mul]
  · unfold mass
    rw [Finset.sum_insert (show 1 ∉ ({r} : Finset G) by simp [hr1]),
      Finset.sum_insert (show 1 ∉ ({h} : Finset G) by simp [h1]),
      Finset.sum_insert (show a ∉ ({b} : Finset G) by simp [hab])]
    simp only [Finset.sum_singleton, hzero, hh, ha, hb]
    have hrle := cap r
    omega

end Quarter
