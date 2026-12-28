module

public import Quarter.PrimeMap
public import Quarter.PaperRange
public import Quarter.ProductOne

/-! Paper-facing statements for the obstruction direction of Theorem 1. -/
@[expose] public section

namespace Quarter
universe u v
variable {G : Type u} [Group G] [Fintype G] {Q : Type v} [Group Q] [Fintype Q]
  {p m : ℕ}

/-- Exact sizes at which this quotient labelling gives a strict residue
deficit on compatible lists. No conclusion here about other obstructions. -/
theorem exact_residue_range [NeZero p] (φ : G →* Multiplicative (ZMod p))
    (hs : Function.Surjective φ) (hp : Nat.Prime p)
    (hn : 10 ≤ Fintype.card G) (hm : 2 ≤ m) :
    WeightObstruction (digit φ) m ↔ m ≤ obstructionEnd p (Fintype.card G) := by
  have hq : Fintype.card (Multiplicative (ZMod p)) = p :=
    (Fintype.card_congr Multiplicative.toAdd).trans (ZMod.card p)
  obtain ⟨_, k, hk⟩ := prime_map φ hs hq hp
  rw [hk] at hn ⊢
  exact (residue_obstruction_iff φ hs k m hk hp hn hm).trans (range_iff_end hp hm)

/-- Sharpened counterexample range for any quotient of prime order p.
The only conditions on the lists are expressed in the conclusion. -/
theorem sharp_lower_bound (φ : G →* Q) (hs : Function.Surjective φ)
    (hq : Fintype.card Q = p) (hp : Nat.Prime p)
    (hn : 10 ≤ Fintype.card G) (hm : 2 ≤ m)
    (h : m ≤ obstructionEnd p (Fintype.card G)) : Obstruction G m := by
  obtain ⟨⟨ψ, hψ⟩, _⟩ := prime_map φ hs hq hp
  let : NeZero p := ⟨hp.ne_zero⟩
  exact ((exact_residue_range ψ hψ hp hn hm).mpr h).obstruction (digit_mul ψ)

/-- Uniform two-place version of the lower-bound clause of Theorem 1. -/
theorem two_place_obstruction (φ : G →* Q) (hs : Function.Surjective φ)
    (hq : Fintype.card Q = p) (hp : Nat.Prime p)
    (hn : 10 ≤ Fintype.card G) (hm : 2 ≤ m)
    (h : m + 2 ≤ paperFloor p (Fintype.card G)) : Obstruction G m :=
  sharp_lower_bound φ hs hq hp hn hm (two_place_range hm h)

/-- The published twenty-place range. In even order with an order-three
quotient the same floor applies, since ρ₂ = ρ₃. -/
theorem published_lower_bound (φ : G →* Q) (hs : Function.Surjective φ)
    (hq : Fintype.card Q = p) (hp : Nat.Prime p)
    (hn : 10 ≤ Fintype.card G) (hm : 2 ≤ m)
    (h : m + 20 ≤ paperFloor p (Fintype.card G)) : Obstruction G m :=
  sharp_lower_bound φ hs hq hp hn hm (paper_range hm h)

end Quarter
