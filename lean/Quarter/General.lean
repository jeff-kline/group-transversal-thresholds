module

public import Quarter.PairLarge
public import Quarter.GeneralFibres
public import Quarter.Cheapest
public import Quarter.Root
public import Quarter.Endpoint
public import Quarter.Repair

/-! The remaining prime-quotient lower bounds of Theorem 1. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G]

/-- The last size at which the residue deficit can occur, for p ≥ 5.
From the floor of the root subtract two in class 1 and one in class 2. -/
def LargeRange (p k m : ℕ) : Prop :=
  (p % 3 = 1 ∧ 3*(m+2) ≤ (2*p+1)*k) ∨
  (p % 3 = 2 ∧ 3*p*(m+1)+k ≤ p*(2*p+1)*k)

theorem large_weight_obstruction {p : ℕ} [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = p*k)
    (hp : 5 ≤ p) (hlarge : 10 ≤ p*k) (hm : 2 ≤ m) (hg : LargeRange p k m) :
    WeightObstruction (digit φ) m := by
  have hk : 0 < k := by
    by_contra! h
    rw [show k = 0 by omega, mul_zero] at hlarge
    omega
  have fib := digit_fibres φ hs hn
  have cap := digit_le φ
  by_cases h : m = 2
  · subst m
    exact pair_large (digit φ) hp hk (digit_one φ) cap fib
  have hm₃ : 3 ≤ m := by omega
  have hroot : BelowRoot p k (m+1) := by
    rcases hg with ⟨h₁, h₂⟩ | h₂
    · exact Or.inl ⟨h₁, by omega⟩
    · exact Or.inr h₂
  have hlt : m < p*k := by have := hroot.lt_order hp hk; omega
  have hj := (Nat.div_lt_iff_lt_mul hk).mpr hlt
  have hr := Nat.mod_lt m hk
  have hsize : m = k * (m / k) + m % k := (Nat.div_add_mod m k).symm
  obtain ⟨S, Z, hS, hZ, hC, htotal, hex⟩ := extreme_lists (digit φ) cap fib hj hr
  rw [← hsize] at hS hZ htotal
  by_cases hz : m / k = 0
  · simp only [hz, mul_zero, zero_mul, add_zero] at hC
    have hmin := Nat.mul_le_mul_right (p-1) hm₃
    obtain ⟨x, hx⟩ := Finset.card_pos.mp (show 0 < S.card by omega)
    refine weighted_deficit (digit φ) cap hx hS hZ ?_
    unfold mass
    omega
  have hboth : 3 * (∑ s ∈ S, digit φ s) + p ≤ m*(p-1) ∧
      (m % k = 0 → 3 * (∑ s ∈ S, digit φ s) + p < m*(p-1)) := by
    by_cases hlow : 2 * (m / k) ≤ p-1
    · have hstrict := small_slope hp hm₃ hsize hr hC hlow
      exact ⟨hstrict.le, fun _ => hstrict⟩
    exact endpoint hp hlarge hm₃ hsize hr hC (by omega) hg
  obtain ⟨hmargin, hstrict⟩ := hboth
  obtain ⟨x, hx, y, hy, hstep, hsame⟩ := hex (Nat.pos_of_ne_zero hz)
  obtain ⟨X, Y, hX, hY, hl, hcomp⟩ := repair (Z := Z) (digit φ) cap hx hy
  refine ⟨X, Y, Z, hX.trans hS, hY.trans hS, hZ, hcomp, ?_⟩
  unfold mass at hl ⊢
  by_cases hzero : m % k = 0
  · have := hstrict hzero
    omega
  · have := hsame (by omega)
    omega

theorem general_obstruction {p : ℕ} [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = p*k)
    (hp : 5 ≤ p) (hlarge : 10 ≤ p*k) (hm : 2 ≤ m) (hg : LargeRange p k m) :
    Obstruction G m :=
  (large_weight_obstruction φ hs k m hn hp hlarge hm hg).obstruction (digit_mul φ)

/-- The published twenty-place margin, for the same cyclic quotients. -/
theorem published_general_obstruction {p : ℕ} [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = p*k)
    (hp : 5 ≤ p) (hlarge : 10 ≤ p*k) (hm : 2 ≤ m) (hg : BelowRoot p k (m+20)) :
    Obstruction G m := by
  refine general_obstruction φ hs k m hn hp hlarge hm ?_
  rcases hg with ⟨h, he⟩ | ⟨h, he⟩
  · exact Or.inl ⟨h, by omega⟩
  · exact Or.inr ⟨h, by nlinarith only [he, hp]⟩

end Quarter
