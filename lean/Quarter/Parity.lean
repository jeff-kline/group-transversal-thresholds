module

public import Quarter.Definitions

/-! The parity barrier from Section 1, for products in an arbitrary group. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u
variable {G : Type u} [Group G]

/-- A unit cost for a label outside the subgroup. -/
noncomputable def cost (H : Subgroup G) (x : G) : ℕ := if x ∈ H then 0 else 1

noncomputable def load (H : Subgroup G) (S : Finset G) : ℕ :=
  ∑ x ∈ S, cost H x

theorem load_outside (H : Subgroup G) {S : Finset G}
    (h : ∀ x ∈ S, x ∉ H) : load H S = S.card := by
  unfold load
  calc
    _ = ∑ _x ∈ S, (1 : ℕ) := by
      apply Finset.sum_congr rfl
      intro x hx
      exact ite_eq_right (h x hx)
    _ = _ := by simp

theorem load_inside (H : Subgroup G) {S : Finset G}
    (h : ∀ x ∈ S, x ∈ H) : load H S = 0 := by
  apply Finset.sum_eq_zero
  intro x hx
  exact ite_eq_left (h x hx)

/-- Reindex a charge along either of the two bijections of a transversal. -/
theorem reindex_load (H : Subgroup G) {X Y : Finset G} {f : G → G}
    (hb : Set.BijOn f (↑X : Set G) ↑Y) :
    (∑ x ∈ X, cost H (f x)) = load H Y := by
  unfold load
  refine Finset.sum_bij (fun x _ => f x) ?_ ?_ ?_ ?_
  · exact fun _ hx => hb.1 hx
  · exact fun _ hx _ hy hxy => hb.2.1 hx hy hxy
  · intro y hy
    obtain ⟨x, hx, e⟩ := hb.2.2 hy
    exact ⟨x, hx, e⟩
  · exact fun _ _ => rfl

/-- Each output outside H needs at least one input outside H. -/
theorem parity_bound (H : Subgroup G) {X Y Z : Finset G} (ht : HasTransversal X Y Z) :
    load H Z ≤ load H X + load H Y := by
  obtain ⟨f, hf, hp⟩ := ht
  rw [← reindex_load H hp, ← reindex_load H hf]
  unfold load
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro x _
  by_cases hx : x ∈ H
  · by_cases hy : f x ∈ H
    · simp [cost, hx, hy, H.mul_mem hx hy]
    · simp only [cost, ite_eq_left hx, ite_eq_right hy]
      split <;> omega
  · simp only [cost, ite_eq_right hx]
    split_ifs <;> omega

/-- A compatible triple whose symbol list contains more odd labels
than the two input lists together can supply. -/
def ParityObstruction (H : Subgroup G) (m : ℕ) : Prop :=
  ∃ X Y Z : Finset G, X.card = m ∧ Y.card = m ∧ Z.card = m ∧
    Compatible X Y Z ∧ load H X + load H Y < load H Z

theorem ParityObstruction.obstruction {H : Subgroup G} {m : ℕ}
    (h : ParityObstruction H m) : Obstruction G m := by
  obtain ⟨X, Y, Z, hx, hy, hz, hc, hlt⟩ := h
  exact ⟨X, Y, Z, hx, hy, hz, hc, fun ht => (Nat.not_le_of_lt hlt) (parity_bound H ht)⟩

end Quarter
