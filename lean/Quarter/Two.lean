module

public import Quarter.Parity

/-! Size two in Section 2. Use disjoint columns and symbols to isolate row 1. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u
variable {G : Type u} [Group G]

theorem pair_obstruction (H : Subgroup G) (hi : H.index = 2) {E O : Finset G}
    (he : 3 ≤ E.card) (ho : 2 ≤ O.card)
    (ein : ∀ x ∈ E, x ∈ H) (out : ∀ x ∈ O, x ∉ H) :
    ParityObstruction H 2 := by
  obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.mp (show 1 < O.card by omega)
  have hex : ∃ h ∈ E, h ∉ ({1, a * b} : Finset G) := by
    by_contra! hf
    have sub : E ⊆ ({1, a * b} : Finset G) := fun _ hx => hf _ hx
    have bound := (Finset.card_le_card sub).trans (Finset.card_insert_le _ _)
    rw [Finset.card_singleton] at bound
    omega
  obtain ⟨h, hh, hn⟩ := hex
  have h1 : 1 ≠ h := fun e => hn (Finset.mem_insert.mpr (Or.inl e.symm))
  have h2 : a * b ≠ h := by
    intro e
    apply hn
    exact Finset.mem_insert.mpr (Or.inr (Finset.mem_singleton.mpr e.symm))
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
  · have habH : a * b ∈ H := (Subgroup.mul_mem_iff_of_index_two hi).mpr
      ⟨fun h => (out a ha h).elim, fun h => (out b hb h).elim⟩
    have hrH : r ∈ H := H.mul_mem habH (H.inv_mem (ein h hh))
    unfold load
    rw [Finset.sum_insert (show 1 ∉ ({r} : Finset G) by simp [hr1]),
      Finset.sum_insert (show 1 ∉ ({h} : Finset G) by simp [h1]),
      Finset.sum_insert (show a ∉ ({b} : Finset G) by simp [hab])]
    simp only [Finset.sum_singleton, cost, ite_eq_left H.one_mem, ite_eq_left hrH,
      ite_eq_left (ein h hh), ite_eq_right (out a ha), ite_eq_right (out b hb)]
    decide

end Quarter
