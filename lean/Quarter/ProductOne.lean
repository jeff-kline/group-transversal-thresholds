module

public import Quarter.Compatibility
public import Quarter.Theorems

@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G]

/-- The order-two obstruction in the paper's product-one notation.
The two bijections would cover the other parts exactly once, in order. -/
theorem quarter_product_one (H : Subgroup G) (hindex : H.index = 2)
    (k m : ℕ) (hn : Fintype.card G = 2 * k)
    (hk : 3 ≤ k) (hm : 2 ≤ m) (hlt : m < 3 * k / 2) :
    ∃ X Y T : Finset G, X.card = m ∧ Y.card = m ∧ T.card = m ∧
      (∏ x ∈ X, Group.Abelianization.of x) * (∏ y ∈ Y, Group.Abelianization.of y) *
        (∏ t ∈ T, Group.Abelianization.of t) = 1 ∧
      ¬ ∃ f g : G → G, Set.BijOn f (↑X : Set G) ↑Y ∧ Set.BijOn g (↑X : Set G) ↑T ∧
        ∀ x ∈ X, x * f x * g x = 1 := by
  classical
  obtain ⟨X, Y, Z, hx, hy, hz, hc, ht⟩ := quarter_obstruction H hindex k m hn hk hm hlt
  have hinj : Function.Injective (fun z : G => z⁻¹) := inv_injective
  refine ⟨X, Y, Z.image (fun z => z⁻¹), hx, hy,
    (Finset.card_image_of_injective Z hinj).trans hz, ?_, ?_⟩
  · rw [(compatible_iff_abelianization X Y Z).mp hc, Finset.prod_image (s := Z) hinj.injOn,
      ← Finset.prod_mul_distrib]
    apply Finset.prod_eq_one
    intro z _
    rw [← map_mul, mul_inv_cancel, map_one]
  · rintro ⟨f, g, hf, hg, he⟩
    apply ht
    refine ⟨f, hf, ?_⟩
    have hi : Set.BijOn (fun z : G => z⁻¹) (↑(Z.image (fun z => z⁻¹)) : Set G) ↑Z := by
      refine ⟨?_, hinj.injOn, ?_⟩
      · intro z h
        change z ∈ Z.image (fun t => t⁻¹) at h
        obtain ⟨t, hmem, rfl⟩ := Finset.mem_image.mp h
        change (t⁻¹)⁻¹ ∈ Z
        rw [inv_inv]
        exact hmem
      · intro z h
        exact ⟨z⁻¹, Finset.mem_image.mpr ⟨z, h, rfl⟩, inv_inv z⟩
    exact (hi.comp hg).congr (fun x h => (eq_inv_iff_mul_eq_one.mpr (he x h)).symm)

end Quarter
