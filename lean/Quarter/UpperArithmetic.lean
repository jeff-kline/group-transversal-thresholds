module

public import Quarter.Definitions

/-! Upper bounds obtained by testing the cost inequality at a single level. -/
@[expose] public section

namespace Quarter

/-- In the first residue class the strict bound on m + 1 saves a further
place by integrality. In the second class the bound on m + 1 is weak. -/
theorem upper_arithmetic {p k m : ℕ} (hp : 5 ≤ p)
    (hmod : p % 3 = 1 ∨ p % 3 = 2)
    (h : ∀ j : ℕ, 6*j*m + 2*p ≤ 2*m*(p-1) + 3*k*j*(j+1)) :
    (p % 3 = 1 ∧ 3*(m+2) ≤ (2*p+1)*k) ∨
    (p % 3 = 2 ∧ 3*p*(m+1)+k ≤ p*(2*p+1)*k) := by
  let u := p / 3
  rcases hmod with h₁ | h₂
  · refine Or.inl ⟨h₁, ?_⟩
    have ep : p = 3*u+1 := by omega
    have pred_eq : p - 1 = 3*u :=
      Nat.add_right_cancel ((Nat.sub_add_cancel (show 1 ≤ p by omega)).trans ep)
    have test := h (2*u)
    rw [pred_eq, ep] at test
    have hlt : m+1 < (2*u+1)*k := by
      by_contra! hbad
      nlinarith only [test, Nat.mul_le_mul_left (3*u) hbad]
    have hle : m+2 ≤ (2*u+1)*k := hlt
    rw [ep]
    nlinarith only [hle]
  · refine Or.inr ⟨h₂, ?_⟩
    have ep : p = 3*u+2 := by omega
    have test := h (2*u+1)
    rw [show p - 1 = 3*u+1 by omega, ep] at test
    rw [ep]
    nlinarith only [test]

/-- The test at level two gives the strict order-three bound. -/
theorem upper_three {k m : ℕ}
    (h : ∀ j : ℕ, 6*j*m + 2*3 ≤ 2*m*(3-1) + 3*k*j*(j+1)) :
    4*m+2 < 9*k := by
  have := h 2
  omega

end Quarter
