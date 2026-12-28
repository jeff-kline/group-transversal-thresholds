module

public import Quarter.ThreeFibres
public import Quarter.ThreeLists
public import Quarter.Repair
public import Quarter.Two

/-! The order-three quotient case of the quarter-deletion obstruction. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G]

/-- For a quotient of order three, each product costs at most the sum of
the two input residues. Construct a strict violation after repair. -/
theorem three_weight_obstruction (φ : G →* Multiplicative (ZMod 3))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = 3 * k)
    (hk : 4 ≤ k) (hl : 2 ≤ m) (hg : 4 * m + 2 < 9 * k) :
    WeightObstruction (residue φ) m := by
  obtain ⟨E, M, O, he, hm, ho, ce, cm, co⟩ := three_fibres φ hs hn
  by_cases h : m = 2
  · subst m
    have hzero : residue φ 1 = 0 := by
      unfold residue
      rw [map_one]
      rfl
    exact pair_obstruction (residue φ) (residue_le φ) (by decide) hzero
      (E := E) (O := O) (by omega) (by omega) ce co
  obtain ⟨S, Z, hS, hZ, x, hx, hgap⟩ :=
    three_lists (residue φ) he hm ho ce cm co hk (by omega) hg
  exact weighted_deficit (residue φ) (residue_le φ) hx hS hZ hgap

/-- Covers all sizes from 2 through ⌊(9k−3)/4⌋ for |G| = 3k.
When k is 3 modulo 4 this includes the floor of three quarters itself. -/
theorem three_obstruction (φ : G →* Multiplicative (ZMod 3))
    (hs : Function.Surjective φ) (k m : ℕ) (hn : Fintype.card G = 3 * k)
    (hk : 4 ≤ k) (hl : 2 ≤ m) (hg : 4 * m + 2 < 9 * k) :
    Obstruction G m :=
  (three_weight_obstruction φ hs k m hn hk hl hg).obstruction (residue_mul φ)

end Quarter
