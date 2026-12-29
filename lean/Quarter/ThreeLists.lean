module

public import Quarter.Definitions

/-! Extremal lists for a cost with three equally large classes. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u
variable {G : Type u}

/-- Fill the input list from the cheapest class up and the symbol list from
the most expensive class down. Start the repair in the last input class used. -/
theorem three_lists (c : G → ℕ) {E M O : Finset G} {k m : ℕ}
    (he : E.card = k) (hm : M.card = k) (ho : O.card = k)
    (ce : ∀ x ∈ E, c x = 0) (cm : ∀ x ∈ M, c x = 1) (co : ∀ x ∈ O, c x = 2)
    (hk : 4 ≤ k) (hl : 3 ≤ m) (hg : 4 * m + 2 < 9 * k) :
    ∃ S Z : Finset G, S.card = m ∧ Z.card = m ∧
      ∃ x ∈ S, 2 * (∑ s ∈ S, c s) + 4 < (∑ z ∈ Z, c z) + c x := by
  have total {A : Finset G} {r : ℕ} (h : ∀ x ∈ A, c x = r) :
      (∑ x ∈ A, c x) = A.card * r := by
    calc
      _ = ∑ _x ∈ A, r := Finset.sum_congr rfl h
      _ = _ := by simp
  by_cases hsmall : m ≤ k
  · obtain ⟨S, hs, hsc⟩ := Finset.exists_subset_card_eq (show m ≤ E.card by omega)
    obtain ⟨Z, hz, hzc⟩ := Finset.exists_subset_card_eq (show m ≤ O.card by omega)
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < S.card by omega)
    refine ⟨S, Z, hsc, hzc, x, hx, ?_⟩
    rw [total (A := S) (fun y hy => ce y (hs hy)), total (A := Z) (fun y hy => co y (hz hy))]
    omega
  have hEM : Disjoint E M := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    have := (ce x hx).symm.trans (cm x hy)
    omega
  have hOM : Disjoint O M := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    have := (co x hx).symm.trans (cm x hy)
    omega
  by_cases hmid : m ≤ 2 * k
  · obtain ⟨B, hb, hbc⟩ := Finset.exists_subset_card_eq (show m - k ≤ M.card by omega)
    have hEB : Disjoint E B := hEM.mono_right hb
    have hOB : Disjoint O B := hOM.mono_right hb
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < B.card by omega)
    refine ⟨E ∪ B, O ∪ B, ?_, ?_, x, Finset.mem_union.mpr (Or.inr hx), ?_⟩
    · rw [Finset.card_union_of_disjoint hEB]
      omega
    · rw [Finset.card_union_of_disjoint hOB]
      omega
    · rw [Finset.sum_union hEB, Finset.sum_union hOB, total ce, total co,
        total (A := B) (fun y hy => cm y (hb hy)), cm x (hb hx)]
      omega
  obtain ⟨B, hb, hbc⟩ := Finset.exists_subset_card_eq (show m - 2 * k ≤ O.card by omega)
  obtain ⟨D, hd, hdc⟩ := Finset.exists_subset_card_eq (show m - 2 * k ≤ E.card by omega)
  have hEO : Disjoint E O := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    have := (ce x hx).symm.trans (co x hy)
    omega
  have hSB : Disjoint (E ∪ M) B := by
    apply Finset.disjoint_left.mpr
    intro y hy hyB
    rcases Finset.mem_union.mp hy with h | h
    · exact Finset.disjoint_left.mp hEO h (hb hyB)
    · exact Finset.disjoint_left.mp hOM (hb hyB) h
  have hZD : Disjoint (O ∪ M) D := by
    apply Finset.disjoint_left.mpr
    intro y hy hyD
    rcases Finset.mem_union.mp hy with h | h
    · exact Finset.disjoint_left.mp hEO (hd hyD) h
    · exact Finset.disjoint_left.mp hEM (hd hyD) h
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < B.card by omega)
  refine ⟨E ∪ M ∪ B, O ∪ M ∪ D, ?_, ?_, x, Finset.mem_union.mpr (Or.inr hx), ?_⟩
  · rw [Finset.card_union_of_disjoint hSB, Finset.card_union_of_disjoint hEM]
    omega
  · rw [Finset.card_union_of_disjoint hZD, Finset.card_union_of_disjoint hOM]
    omega
  · rw [Finset.sum_union hSB, Finset.sum_union hZD, Finset.sum_union hEM,
      Finset.sum_union hOM, total ce, total cm, total co,
      total (A := B) (fun y hy => co y (hb hy)), total (A := D) (fun y hy => ce y (hd hy)),
      co x (hb hx)]
    omega

end Quarter
