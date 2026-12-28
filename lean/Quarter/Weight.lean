module

public import Quarter.Definitions

/-! Every transversal obeys the summed inequality for any subadditive cost. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G]

def mass (c : G → ℕ) (S : Finset G) : ℕ := ∑ x ∈ S, c x

def WeightObstruction (c : G → ℕ) (m : ℕ) : Prop :=
  ∃ X Y Z : Finset G, X.card = m ∧ Y.card = m ∧ Z.card = m ∧
    Compatible X Y Z ∧ mass c X + mass c Y < mass c Z

omit [Group G] in
/-- Reindex a charge along either of the two bijections of a transversal. -/
theorem reindex_mass (c : G → ℕ) {X Y : Finset G} {f : G → G}
    (hb : Set.BijOn f (↑X : Set G) ↑Y) :
    (∑ x ∈ X, c (f x)) = mass c Y := by
  unfold mass
  refine Finset.sum_bij (fun x _ => f x) ?_ ?_ ?_ ?_
  · exact fun _ hx => hb.1 hx
  · exact fun _ hx _ hy hxy => hb.2.1 hx hy hxy
  · intro y hy
    obtain ⟨x, hx, e⟩ := hb.2.2 hy
    exact ⟨x, hx, e⟩
  · exact fun _ _ => rfl

theorem mass_bound {c : G → ℕ} (hmul : ∀ x y, c (x * y) ≤ c x + c y)
    {X Y Z : Finset G} (ht : HasTransversal X Y Z) :
    mass c Z ≤ mass c X + mass c Y := by
  obtain ⟨f, hf, hp⟩ := ht
  rw [← reindex_mass c hp, ← reindex_mass c hf]
  unfold mass
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum (fun x _ => hmul x (f x))

theorem WeightObstruction.obstruction {c : G → ℕ} {m : ℕ}
    (h : WeightObstruction c m) (hmul : ∀ x y, c (x * y) ≤ c x + c y) :
    Obstruction G m := by
  obtain ⟨X, Y, Z, hx, hy, hz, hc, hlt⟩ := h
  exact ⟨X, Y, Z, hx, hy, hz, hc, fun ht => (Nat.not_le_of_lt hlt) (mass_bound hmul ht)⟩

end Quarter
