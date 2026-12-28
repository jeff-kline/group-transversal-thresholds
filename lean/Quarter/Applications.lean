module

public import Quarter.Theorems

/-! Specializations to a given quotient map and to even cyclic groups. -/
@[expose] public section

namespace Quarter
universe u v
variable {G : Type u} [Group G]

/-- The same statement given a quotient map instead of a subgroup. -/
theorem quotient_obstruction [Fintype G] {Q : Type v} [Group Q] [Fintype Q]
    (φ : G →* Q) (hs : Function.Surjective φ) (hq : Fintype.card Q = 2)
    (k m : ℕ) (hn : Fintype.card G = 2 * k) (hk : 3 ≤ k)
    (hm : 2 ≤ m) (hlt : m < 3 * k / 2) : Obstruction G m := by
  have hi : φ.ker.index = 2 := by
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hs, Subgroup.card_top,
      Nat.card_eq_fintype_card, hq]
  exact quarter_obstruction φ.ker hi k m hn hk hm hlt

/-- Addition modulo any even integer at least six, in multiplicative notation. -/
theorem even_cyclic (k m : ℕ) (hk : 3 ≤ k) (hm : 2 ≤ m) (hlt : m < 3 * k / 2) :
    Obstruction (Multiplicative (ZMod (2 * k))) m := by
  letI : NeZero (2 * k) := ⟨by omega⟩
  let q := ZMod.castHom (dvd_mul_right 2 k) (ZMod 2)
  let φ := AddMonoidHom.toMultiplicative q.toAddMonoidHom
  have hs : Function.Surjective φ := by
    intro b
    refine ⟨Multiplicative.ofAdd (b.toAdd.val : ZMod (2 * k)), ?_⟩
    apply Multiplicative.toAdd.injective
    change q (b.toAdd.val : ZMod (2 * k)) = b.toAdd
    rw [map_natCast, ZMod.natCast_zmod_val]
  have hq : Fintype.card (Multiplicative (ZMod 2)) = 2 :=
    (Fintype.card_congr Multiplicative.toAdd).trans (ZMod.card 2)
  have hn : Fintype.card (Multiplicative (ZMod (2 * k))) = 2 * k :=
    (Fintype.card_congr Multiplicative.toAdd).trans (ZMod.card (2 * k))
  exact quotient_obstruction φ hs hq k m hn hk hm hlt

/-- At order 100, 26 deletions per list can already suffice for failure. -/
theorem cyclic_100 : Obstruction (Multiplicative (ZMod 100)) 74 :=
  even_cyclic 50 74 (by decide) (by decide) (by decide)

end Quarter
