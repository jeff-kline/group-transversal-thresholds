import Quarter.Definitions

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G]

/-- Strengthened obstruction in Theorem 1 for groups with a subgroup
of index two. No simplicity or commutativity assumption on G. -/
theorem quarter_obstruction (H : Subgroup G) (hindex : H.index = 2)
    (k m : ℕ) (hn : Fintype.card G = 2 * k)
    (hm : 2 ≤ m) (hgap : 2 * m + 2 < 3 * k) :
    Obstruction G m := by
  sorry

end Quarter
