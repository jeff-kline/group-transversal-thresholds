module

public import Quarter.Definitions

/-! Lists built from the two ends of a range of costs. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u}

/-- Take k points at each cost below j and another r points at cost j.
For positive j, one selected point can be exchanged for an omitted point
at a cost increase of at most one, or zero when r is positive. -/
theorem cheapest (c : G → ℕ) {p k j r : ℕ}
    (fib : ∀ i : ℕ, i < p → ∃ S : Finset G, S.card = k ∧ ∀ x ∈ S, c x = i)
    (hj : j < p) (hr : r < k) :
    ∃ S : Finset G, S.card = k * j + r ∧
      2 * (∑ s ∈ S, c s) + k * j = k * j * j + 2 * j * r ∧
      (0 < j → ∃ x ∈ S, ∃ y : G, y ∉ S ∧ c y ≤ c x + 1 ∧ (0 < r → c y ≤ c x)) := by
  classical
  have total {A : Finset G} {i : ℕ} (h : ∀ x ∈ A, c x = i) :
      (∑ x ∈ A, c x) = A.card * i := by
    calc
      _ = ∑ _x ∈ A, i := Finset.sum_congr rfl h
      _ = _ := by simp
  have full : ∀ n : ℕ, n ≤ p → ∃ A : Finset G, A.card = k * n ∧
      (∀ x ∈ A, c x < n) ∧ 2 * (∑ x ∈ A, c x) + k * n = k * n * n ∧
      (0 < n → ∃ x ∈ A, c x + 1 = n) := by
    intro n
    induction n with
    | zero =>
      intro _
      exact ⟨∅, by simp⟩
    | succ n ih =>
      intro hn
      obtain ⟨A, hA, low, cost, _⟩ := ih (by omega)
      obtain ⟨B, hB, level⟩ := fib n hn
      have hd : Disjoint A B := by
        apply Finset.disjoint_left.mpr
        intro x hx hy
        exact (low x hx).ne (level x hy)
      refine ⟨A ∪ B, ?_, ?_, ?_, ?_⟩
      · rw [Finset.card_union_of_disjoint hd, hA, hB, Nat.mul_succ]
      · intro x hx
        rcases Finset.mem_union.mp hx with ha | hb
        · exact Nat.lt_succ_of_lt (low x ha)
        · rw [level x hb]
          exact Nat.lt_succ_self n
      · rw [Finset.sum_union hd, total level, hB]
        calc
          _ = (2 * (∑ x ∈ A, c x) + k * n) + 2 * k * n + k := by ring
          _ = _ := by rw [cost]; ring
      · intro _
        obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < B.card by omega)
        exact ⟨x, Finset.mem_union.mpr (Or.inr hx), congrArg Nat.succ (level x hx)⟩
  obtain ⟨A, hA, low, cost, htop⟩ := full j hj.le
  obtain ⟨B, hB, level⟩ := fib j hj
  obtain ⟨D, sub, hD⟩ := Finset.exists_subset_card_eq (show r ≤ B.card by omega)
  have hd : Disjoint A D := by
    apply Finset.disjoint_left.mpr
    intro x hx hy
    exact (low x hx).ne (level x (sub hy))
  refine ⟨A ∪ D, ?_, ?_, ?_⟩
  · rw [Finset.card_union_of_disjoint hd, hA, hD]
  · rw [Finset.sum_union hd, total (A := D) (fun x hx => level x (sub hx)), hD]
    calc
      _ = (2 * (∑ x ∈ A, c x) + k * j) + 2 * j * r := by ring
      _ = _ := by rw [cost]
  · intro hjpos
    have outside : ∃ y ∈ B, y ∉ D := by
      by_contra! h
      have hsub : B ⊆ D := fun y hy => h y hy
      have hle := Finset.card_le_card hsub
      omega
    obtain ⟨y, hy, hyD⟩ := outside
    have cy := level y hy
    have hyS : y ∉ A ∪ D := by
      intro h
      rcases Finset.mem_union.mp h with ha | hd'
      · exact (low y ha).ne cy
      · exact hyD hd'
    by_cases hpos : 0 < r
    · obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < D.card by omega)
      have cx := level x (sub hx)
      exact ⟨x, Finset.mem_union.mpr (Or.inr hx), y, hyS, by omega, fun _ => by omega⟩
    obtain ⟨x, hx, cx⟩ := htop hjpos
    exact ⟨x, Finset.mem_union.mpr (Or.inl hx), y, hyS, by omega, fun h => (hpos h).elim⟩

/-- Reflecting costs about the midpoint gives a second list whose total cost
complements that of the first. -/
theorem extreme_lists (c : G → ℕ) {p k j r : ℕ}
    (cap : ∀ x, c x ≤ p - 1)
    (fib : ∀ i : ℕ, i < p → ∃ S : Finset G, S.card = k ∧ ∀ x ∈ S, c x = i)
    (hj : j < p) (hr : r < k) :
    ∃ S Z : Finset G, S.card = k * j + r ∧ Z.card = k * j + r ∧
      2 * (∑ s ∈ S, c s) + k * j = k * j * j + 2 * j * r ∧
      (∑ z ∈ Z, c z) + (∑ s ∈ S, c s) = (k * j + r) * (p - 1) ∧
      (0 < j → ∃ x ∈ S, ∃ y : G, y ∉ S ∧ c y ≤ c x + 1 ∧ (0 < r → c y ≤ c x)) := by
  let d : G → ℕ := fun x => p - 1 - c x
  have reflected (i : ℕ) (hi : i < p) :
      ∃ A : Finset G, A.card = k ∧ ∀ x ∈ A, d x = i := by
    obtain ⟨A, hA, level⟩ := fib (p - 1 - i) (by omega)
    refine ⟨A, hA, ?_⟩
    intro x hx
    change p - 1 - c x = i
    rw [level x hx]
    omega
  obtain ⟨S, hS, cs, hexchange⟩ := cheapest c fib hj hr
  obtain ⟨Z, hZ, dz, _⟩ := cheapest d reflected hj hr
  refine ⟨S, Z, hS, hZ, cs, ?_, hexchange⟩
  have same : (∑ s ∈ S, c s) = ∑ z ∈ Z, d z := by omega
  rw [same, ← Finset.sum_add_distrib]
  calc
    _ = ∑ _z ∈ Z, (p - 1) := Finset.sum_congr rfl (fun z _ => Nat.add_sub_of_le (cap z))
    _ = _ := by simp [hZ]

end Quarter
