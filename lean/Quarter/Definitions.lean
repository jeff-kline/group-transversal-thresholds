module

public import Mathlib

/-!
# Restricted multiplication tables

Sections 1 and 2 of *Sharp deletion thresholds for group multiplication tables*.
We take Z to consist of the actual symbols, so its inverse is the third list
in the product-one notation of the paper. Each row x chooses column f x.
-/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G]

/-- The selected columns and the resulting symbols each give a bijection. -/
def HasTransversal (X Y Z : Finset G) : Prop :=
  ∃ f : G → G, Set.BijOn f (↑X : Set G) ↑Y ∧
    Set.BijOn (fun x => x * f x) (↑X : Set G) ↑Z

/-- The multiplicative form of the sum condition, tested in every abelian
image. This includes the canonical map to the abelianization. -/
def Compatible (X Y Z : Finset G) : Prop :=
  ∀ (A : Type u) [CommGroup A] (π : G →* A),
    (∏ x ∈ X, π x) * (∏ y ∈ Y, π y) = ∏ z ∈ Z, π z

/-- A failure with no forbidden cells at all. -/
def Obstruction (G : Type u) [Group G] (m : ℕ) : Prop :=
  ∃ X Y Z : Finset G, X.card = m ∧ Y.card = m ∧ Z.card = m ∧
    Compatible X Y Z ∧ ¬ HasTransversal X Y Z

end Quarter
