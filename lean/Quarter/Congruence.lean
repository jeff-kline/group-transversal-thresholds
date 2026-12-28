module

public import Quarter.GeneralFibres
public import Quarter.Weight

/-! Compatibility constrains the difference of the two masses modulo p. -/
@[expose] public section

namespace Quarter
open scoped Classical
universe u
variable {G : Type u} [Group G] {p : ℕ} [NeZero p]

/-- Applying the product test to a cyclic quotient gives equality of the residues. -/
theorem digit_congruence (φ : G →* Multiplicative (ZMod p)) {X Y Z : Finset G}
    (hc : Compatible X Y Z) :
    (mass (digit φ) X + mass (digit φ) Y) % p = mass (digit φ) Z % p := by
  let A := ULift.{u} (Multiplicative (ZMod p))
  let π : G →* A := {
    toFun := fun x => ULift.up (φ x)
    map_one' := congrArg (fun z => (ULift.up z : A)) (map_one φ)
    map_mul' := fun x y => congrArg (fun z => (ULift.up z : A)) (map_mul φ x y)
  }
  let f : ℕ → A := fun n => ULift.up (Multiplicative.ofAdd (n : ZMod p))
  have hπ (x : G) : π x = f (digit φ x) :=
    congrArg (fun z : ZMod p => (ULift.up (Multiplicative.ofAdd z) : A))
      (ZMod.natCast_zmod_val (φ x).toAdd).symm
  have hzero : f 0 = 1 := by rw [← digit_one φ, ← hπ, map_one]
  have hadd (a b : ℕ) : f (a + b) = f a * f b :=
    congrArg (fun z : ZMod p => (ULift.up (Multiplicative.ofAdd z) : A))
      (Nat.cast_add a b)
  have hp (S : Finset G) : (∏ s ∈ S, π s) = f (mass (digit φ) S) := by
    unfold mass
    induction S using Finset.induction_on with
    | empty => rw [Finset.prod_empty, Finset.sum_empty, hzero]
    | @insert x T hx ih =>
      rw [Finset.prod_insert hx, Finset.sum_insert hx, ih, hπ x, hadd]
  have he := hc A π
  rw [hp X, hp Y, hp Z, ← hadd] at he
  have hv := congrArg (fun a : A => a.down.toAdd.val) he
  change (↑(mass (digit φ) X + mass (digit φ) Y) : ZMod p).val =
    (↑(mass (digit φ) Z) : ZMod p).val at hv
  simpa only [ZMod.val_natCast] using hv

/-- A strict deficit for compatible lists is at least one full modulus. -/
theorem digit_gap (φ : G →* Multiplicative (ZMod p)) {X Y Z : Finset G}
    (hc : Compatible X Y Z)
    (h : mass (digit φ) X + mass (digit φ) Y < mass (digit φ) Z) :
    mass (digit φ) X + mass (digit φ) Y + p ≤ mass (digit φ) Z := by
  let a := mass (digit φ) X + mass (digit φ) Y
  let b := mass (digit φ) Z
  change a < b at h
  change a + p ≤ b
  have he : a % p = b % p := digit_congruence φ hc
  have ha := Nat.mod_add_div a p
  have hb := Nat.mod_add_div b p
  have hq : a / p < b / p := by
    by_contra! hle
    have := Nat.mul_le_mul_left p hle
    omega
  have hs := Nat.mul_le_mul_left p (Nat.succ_le_of_lt hq)
  rw [Nat.mul_succ] at hs
  omega

end Quarter
