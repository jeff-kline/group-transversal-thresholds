module

public import Quarter.GeneralFibres

/-! An upper bound for each fibre of the quotient label. -/
@[expose] public section

namespace Quarter
universe u

/-- Lifts of the p quotient elements give p disjoint translates of S. -/
theorem fibre_bound {G : Type u} [Group G] [Fintype G] {p : ℕ} [NeZero p]
    (φ : G →* Multiplicative (ZMod p)) (hs : Function.Surjective φ) {k : ℕ}
    (hn : Fintype.card G = p * k) (S : Finset G) (i : ℕ)
    (h : ∀ x ∈ S, digit φ x = i) : S.card ≤ k := by
  obtain ⟨a, ha⟩ := hs.hasRightInverse
  let f : Multiplicative (ZMod p) × ↥S → G := fun z => a z.1 * (z.2 : G)
  have hinj : Function.Injective f := by
    rintro ⟨s, x⟩ ⟨t, y⟩ e
    change a s * (x : G) = a t * (y : G) at e
    have hxy : φ (x : G) = φ (y : G) := by
      apply Multiplicative.toAdd.injective
      apply ZMod.val_injective p
      exact (h x x.property).trans (h y y.property).symm
    have he := congrArg φ e
    rw [map_mul φ, map_mul φ, ha s, ha t, hxy] at he
    have hst : s = t := mul_right_cancel he
    subst t
    have hsub : x = y := Subtype.ext (mul_left_cancel e)
    subst y
    rfl
  have hq : Fintype.card (Multiplicative (ZMod p)) = p :=
    (Fintype.card_congr Multiplicative.toAdd).trans (ZMod.card p)
  have bound := Fintype.card_le_of_injective f hinj
  rw [Fintype.card_prod, hq, Fintype.card_coe, hn] at bound
  exact Nat.le_of_mul_le_mul_left bound (Nat.pos_of_ne_zero (NeZero.ne p))

end Quarter
