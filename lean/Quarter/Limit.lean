module

public import Quarter.Congruence
public import Quarter.Envelope
public import Quarter.FibreBound

/-! A necessary inequality for a compatible strict residue deficit. -/
@[expose] public section

namespace Quarter
universe u
variable {G : Type u} [Group G] [Fintype G] {p : ℕ} [NeZero p]

/-- Every candidate witness must pass all of the linear tests indexed by j.
The final 2p accounts for compatibility, which forces a positive deficit
to be at least p. -/
theorem necessary_tests (φ : G →* Multiplicative (ZMod p)) (hs : Function.Surjective φ)
    {k m : ℕ} (hn : Fintype.card G = p*k) (hw : WeightObstruction (digit φ) m)
    (j : ℕ) : 6*j*m + 2*p ≤ 2*m*(p-1) + 3*k*j*(j+1) := by
  obtain ⟨X, Y, Z, hx, hy, hz, hcomp, hgap⟩ := hw
  have h := digit_gap φ hcomp hgap
  have bound := fibre_bound φ hs hn
  let d : G → ℕ := fun x => p - 1 - digit φ x
  have dual : ∀ (S : Finset G) (i : ℕ), (∀ x ∈ S, d x = i) → S.card ≤ k := by
    intro S i hi
    apply bound S (p-1-i)
    intro x hm
    rw [← hi x hm]
    exact (Nat.sub_sub_self (digit_le φ x)).symm
  have hZ : mass (digit φ) Z + mass d Z = m*(p-1) := by
    unfold mass
    rw [← Finset.sum_add_distrib]
    calc
      _ = ∑ _z ∈ Z, (p - 1) := Finset.sum_congr rfl (fun z _ => Nat.add_sub_of_le (digit_le φ z))
      _ = _ := by simp [hz]
  have tx := mass_floor (digit φ) bound X j
  have ty := mass_floor (digit φ) bound Y j
  have tz := mass_floor d dual Z j
  rw [hx] at tx
  rw [hy] at ty
  rw [hz] at tz
  nlinarith only [h, hZ, tx, ty, tz]

end Quarter
