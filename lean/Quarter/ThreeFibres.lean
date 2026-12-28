module

public import Quarter.Definitions

/-! Least residues and the three equal fibres of a quotient of order three. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G]

/-- The least nonnegative representative of the quotient label. -/
def residue (φ : G →* Multiplicative (ZMod 3)) (x : G) : ℕ := (φ x).toAdd.val

/-- The largest possible residue is two. -/
theorem residue_le (φ : G →* Multiplicative (ZMod 3)) (x : G) : residue φ x ≤ 2 :=
  Nat.le_of_lt_succ (ZMod.val_lt (φ x).toAdd)

/-- Reduction modulo three can only decrease the sum of two residues. -/
theorem residue_mul (φ : G →* Multiplicative (ZMod 3)) (x y : G) :
    residue φ (x * y) ≤ residue φ x + residue φ y := by
  unfold residue
  rw [map_mul]
  exact ZMod.val_add_le (φ x).toAdd (φ y).toAdd

/-- Translating the kernel by a lift of each label gives three sets of size k. -/
theorem three_fibres [Fintype G] (φ : G →* Multiplicative (ZMod 3))
    (hs : Function.Surjective φ) {k : ℕ} (hn : Fintype.card G = 3 * k) :
    ∃ E M O : Finset G, E.card = k ∧ M.card = k ∧ O.card = k ∧
      (∀ x ∈ E, residue φ x = 0) ∧ (∀ x ∈ M, residue φ x = 1) ∧
      (∀ x ∈ O, residue φ x = 2) := by
  classical
  have hq : Fintype.card (Multiplicative (ZMod 3)) = 3 :=
    (Fintype.card_congr Multiplicative.toAdd).trans (ZMod.card 3)
  have hi : φ.ker.index = 3 := by
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hs, Subgroup.card_top,
      Nat.card_eq_fintype_card, hq]
  have hk : Fintype.card φ.ker = k := by
    have h := φ.ker.card_mul_index
    rw [hi, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, hn] at h
    omega
  have fibre (i : ZMod 3) : ∃ S : Finset G, S.card = k ∧ ∀ x ∈ S, residue φ x = i.val := by
    obtain ⟨a, ha⟩ := hs (Multiplicative.ofAdd i)
    let e : φ.ker ↪ G :=
      ⟨fun y => a * (y : G), fun _ _ h => Subtype.ext (mul_left_cancel h)⟩
    refine ⟨Finset.univ.map e, by rw [Finset.card_map, Finset.card_univ, hk], ?_⟩
    intro x hx
    obtain ⟨y, _, rfl⟩ := Finset.mem_map.mp hx
    change (φ (a * (y : G))).toAdd.val = (Multiplicative.ofAdd i).toAdd.val
    rw [map_mul, show φ (y : G) = 1 from y.property, mul_one, ha]
  obtain ⟨E, he, e0⟩ := fibre 0
  obtain ⟨M, hm, m1⟩ := fibre 1
  obtain ⟨O, ho, o2⟩ := fibre 2
  exact ⟨E, M, O, he, hm, ho, e0, m1, o2⟩

end Quarter
