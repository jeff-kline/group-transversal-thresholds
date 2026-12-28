module

public import Quarter.Parity

/-! Simultaneous repair in all abelian images. Elements are multiplied on the right. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u
variable {G : Type u} [Group G]

/-- Choose a single lift of the product in every commutative image. No order
on G is required, since only the images have to agree. -/
theorem lift_product (S : Finset G) :
    ∃ g : G, ∀ (A : Type u) [CommGroup A] (π : G →* A),
      π g = ∏ x ∈ S, π x := by
  induction S using Finset.induction_on with
  | empty => exact ⟨1, by intros; simp⟩
  | @insert x T hx ih =>
    obtain ⟨g, hg⟩ := ih
    refine ⟨x * g, ?_⟩
    intro A _ π
    rw [map_mul, Finset.prod_insert hx, hg A π]

/-- A list can be changed along any right translation outside H. -/
def Movable (H : Subgroup G) (S : Finset G) : Prop :=
  ∀ a : G, a ∉ H → ∃ x ∈ S, x * a ∉ S

theorem adjust_one {H : Subgroup G} {S : Finset G} (hs : Movable H S)
    (a : G) (ha : a = 1 ∨ a ∉ H) :
    ∃ T : Finset G, T.card = S.card ∧ load H T ≤ load H S + 1 ∧
      ∀ (A : Type u) [CommGroup A] (π : G →* A),
        (∏ t ∈ T, π t) = (∏ s ∈ S, π s) * π a := by
  rcases ha with rfl | ha
  · exact ⟨S, rfl, Nat.le_succ _, by intros; simp⟩
  obtain ⟨x, hx, hnew⟩ := hs a ha
  let T := S.erase x
  have hnot : x * a ∉ T := fun h => hnew (Finset.mem_of_mem_erase h)
  have hxt : x ∉ T := Finset.notMem_erase _ _
  have he : insert x T = S := Finset.insert_erase hx
  refine ⟨insert (x * a) T, ?_, ?_, ?_⟩
  · rw [← he, Finset.card_insert_of_notMem hnot, Finset.card_insert_of_notMem hxt]
  · change (∑ z ∈ insert (x * a) T, cost H z) ≤ (∑ z ∈ S, cost H z) + 1
    rw [← he, Finset.sum_insert hnot, Finset.sum_insert hxt]
    have hc : cost H (x * a) ≤ 1 := by unfold cost; split <;> omega
    omega
  · intro A _ π
    rw [← he, Finset.prod_insert hnot, Finset.prod_insert hxt, map_mul]
    ac_rfl

/-- A nontrivial correction inside H splits into two factors outside H. -/
theorem split_correction {H : Subgroup G} {b : G} (hb : b ∉ H) (g : G) :
    ∃ a c : G, (a = 1 ∨ a ∉ H) ∧ (c = 1 ∨ c ∉ H) ∧ a * c = g := by
  by_cases hg : g ∈ H
  · refine ⟨b, b⁻¹ * g, Or.inr hb, Or.inr ?_, by simp⟩
    intro hc
    have hh := H.mul_mem hg (H.inv_mem hc)
    exact hb (by simpa using hh)
  · exact ⟨g, 1, Or.inr hg, Or.inl rfl, mul_one _⟩

/-- Correct the total while paying at most one unit in each of X and Y. -/
theorem repair {H : Subgroup G} {X Y Z : Finset G} {b : G}
    (hb : b ∉ H) (hx : Movable H X) (hy : Movable H Y) :
    ∃ X' Y' : Finset G, X'.card = X.card ∧ Y'.card = Y.card ∧
      load H X' ≤ load H X + 1 ∧ load H Y' ≤ load H Y + 1 ∧ Compatible X' Y' Z := by
  obtain ⟨u, hu⟩ := lift_product X
  obtain ⟨v, hv⟩ := lift_product Y
  obtain ⟨w, hw⟩ := lift_product Z
  obtain ⟨a, c, ha, hc, hac⟩ := split_correction hb ((u * v)⁻¹ * w)
  obtain ⟨X', hcx, hlx, hpx⟩ := adjust_one hx a ha
  obtain ⟨Y', hcy, hly, hpy⟩ := adjust_one hy c hc
  refine ⟨X', Y', hcx, hcy, hlx, hly, ?_⟩
  intro A _ π
  rw [hpx A π, hpy A π, ← hu A π, ← hv A π, ← hw A π,
    mul_mul_mul_comm, ← map_mul, ← map_mul, hac, ← map_mul, mul_inv_cancel_left]

theorem from_deficit {H : Subgroup G} {S Z : Finset G} {m : ℕ} {b : G}
    (hb : b ∉ H) (hs : Movable H S) (hsm : S.card = m) (hzm : Z.card = m)
    (hgap : 2 * load H S + 2 < load H Z) : Obstruction G m := by
  obtain ⟨X, Y, hX, hY, lx, ly, hC⟩ := repair (Z := Z) hb hs hs
  refine ⟨X, Y, Z, hX.trans hsm, hY.trans hsm, hzm, hC, ?_⟩
  intro ht
  have := parity_bound H ht
  omega

end Quarter
