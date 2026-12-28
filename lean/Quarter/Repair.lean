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

/-- Factor g so that x moves out of S under the first factor, and either
the second factor is trivial or some member of S moves out under it.
If xg stays inside, route x through the omitted y. The second translation
then carries y into S and must carry some member out by injectivity. -/
theorem split_correction {S : Finset G} {y : G} (hy : y ∉ S) (x g : G) :
    ∃ a b : G, x * a ∉ S ∧ (b = 1 ∨ ∃ t ∈ S, t * b ∉ S) ∧ a * b = g := by
  by_cases h : x * g ∈ S
  · let a := x⁻¹ * y
    let b := a⁻¹ * g
    have hxa : x * a = y := by simp [a]
    have hyb : y * b = x * g := by rw [← hxa, mul_assoc]; simp [b]
    refine ⟨a, b, by rwa [hxa], Or.inr ?_, by simp [b]⟩
    by_contra! hc
    have hsub : (insert y S).image (fun t => t * b) ⊆ S := by
      intro z hz
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp hz
      rcases Finset.mem_insert.mp ht with rfl | ht
      · rwa [hyb]
      · exact hc t ht
    have hle := Finset.card_le_card hsub
    rw [Finset.card_image_of_injective _ (fun _ _ e => mul_right_cancel e),
      Finset.card_insert_of_notMem hy] at hle
    omega
  · exact ⟨g, 1, h, Or.inl rfl, mul_one _⟩

/-- A replacement incurs at most one unit, less the cost of the old label. -/
theorem adjust_one (H : Subgroup G) {S : Finset G} {x a : G}
    (hx : x ∈ S) (hnew : x * a ∉ S) :
    ∃ T : Finset G, T.card = S.card ∧ load H T + cost H x ≤ load H S + 1 ∧
      ∀ (A : Type u) [CommGroup A] (π : G →* A),
        (∏ t ∈ T, π t) = (∏ s ∈ S, π s) * π a := by
  let T := S.erase x
  have hnot : x * a ∉ T := fun h => hnew (Finset.mem_of_mem_erase h)
  have hxt : x ∉ T := Finset.notMem_erase _ _
  have he : insert x T = S := Finset.insert_erase hx
  refine ⟨insert (x * a) T, ?_, ?_, ?_⟩
  · rw [← he, Finset.card_insert_of_notMem hnot, Finset.card_insert_of_notMem hxt]
  · change (∑ z ∈ insert (x * a) T, cost H z) + cost H x ≤ (∑ z ∈ S, cost H z) + 1
    rw [← he, Finset.sum_insert hnot, Finset.sum_insert hxt]
    have hc : cost H (x * a) ≤ 1 := by unfold cost; split <;> omega
    omega
  · intro A _ π
    rw [← he, Finset.prod_insert hnot, Finset.prod_insert hxt, map_mul]
    ac_rfl

/-- With identical input lists, one can correct their total in every
abelian image at once. Choosing x outside H saves one unit of cost. -/
theorem repair (H : Subgroup G) {S Z : Finset G} {x y : G}
    (hx : x ∈ S) (hy : y ∉ S) :
    ∃ X Y : Finset G, X.card = S.card ∧ Y.card = S.card ∧
      load H X + load H Y + cost H x ≤ 2 * load H S + 2 ∧ Compatible X Y Z := by
  obtain ⟨u, hu⟩ := lift_product S
  obtain ⟨w, hw⟩ := lift_product Z
  obtain ⟨a, b, ha, hb, hab⟩ := split_correction hy x ((u * u)⁻¹ * w)
  obtain ⟨X, hcx, hlx, hpx⟩ := adjust_one H hx ha
  have hex : ∃ Y : Finset G, Y.card = S.card ∧ load H Y ≤ load H S + 1 ∧
      ∀ (A : Type u) [CommGroup A] (π : G →* A),
        (∏ t ∈ Y, π t) = (∏ s ∈ S, π s) * π b := by
    rcases hb with rfl | ⟨t, ht, hnew⟩
    · exact ⟨S, rfl, Nat.le_succ _, by intros; simp⟩
    obtain ⟨Y, hc, hl, hp⟩ := adjust_one H ht hnew
    exact ⟨Y, hc, by omega, hp⟩
  obtain ⟨Y, hcy, hly, hpy⟩ := hex
  refine ⟨X, Y, hcx, hcy, by omega, ?_⟩
  intro A _ π
  rw [hpx A π, hpy A π, ← hu A π, ← hw A π,
    mul_mul_mul_comm, ← map_mul, ← map_mul, hab, ← map_mul, mul_inv_cancel_left]

theorem from_deficit (H : Subgroup G) {S Z : Finset G} {m : ℕ} {x : G}
    (hx : x ∈ S) (hsm : S.card = m) (hzm : Z.card = m)
    (hgap : 2 * load H S + 2 < load H Z + cost H x) : Obstruction G m := by
  have hex : ∃ y : G, y ∉ S := by
    by_contra! hc
    have hsub : Z ⊆ S := fun z _ => hc z
    have hle : load H Z ≤ load H S :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _)
    have hcost : cost H x ≤ 1 := by unfold cost; split <;> omega
    omega
  obtain ⟨y, hy⟩ := hex
  obtain ⟨X, Y, hX, hY, hl, hC⟩ := repair (Z := Z) H hx hy
  refine ⟨X, Y, Z, hX.trans hsm, hY.trans hsm, hzm, hC, ?_⟩
  intro ht
  have := parity_bound H ht
  omega

end Quarter
