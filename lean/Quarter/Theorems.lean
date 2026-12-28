module

public import Quarter.Construction
public import Quarter.Two

@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G]

/-- Lower-bound construction of Theorem 1 for a subgroup of index two,
with no forbidden cells. This covers all sizes from 2 to ⌊3k/2⌋−1. -/
theorem quarter_parity_obstruction (H : Subgroup G) (hindex : H.index = 2)
    (k m : ℕ) (hn : Fintype.card G = 2 * k)
    (hk : 3 ≤ k) (hm : 2 ≤ m) (hlt : m < 3 * k / 2) :
    ParityObstruction H m := by
  obtain ⟨E, O, he, ho, ein, out⟩ := halves H hindex hn
  by_cases hs : m = 2
  · subst m
    exact pair_obstruction (cost H) (cost_le H) (by decide) (ite_eq_left H.one_mem)
      (E := E) (O := O) (by omega) (by omega)
      (fun x hx => ite_eq_left (ein x hx)) (fun x hx => ite_eq_right (out x hx))
  by_cases hl : k ≤ m
  · exact large_lists H he ho ein out hk hl (by omega)
  · exact small_lists H he ho ein out (by omega) (by omega)

/-- Equal-sized lists passing the full product test with no transversal. -/
theorem quarter_obstruction (H : Subgroup G) (hindex : H.index = 2)
    (k m : ℕ) (hn : Fintype.card G = 2 * k)
    (hk : 3 ≤ k) (hm : 2 ≤ m) (hlt : m < 3 * k / 2) :
    Obstruction G m :=
  (quarter_parity_obstruction H hindex k m hn hk hm hlt).obstruction

end Quarter
