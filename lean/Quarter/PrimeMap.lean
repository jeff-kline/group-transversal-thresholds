module

public import Quarter.Definitions

/-! Cyclic coordinates for a quotient of prime order. -/
@[expose] public section

namespace Quarter
universe u v

/-- A quotient of prime order p supplies a cyclic label and forces p to divide
the order of the original group. -/
theorem prime_map {G : Type u} [Group G] [Fintype G] {Q : Type v} [Group Q] [Fintype Q]
    {p : ℕ} (φ : G →* Q) (hs : Function.Surjective φ) (hq : Fintype.card Q = p)
    (hp : Nat.Prime p) :
    (∃ ψ : G →* Multiplicative (ZMod p), Function.Surjective ψ) ∧
      ∃ k : ℕ, Fintype.card G = p * k := by
  have hQ : Nat.card Q = p := Nat.card_eq_fintype_card.trans hq
  constructor
  · let : Fact p.Prime := ⟨hp⟩
    have hz : Nat.card (Multiplicative (ZMod p)) = p :=
      (Nat.card_congr Multiplicative.toAdd).trans (Nat.card_zmod p)
    let e := mulEquivOfPrimeCardEq hQ hz
    exact ⟨e.toMonoidHom.comp φ, e.surjective.comp hs⟩
  · have hd := Subgroup.card_dvd_of_surjective (f := φ) hs
    rw [hQ, Nat.card_eq_fintype_card] at hd
    exact hd

end Quarter
