module

public import Quarter.Weight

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
    ∃ a b : G, x * a ∉ S ∧ (b = 1 ∨ x * a = y ∧ ∃ t ∈ S, t * b ∉ S) ∧ a * b = g := by
  by_cases h : x * g ∈ S
  · let a := x⁻¹ * y
    let b := a⁻¹ * g
    have hxa : x * a = y := by simp [a]
    have hyb : y * b = x * g := by rw [← hxa, mul_assoc]; simp [b]
    refine ⟨a, b, by rwa [hxa], Or.inr ⟨hxa, ?_⟩, by simp [b]⟩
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

/-- A replacement changes the weight by the difference in costs. -/
theorem adjust_one (c : G → ℕ) {S : Finset G} {x a : G}
    (hx : x ∈ S) (hnew : x * a ∉ S) :
    ∃ T : Finset G, T.card = S.card ∧ mass c T + c x = mass c S + c (x * a) ∧
      ∀ (A : Type u) [CommGroup A] (π : G →* A),
        (∏ t ∈ T, π t) = (∏ s ∈ S, π s) * π a := by
  let T := S.erase x
  have hnot : x * a ∉ T := fun h => hnew (Finset.mem_of_mem_erase h)
  have hxt : x ∉ T := Finset.notMem_erase _ _
  have he : insert x T = S := Finset.insert_erase hx
  refine ⟨insert (x * a) T, ?_, ?_, ?_⟩
  · rw [← he, Finset.card_insert_of_notMem hnot, Finset.card_insert_of_notMem hxt]
  · unfold mass
    rw [← he, Finset.sum_insert hnot, Finset.sum_insert hxt]
    omega
  · intro A _ π
    rw [← he, Finset.prod_insert hnot, Finset.prod_insert hxt, map_mul]
    ac_rfl

/-- With identical input lists, one can correct their total in every
abelian image at once. The estimate improves for a cheap omitted label y. -/
theorem repair (c : G → ℕ) {K : ℕ} (cap : ∀ x, c x ≤ K) {S Z : Finset G} {x y : G}
    (hx : x ∈ S) (hy : y ∉ S) :
    ∃ X Y : Finset G, X.card = S.card ∧ Y.card = S.card ∧
      mass c X + mass c Y + c x ≤ 2 * mass c S + K + c y ∧ Compatible X Y Z := by
  obtain ⟨u, hu⟩ := lift_product S
  obtain ⟨w, hw⟩ := lift_product Z
  obtain ⟨a, b, ha, hb, hab⟩ := split_correction hy x ((u * u)⁻¹ * w)
  obtain ⟨X, hcx, hlx, hpx⟩ := adjust_one c hx ha
  have hex : ∃ Y : Finset G, Y.card = S.card ∧
      mass c Y + c (x * a) ≤ mass c S + K + c y ∧
      ∀ (A : Type u) [CommGroup A] (π : G →* A),
        (∏ t ∈ Y, π t) = (∏ s ∈ S, π s) * π b := by
    rcases hb with rfl | ⟨hxa, t, ht, hnew⟩
    · have := cap (x * a)
      exact ⟨S, rfl, by omega, by intros; simp⟩
    obtain ⟨Y, hc, hl, hp⟩ := adjust_one c ht hnew
    have := cap (t * b)
    rw [hxa]
    exact ⟨Y, hc, by omega, hp⟩
  obtain ⟨Y, hcy, hly, hpy⟩ := hex
  refine ⟨X, Y, hcx, hcy, by omega, ?_⟩
  intro A _ π
  rw [hpx A π, hpy A π, ← hu A π, ← hw A π,
    mul_mul_mul_comm, ← map_mul, ← map_mul, hab, ← map_mul, mul_inv_cancel_left]

theorem weighted_deficit (c : G → ℕ) {K : ℕ} (cap : ∀ x, c x ≤ K) {S Z : Finset G} {m : ℕ} {x : G}
    (hx : x ∈ S) (hsm : S.card = m) (hzm : Z.card = m)
    (hgap : 2 * mass c S + 2 * K < mass c Z + c x) : WeightObstruction c m := by
  have hex : ∃ y : G, y ∉ S := by
    by_contra! hc
    have hsub : Z ⊆ S := fun z _ => hc z
    have hle : mass c Z ≤ mass c S :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => Nat.zero_le _)
    have hcost := cap x
    omega
  obtain ⟨y, hy⟩ := hex
  obtain ⟨X, Y, hX, hY, hl, hC⟩ := repair (Z := Z) c cap hx hy
  have := cap y
  refine ⟨X, Y, Z, hX.trans hsm, hY.trans hsm, hzm, hC, ?_⟩
  omega

end Quarter
