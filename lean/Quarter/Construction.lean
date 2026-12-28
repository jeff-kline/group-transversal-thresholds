module

public import Quarter.Repair

/-! Exact finite constructions for Theorem 1, order-two quotient branch. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u
variable {G : Type u} [Group G]

/-- Both parity classes have the claimed sizes. -/
theorem halves [Fintype G] (H : Subgroup G) (hindex : H.index = 2)
    {k : ℕ} (hn : Fintype.card G = 2 * k) :
    ∃ E O : Finset G, E.card = k ∧ O.card = k ∧
      (∀ x ∈ E, x ∈ H) ∧ (∀ x ∈ O, x ∉ H) := by
  let E := Finset.univ.filter (fun x : G => x ∈ H)
  let O := (Finset.univ : Finset G) \ E
  have he : E.card = k := by
    have h := H.card_mul_index
    rw [hindex, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, hn] at h
    have hc : Fintype.card H = E.card := Fintype.card_subtype (fun x : G => x ∈ H)
    omega
  have ho : O.card = k := by
    dsimp only [O]
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ E), Finset.card_univ, he, hn]
    omega
  refine ⟨E, O, he, ho, fun _ hx => (Finset.mem_filter.mp hx).2, ?_⟩
  intro x hx h
  exact (Finset.mem_sdiff.mp hx).2 (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)

/-- Dense regime. Inserting all even inputs and all odd outputs gives
enough margin for two arbitrary changes of parity. -/
theorem large_lists (H : Subgroup G) {E O : Finset G} {k m : ℕ}
    (he : E.card = k) (ho : O.card = k)
    (ein : ∀ x ∈ E, x ∈ H) (out : ∀ x ∈ O, x ∉ H)
    (hm : k ≤ m) (hgap : 2 * m + 2 < 3 * k) : Obstruction G m := by
  obtain ⟨B, hb, hbc⟩ := Finset.exists_subset_cardinality_eq (show m - k ≤ O.card by omega)
  obtain ⟨D, hd, hdc⟩ := Finset.exists_subset_cardinality_eq (show m - k ≤ E.card by omega)
  have hdj : Disjoint E O := Finset.disjoint_left.mpr (fun hx hy => out _ hy (ein _ hx))
  have hEB : Disjoint E B := hdj.mono_right hb
  have hOD : Disjoint O D := hdj.symm.mono_right hd
  have hS : (E ∪ B).card = m := by rw [Finset.card_union_of_disjoint hEB]; omega
  have hZ : (O ∪ D).card = m := by rw [Finset.card_union_of_disjoint hOD]; omega
  have hls : load H (E ∪ B) = m - k := by
    unfold load
    rw [Finset.sum_union hEB]
    change load H E + load H B = _
    rw [load_inside H ein, load_outside H (S := B) (fun x hx => out x (hb hx)), hbc, zero_add]
  have hlz : load H (O ∪ D) = k := by
    unfold load
    rw [Finset.sum_union hOD]
    change load H O + load H D = _
    rw [load_outside H out, load_inside H (S := D) (fun x hx => ein x (hd hx)), ho, add_zero]
  obtain ⟨b, hbO⟩ := Finset.card_pos.mp (show 0 < O.card by omega)
  have mov : Movable H (E ∪ B) :=
    exit_large H ein (S := E ∪ B) (fun _ hx => Finset.mem_union.mpr (Or.inl hx)) (by omega)
  exact from_deficit (out b hbO) mov hS hZ (by omega)

/-- Below half size, all inputs start inside H and all outputs outside. -/
theorem small_lists (H : Subgroup G) {E O : Finset G} {k m : ℕ}
    (he : E.card = k) (ho : O.card = k)
    (ein : ∀ x ∈ E, x ∈ H) (out : ∀ x ∈ O, x ∉ H)
    (hm : 3 ≤ m) (hsmall : m ≤ k) : Obstruction G m := by
  obtain ⟨S, hs, hsc⟩ := Finset.exists_subset_cardinality_eq (show m ≤ E.card by omega)
  obtain ⟨Z, hz, hzc⟩ := Finset.exists_subset_cardinality_eq (show m ≤ O.card by omega)
  have inside : ∀ x ∈ S, x ∈ H := fun x hx => ein x (hs hx)
  have hls := load_inside H inside
  have hlz : load H Z = m := (load_outside H (S := Z) (fun x hx => out x (hz hx))).trans hzc
  obtain ⟨b, hb⟩ := Finset.card_pos.mp (show 0 < O.card by omega)
  have mov : Movable H S := by
    intro a ha
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < S.card by omega)
    refine ⟨x, hx, ?_⟩
    intro hxa
    exact ha (by simpa using H.mul_mem (H.inv_mem (inside x hx)) (inside _ hxa))
  exact from_deficit (out b hb) mov hsc hzc (by omega)

end Quarter
