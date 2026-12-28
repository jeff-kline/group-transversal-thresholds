module

public import Quarter.PairLarge
public import Quarter.GeneralFibres
public import Quarter.Cheapest
public import Quarter.Root
public import Quarter.Repair

/-! The remaining prime-quotient lower bounds of Theorem 1. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G]

/-- Four places of slack suffice for the cyclic quotient cases p ≥ 5.
The arithmetic also covers composite p coprime to three. -/
theorem general_obstruction {p : ℕ} [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = p*k)
    (hp : 5 ≤ p) (hlarge : 30 ≤ p*k) (hm : 2 ≤ m) (hg : BelowRoot p k (m+4)) :
    Obstruction G m := by
  have hk : 0 < k := by
    by_contra! h
    rw [show k = 0 by omega, mul_zero] at hlarge
    omega
  have fib := digit_fibres φ hs hn
  have cap := digit_le φ
  refine WeightObstruction.obstruction (c := digit φ) ?_ (digit_mul φ)
  by_cases h : m = 2
  · subst m
    exact pair_large (digit φ) hp hk (digit_one φ) cap fib
  have hm₃ : 3 ≤ m := by omega
  have hlt : m < p*k := by have := hg.lt_order hp hk; omega
  have hj := (Nat.div_lt_iff_lt_mul hk).mpr hlt
  have hr := Nat.mod_lt m hk
  have hsize : m = k * (m / k) + m % k := (Nat.div_add_mod m k).symm
  obtain ⟨S, Z, hS, hZ, hC, htotal⟩ := extreme_lists (digit φ) cap fib hj hr
  rw [← hsize] at hS hZ htotal
  have hmargin := residue_margin hp hlarge hm₃ hsize hr hC hg
  obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < S.card by omega)
  refine weighted_deficit (digit φ) cap hx hS hZ ?_
  unfold mass
  omega

/-- The published twenty-place margin, for the same cyclic quotients. -/
theorem published_general_obstruction {p : ℕ} [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = p*k)
    (hp : 5 ≤ p) (hlarge : 30 ≤ p*k) (hm : 2 ≤ m) (hg : BelowRoot p k (m+20)) :
    Obstruction G m := by
  refine general_obstruction φ hs k m hn hp hlarge hm ?_
  rcases hg with ⟨h, he⟩ | ⟨h, he⟩
  · exact Or.inl ⟨h, by omega⟩
  · exact Or.inr ⟨h, by nlinarith only [he, hp]⟩

end Quarter
