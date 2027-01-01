import AngleTables
import OrdinaryDone
import SeedLedger

namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Band Pack Finset
noncomputable section
variable {h : Nat}
def leftCorner (f : Front h) (bottom : Bool) :=
  cornerCost (Label.adjusted Transfer.H) f bottom
def VS (f : Front h) (j : Nat) := vState f (9+j)
def VX (f : Front h) (j : Nat) := vX f (9+j)
def W (s : State 9) : Int := (price Vert.d9 (Transfer.enc s) : Int) - 1024

def TopBound (f : Front h) :=
  (price Angle.d0 (Transfer.enc (VS f 0)) : Int) ≤ leftCorner f false + 17*D (VS f 0) + 4730
def LastBound (f : Front h) :=
  (price Angle.d9 (Angle.drop (Transfer.enc (VS f (h-1))) (VX f (h-1))) : Int) ≤
    leftCorner f true + 4407

theorem end_price (f : Front h) (hb : LastBound f) :
    W (VS f (h-1)) ≤ leftCorner f true + 17*(VX f (h-1):Int) := by
  have hx : VX f (h-1) < 3 := by
    unfold VX vX
    exact Nat.lt_succ_of_le (Corner.cell_le _ _ _)
  have u := Angle.bottom Angle.botOK (Transfer.enc_ok (VS f (h-1))) hx
  unfold W
  unfold LastBound at hb
  omega

def partialPrice (f : Front h) (j : Nat) : Int :=
  leftCorner f false + (∑ i ∈ range j, 17*(D (VS f i) + (VX f i:Int))) + 17 * D (VS f j)

theorem partial_next (f : Front h) (j : Nat) :
    partialPrice f (j+1) =
      partialPrice f j + 17*(D (VS f (j+1)) + (VX f j:Int)) := by
  unfold partialPrice
  rw [sum_range_succ]; ring

theorem finish_price (f : Front h) (hh : 1 ≤ h) :
    seedCost (Label.adjusted Transfer.H) f = partialPrice f (h-1) +
      17*(VX f (h-1):Int) + leftCorner f true := by
  rw [seedCost_split,vertical_payment]
  unfold partialPrice leftCorner VS VX
  conv => lhs; arg 1; arg 2; rw [show range h = range (h-1+1) by rw [Nat.sub_add_cancel hh],sum_range_succ]
  ring

theorem prefix_bound (f : Front h) (hf : viable f) (last : LastBound f)
    (mon : ∀ s t, adjacent s t → W s ≤ 17*(D t + z s t) + W t)
    (j : Nat) (hj : j < h) :
    partialPrice f j + W (VS f j) ≤ seedCost (Label.adjusted Transfer.H) f := by
  have one (i : Nat) (hi : i<h) :
      partialPrice f i + W (VS f i) ≤ partialPrice f (i+1) + W (VS f (i+1)) := by
    obtain ⟨a,b⟩ := vAdj f hf (9+i) (by omega)
    have t := mon _ _ a
    rw [partial_next]
    unfold VS VX
    rw [show 9+(i+1)=9+i+1 by omega]
    omega
  suffices ∀ k : Nat, j+k<h → partialPrice f j + W (VS f j) ≤
      partialPrice f (j+k) + W (VS f (j+k)) by
    have t := this (h-1-j) (by omega)
    rw [show j+(h-1-j)=h-1 by omega] at t
    rw [finish_price f (by omega)]
    have := end_price f last
    omega
  intro k
  induction k with
  | zero => intro; exact le_rfl
  | succ k ih =>
    intro hk
    exact (ih (by omega)).trans (one (j+k) (by omega))

theorem first_list (f : Front h) (top : TopBound f)
    (low : partialPrice f 0 + W (VS f 0) ≤ -43) :
    (hi (Transfer.enc (VS f 0)), lo (Transfer.enc (VS f 0))) ∈ Angle.heads := by
  apply Angle.top Angle.topOK (Transfer.enc_ok _)
  simp only [partialPrice,range_zero,sum_empty,Int.add_zero,W] at low
  unfold TopBound at top
  omega

#print axioms end_price
#print axioms prefix_bound
#print axioms first_list
end
end RectangleAudit.Cut

