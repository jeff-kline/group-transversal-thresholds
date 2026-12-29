module

public import Quarter.Weight

/-! A lower bound for the mass of any list with bounded cost multiplicities. -/
@[expose] public section

namespace Quarter
universe u

/-- Each of the j levels below j accounts for at most k points. Summing
their possible shortfalls from j bounds the mass of an arbitrary list X. -/
theorem mass_floor {G : Type u} (c : G → ℕ) {k : ℕ}
    (bound : ∀ (S : Finset G) (i : ℕ), (∀ x ∈ S, c x = i) → S.card ≤ k)
    (X : Finset G) (j : ℕ) :
    2 * j * X.card ≤ 2 * mass c X + k * j * (j + 1) := by
  have low : ∀ n : ℕ, (∑ x ∈ X, if c x < n then 1 else 0) ≤ k * n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have level : (∑ x ∈ X, if c x = n then 1 else 0) ≤ k := by
        calc
          _ = ∑ _x ∈ X.filter (fun x => c x = n), 1 := by rw [Finset.sum_filter]
          _ = (X.filter (fun x => c x = n)).card := by simp
          _ ≤ k := bound (X.filter (fun x => c x = n)) n
            (fun _ hx => (Finset.mem_filter.mp hx).2)
      calc
        _ = ∑ x ∈ X, ((if c x < n then 1 else 0) + (if c x = n then 1 else 0)) := by
          refine Finset.sum_congr rfl ?_
          intro x _
          split_ifs <;> omega
        _ ≤ k * n.succ := by
          rw [Finset.sum_add_distrib, Nat.mul_succ]
          exact Nat.add_le_add ih level
  have shortfall : ∀ n : ℕ, 2 * (∑ x ∈ X, (n - c x)) ≤ k * n * (n + 1) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      have step : (∑ x ∈ X, (n.succ - c x)) =
          ∑ x ∈ X, ((n - c x) + (if c x < n.succ then 1 else 0)) := by
        refine Finset.sum_congr rfl ?_
        intro x _
        split <;> omega
      rw [step, Finset.sum_add_distrib, Nat.mul_add]
      calc
        _ ≤ k * n * (n + 1) + 2 * (k * n.succ) :=
          Nat.add_le_add ih (Nat.mul_le_mul_left 2 (low n.succ))
        _ = _ := by rw [Nat.succ_eq_add_one]; ring
  have total : X.card * j ≤ mass c X + (∑ x ∈ X, (j - c x)) := by
    unfold mass
    rw [← Finset.sum_add_distrib]
    calc
      _ = ∑ _x ∈ X, j := by simp
      _ ≤ _ := by
        apply Finset.sum_le_sum
        intro x _
        omega
  rw [mul_assoc, mul_comm j X.card]
  have h := shortfall j
  omega

end Quarter
