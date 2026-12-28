module

public import Quarter.General
public import Quarter.Limit
public import Quarter.UpperArithmetic
public import Quarter.Theorems
public import Quarter.Three

/-! The exact endpoint for the residue-cost obstruction in Theorem 1.
The forward implication bounds the method, not the matching threshold. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G]

/-- Sizes admitting a compatible strict deficit for the specified quotient. -/
def ResidueRange (p k m : ℕ) : Prop :=
  if p = 2 then m < 3*k/2
  else if p = 3 then 4*m+2 < 9*k
  else LargeRange p k m

theorem binary_weight (φ : G →* Multiplicative (ZMod 2)) (hs : Function.Surjective φ)
    {k m : ℕ} (hn : Fintype.card G = 2*k) (hk : 3 ≤ k) (hm : 2 ≤ m)
    (hl : m < 3*k/2) : WeightObstruction (digit φ) m := by
  have hi : φ.ker.index = 2 := by
    have hq : Fintype.card (Multiplicative (ZMod 2)) = 2 :=
      (Fintype.card_congr Multiplicative.toAdd).trans (ZMod.card 2)
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hs, Subgroup.card_top,
      Nat.card_eq_fintype_card, hq]
  have he : digit φ = cost φ.ker := by
    funext x
    by_cases hx : φ x = 1
    · have hx' : x ∈ φ.ker := hx
      unfold digit cost
      rw [ite_eq_left hx', hx]
      rfl
    · have hx' : x ∉ φ.ker := hx
      have hall : ∀ a : Multiplicative (ZMod 2), a ≠ 1 → a.toAdd.val = 1 := by decide
      unfold digit cost
      rw [ite_eq_right hx']
      exact hall _ hx
  rw [he]
  exact quarter_parity_obstruction φ.ker hi k m hn hk hm hl

/-- Exact limit of the residue-cost method. This equivalence concerns only
a compatible strict cost deficit for this map. It does not characterize
all failures of a transversal. -/
theorem residue_obstruction_iff {p : ℕ} [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = p*k)
    (hp : Nat.Prime p) (hlarge : 10 ≤ p*k) (hm : 2 ≤ m) :
    WeightObstruction (digit φ) m ↔ ResidueRange p k m := by
  unfold ResidueRange
  split
  · rename_i h
    subst p
    refine ⟨fun hw => ?_, binary_weight φ hs hn (by omega) hm⟩
    have := necessary_tests φ hs hn hw 1
    omega
  rename_i h₂
  split
  · rename_i h
    subst p
    exact ⟨fun hw => upper_three (necessary_tests φ hs hn hw),
      three_weight_obstruction φ hs k m hn (by omega) hm⟩
  rename_i h₃
  have h5 : 5 ≤ p := by
    have := hp.two_le
    have h4 : p ≠ 4 := by
      intro h
      rw [h] at hp
      exact (by decide : ¬ Nat.Prime 4) hp
    omega
  have hmod : p % 3 = 1 ∨ p % 3 = 2 := by
    by_contra! h
    have hd : 3 ∣ p := Nat.dvd_of_mod_eq_zero (by omega)
    have := hp.eq_one_or_self_of_dvd 3 hd
    omega
  exact ⟨fun hw => upper_arithmetic h5 hmod (necessary_tests φ hs hn hw),
    large_weight_obstruction φ hs k m hn h5 hlarge hm⟩

/-- Every size in the residue range admits actual compatible lists
without a transversal, even when all cells are allowed. -/
theorem prime_obstruction {p : ℕ} [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = p*k)
    (hp : Nat.Prime p) (hlarge : 10 ≤ p*k) (hm : 2 ≤ m)
    (hr : ResidueRange p k m) : Obstruction G m :=
  ((residue_obstruction_iff φ hs k m hn hp hlarge hm).mpr hr).obstruction (digit_mul φ)

end Quarter
