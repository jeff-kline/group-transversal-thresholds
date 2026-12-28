module

public import Quarter.Definitions

/-! A strict margin on every piece up to half the maximum residue. -/
@[expose] public section

namespace Quarter

theorem small_slope {p k j r m C : ℕ} (hp : 5 ≤ p) (hm : 3 ≤ m)
    (hsize : m = k*j+r) (hr : r < k) (hc : 2*C + k*j = k*j*j + 2*j*r)
    (hj : 2*j ≤ p-1) : 3*C + p < m*(p-1) := by
  -- At least one place in the last class is still unoccupied.
  have hcost : 2*C + j ≤ m*j := by
    rw [hsize]
    nlinarith only [hc, Nat.mul_le_mul_right j (show r+1 ≤ k by omega)]
  have hprod : 4*C + (p-1) ≤ m*(p-1) := by
    have he : m - 1 + 1 = m := by omega
    have h := Nat.mul_le_mul_left (m-1) hj
    nlinarith only [hcost, h, congrArg (fun a => a*j) he, congrArg (fun a => a*(p-1)) he]
  have hmin := Nat.mul_le_mul_right (p-1) hm
  omega

end Quarter
