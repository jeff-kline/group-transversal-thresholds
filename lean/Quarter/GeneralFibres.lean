module

public import Quarter.Definitions

/-! Least residues and equal fibres of a finite cyclic quotient. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] {p : ℕ} [NeZero p]

/-- The least nonnegative representative of the quotient label. -/
def digit (φ : G →* Multiplicative (ZMod p)) (x : G) : ℕ := (φ x).toAdd.val

/-- Every quotient label lies between zero and p − 1. -/
theorem digit_le (φ : G →* Multiplicative (ZMod p)) (x : G) : digit φ x ≤ p - 1 :=
  Nat.le_sub_one_of_lt (ZMod.val_lt (φ x).toAdd)

omit [NeZero p] in
/-- Reduction modulo p can only decrease the sum of two residues. -/
theorem digit_mul (φ : G →* Multiplicative (ZMod p)) (x y : G) :
    digit φ (x * y) ≤ digit φ x + digit φ y := by
  unfold digit
  rw [map_mul]
  exact ZMod.val_add_le (φ x).toAdd (φ y).toAdd

omit [NeZero p] in
/-- The identity has label zero. -/
theorem digit_one (φ : G →* Multiplicative (ZMod p)) : digit φ 1 = 0 := by
  simp [digit]

/-- Translating the kernel by a lift of each label gives a set of size k. -/
theorem digit_fibres [Fintype G] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) {k : ℕ} (hn : Fintype.card G = p * k) :
    ∀ i : ℕ, i < p → ∃ S : Finset G, S.card = k ∧ ∀ x ∈ S, digit φ x = i := by
  classical
  have hq : Fintype.card (Multiplicative (ZMod p)) = p :=
    (Fintype.card_congr Multiplicative.toAdd).trans (ZMod.card p)
  have hi : φ.ker.index = p := by
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hs, Subgroup.card_top,
      Nat.card_eq_fintype_card, hq]
  have hk : Fintype.card φ.ker = k := by
    have h := φ.ker.index_mul_card
    rw [hi, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, hn] at h
    exact Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero (NeZero.ne p)) h
  intro i hip
  obtain ⟨a, ha⟩ := hs (Multiplicative.ofAdd (i : ZMod p))
  let e : φ.ker ↪ G :=
    ⟨fun y => a * (y : G), fun _ _ h => Subtype.ext (mul_left_cancel h)⟩
  refine ⟨Finset.univ.map e, by rw [Finset.card_map, Finset.card_univ, hk], ?_⟩
  intro x hx
  obtain ⟨y, _, rfl⟩ := Finset.mem_map.mp hx
  change (φ (a * (y : G))).toAdd.val = i
  rw [map_mul, show φ (y : G) = 1 from y.property, mul_one, ha]
  exact ZMod.val_natCast_of_lt hip

end Quarter
