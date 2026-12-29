module

public import Quarter.Definitions

/-! Relate the universal product condition to the usual one. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G]

/-- Exactly the condition in the abelianization, with actual symbols. -/
theorem compatible_iff_abelianization (X Y Z : Finset G) :
    Compatible X Y Z ↔
    (∏ x ∈ X, Group.Abelianization.of x) * (∏ y ∈ Y, Group.Abelianization.of y) =
      ∏ z ∈ Z, Group.Abelianization.of z := by
  refine ⟨fun h => h _ Group.Abelianization.of, ?_⟩
  intro h A _ π
  have he := congrArg (Group.Abelianization.lift π) h
  simpa only [map_mul, map_prod, Group.Abelianization.lift_apply_of] using he

/-- Reindex the product through either bijection in a transversal. -/
theorem reindex_product {A : Type u} [CommGroup A] (π : G →* A)
    {X Y : Finset G} {f : G → G} (hb : Set.BijOn f (↑X : Set G) ↑Y) :
    (∏ x ∈ X, π (f x)) = ∏ y ∈ Y, π y := by
  refine Finset.prod_bij (fun x _ => f x) ?_ ?_ ?_ ?_
  · exact fun _ hx => hb.1 hx
  · exact fun _ hx _ hy hxy => hb.2.1 hx hy hxy
  · intro y hy
    obtain ⟨x, hx, e⟩ := hb.2.2 hy
    exact ⟨x, hx, e⟩
  · exact fun _ _ => rfl

/-- Every transversal passes the product test. -/
theorem transversal_compatible {X Y Z : Finset G} (ht : HasTransversal X Y Z) :
    Compatible X Y Z := by
  obtain ⟨f, hf, hp⟩ := ht
  intro A _ π
  rw [← reindex_product π hp, ← reindex_product π hf, ← Finset.prod_mul_distrib]
  exact Finset.prod_congr rfl (fun x _ => (map_mul π x (f x)).symm)

/-- A single cell gives a transversal with its actual product as symbol. -/
theorem singleton_transversal (x y : G) :
    HasTransversal {x} {y} {x * y} := by
  refine ⟨fun _ => y, ?_, ?_⟩ <;> simp only [Finset.coe_singleton, Set.bijOn_singleton]

end Quarter
