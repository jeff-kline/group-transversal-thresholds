module

public import Quarter.Definitions

/-! A finite margin below the positive root of the residue deficit. -/
@[expose] public section

namespace Quarter

/-- On the piece indexed by j the deficit is affine. Its value at the
root is nonnegative, since the piece indexed by t has value zero there. -/
theorem root_piece {p P t d j : ℕ} (hjt : j ≤ t)
    (hroot : 3*p*t*(t+1) + 2*P*(p*t+d) = 6*t*(p*t+d)) :
    6*j*(p*t+d) ≤ 3*p*j*(j+1) + 2*P*(p*t+d) := by
  have hquad : 2*t*j + t ≤ j*j + t*t + j := by
    obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le hjt
    rw [ha]
    have haa : a ≤ a*a := by
      cases a with
      | zero => exact le_rfl
      | succ a => nlinarith
    nlinarith only [haa]
  nlinarith only [hroot, Nat.mul_le_mul_left (3*p) hquad, Nat.mul_le_mul_left (6*d) hjt]

/-- Here P = p−1, and the root is k(t+d/p) with 0 ≤ d < p.
On a piece of slope below −P/2, leaving four places buys more than 2P. -/
theorem large_slope {p P k j r m C t d : ℕ} (hp : 0 < p)
    (hsize : m = k*j+r) (hr : r < k) (hc : 2*C + k*j = k*j*j + 2*j*r)
    (hj : P < 2*j) (hd : d < p)
    (hroot : 3*p*t*(t+1) + 2*P*(p*t+d) = 6*t*(p*t+d))
    (hgap : p*(m+4) ≤ (p*t+d)*k) : 3*C + 2*P < m*P := by
  have hjt : j ≤ t := by
    by_contra! h
    have h₁ := Nat.mul_le_mul_left k (show t+1 ≤ j by omega)
    have h₂ := Nat.mul_le_mul_left p (show k*(t+1) ≤ m+4 by omega)
    have h₃ := Nat.mul_lt_mul_of_pos_right hd (show 0 < k by omega)
    nlinarith only [h₂, h₃, hgap]
  let s := 3*j - P
  have hs : s + P = 3*j := by omega
  have hpiece : 2*s*(p*t+d) ≤ 3*p*j*(j+1) := by
    have he := congrArg (fun u => 2*u*(p*t+d)) hs
    nlinarith only [he, root_piece hjt hroot]
  have hcrit : 2*s*(m+4) ≤ 3*k*j*(j+1) := by
    apply Nat.le_of_mul_le_mul_left _ hp
    calc
      _ = 2*s*(p*(m+4)) := by ring
      _ ≤ 2*s*((p*t+d)*k) := Nat.mul_le_mul_left _ hgap
      _ = 2*s*(p*t+d)*k := by ring
      _ ≤ 3*p*j*(j+1)*k := Nat.mul_le_mul_right _ hpiece
      _ = _ := by ring
  have h₁ := congrArg (fun u => u*m) hs
  have h₂ := congrArg (fun u => j*u) hsize
  have h₃ : 4*P < 8*s := by omega
  nlinarith only [h₁, h₂, h₃, hcrit, hc]

end Quarter
