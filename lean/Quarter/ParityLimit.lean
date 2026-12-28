module

public import Quarter.Theorems

/-! What the two coset counts can certify. A table of counts does not
give a transversal in the original group. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u
variable {G : Type u} [Group G]

/-- Projecting the product test to the two cosets forces even total load. -/
theorem compatible_parity (H : Subgroup G) (hi : H.index = 2)
    {X Y Z : Finset G} (h : Compatible X Y Z) :
    (load H X + load H Y) % 2 = load H Z % 2 := by
  let A := ULift.{u} (Multiplicative (ZMod 2))
  let f : ℕ → A := fun n => ULift.up (Multiplicative.ofAdd (n : ZMod 2))
  have hzero : f 0 = 1 := rfl
  have hadd (a b : ℕ) : f (a + b) = f a * f b :=
    congrArg (fun z : ZMod 2 => (ULift.up (Multiplicative.ofAdd z) : A))
      (Nat.cast_add a b)
  let π : G →* A := {
    toFun := fun x => f (cost H x)
    map_one' := by simp only [cost, ite_eq_left H.one_mem, hzero]
    map_mul' := by
      intro x y
      change f (cost H (x * y)) = f (cost H x) * f (cost H y)
      rw [← hadd]
      have htwo : f 0 = f 2 := by
        dsimp only [f]
        rw [Nat.cast_zero, ZMod.natCast_self]
      unfold cost
      simp only [Subgroup.mul_mem_iff_of_index_two hi]
      by_cases hx : x ∈ H <;> by_cases hy : y ∈ H <;> simp [hx, hy, htwo]
  }
  have hp (S : Finset G) : (∏ s ∈ S, π s) = f (load H S) := by
    unfold load
    induction S using Finset.induction_on with
    | empty => rw [Finset.prod_empty, Finset.sum_empty, hzero]
    | @insert x T hx ih =>
      rw [Finset.prod_insert hx, Finset.sum_insert hx, ih]
      exact (hadd (cost H x) (∑ t ∈ T, cost H t)).symm
  have he := h A π
  rw [hp X, hp Y, hp Z, ← hadd] at he
  have hv := congrArg (fun a : A => a.down.toAdd.val) he
  change ((↑(load H X + load H Y) : ZMod 2).val) = (↑(load H Z) : ZMod 2).val at hv
  simpa only [ZMod.val_natCast] using hv

theorem load_le_card (H : Subgroup G) (S : Finset G) : load H S ≤ S.card := by
  calc
    load H S ≤ ∑ _x ∈ S, (1 : ℕ) := by
      apply Finset.sum_le_sum
      intro x _
      unfold cost
      split <;> omega
    _ = _ := by simp

/-- At most k members are available in either coset. -/
theorem load_range [Fintype G] (H : Subgroup G) (hi : H.index = 2)
    {k : ℕ} (hn : Fintype.card G = 2 * k) (S : Finset G) :
    S.card ≤ k + load H S ∧ load H S ≤ k := by
  obtain ⟨E, O, he, ho, ein, out⟩ := halves H hi hn
  have hdj : Disjoint E O := Finset.disjoint_left.mpr (fun _ hx hy => out _ hy (ein _ hx))
  have hall : E ∪ O = Finset.univ := by
    apply Finset.eq_of_subset_of_card_le (Finset.subset_univ _)
    rw [Finset.card_union_of_disjoint hdj, Finset.card_univ, hn, he, ho]
    omega
  have htotal : load H Finset.univ = k := by
    rw [← hall]
    unfold load
    rw [Finset.sum_union hdj]
    change load H E + load H O = _
    rw [load_inside H ein, load_outside H out, ho, zero_add]
  have hsum : load H (Finset.univ \ S) + load H S = load H Finset.univ :=
    Finset.sum_sdiff (f := cost H) (Finset.subset_univ S)
  have hle := load_le_card H (Finset.univ \ S)
  rw [Finset.card_sdiff_of_subset (Finset.subset_univ S), Finset.card_univ, hn] at hle
  have hsize : S.card ≤ 2 * k := by rw [← hn]; exact Finset.card_le_univ S
  omega

/-- Feasible numbers of even-even, even-odd, odd-even, odd-odd pairs. -/
def ParityTable (m x y z : ℕ) : Prop :=
  ∃ a b c d : ℕ, a + b + c + d = m ∧ c + d = x ∧ b + d = y ∧ b + c = z

theorem table_of_counts {k m x y z : ℕ} (hm : 3 * k / 2 ≤ m)
    (hx : m ≤ k + x ∧ x ≤ k) (hy : m ≤ k + y ∧ y ≤ k)
    (hz : m ≤ k + z ∧ z ≤ k) (he : (x + y) % 2 = z % 2) :
    ParityTable m x y z := by
  obtain ⟨t, hsum⟩ : ∃ t : ℕ, 2 * t = x + y + z := by
    exact ⟨(x + y) / 2 + z / 2 + z % 2, by omega⟩
  clear he
  have ht : t ≤ m := by omega
  have htx : x ≤ t := by omega
  have hty : y ≤ t := by omega
  have htz : z ≤ t := by omega
  exact ⟨m - t, t - x, t - y, t - z, by omega, by omega, by omega, by omega⟩

/-- From the floor of three quarters onward, compatibility always permits
a two-by-two table of counts. This gives no matching on individual labels. -/
theorem parity_table_at_threshold [Fintype G] (H : Subgroup G) (hi : H.index = 2)
    {k m : ℕ} (hn : Fintype.card G = 2 * k) (hm : 3 * k / 2 ≤ m)
    {X Y Z : Finset G} (hx : X.card = m) (hy : Y.card = m) (hz : Z.card = m)
    (hc : Compatible X Y Z) : ParityTable m (load H X) (load H Y) (load H Z) := by
  refine table_of_counts hm ?_ ?_ ?_ (compatible_parity H hi hc)
  · rw [← hx]; exact load_range H hi hn X
  · rw [← hy]; exact load_range H hi hn Y
  · rw [← hz]; exact load_range H hi hn Z

/-- Exact range for a strict parity deficit. This is a statement about
the two coset counts only. It is not a sufficiency theorem in G. -/
theorem parity_obstruction_iff [Fintype G] (H : Subgroup G) (hi : H.index = 2)
    (k m : ℕ) (hn : Fintype.card G = 2 * k) (hk : 3 ≤ k) (hm : 2 ≤ m) :
    ParityObstruction H m ↔ m < 3 * k / 2 := by
  refine ⟨?_, quarter_parity_obstruction H hi k m hn hk hm⟩
  rintro ⟨X, Y, Z, hx, hy, hz, hc, hlt⟩
  by_contra! h
  obtain ⟨a, b, c, d, _, h₁, h₂, h₃⟩ :=
    parity_table_at_threshold H hi hn h hx hy hz hc
  omega

end Quarter
