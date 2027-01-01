import VerticalBound
import VertChain
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Band Pack
noncomputable section
variable {h : Nat}

theorem v_mon (s t : State 9) (a : adjacent s t) :
    W s ≤ 17*(D t + z s t) + W t := Vert.monotone a

theorem necessary (f : Front h) (hf : viable f) (hh : 1 ≤ h)
    (top : TopBound f) (bot : LastBound f)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ Pruning.limit (9+h+9)) :
    (hi (Transfer.enc (VS f 0)),lo (Transfer.enc (VS f 0))) ∈ Angle.heads ∧
    ∀ j < h, partialPrice f j + W (VS f j) ≤ Pruning.limit (9+h+9) := by
  have chain (j : Nat) (hj : j < h) := (prefix_bound f hf bot v_mon j hj).trans hc
  refine ⟨first_list f top ((chain 0 hh).trans ?_),chain⟩
  unfold Pruning.limit
  split <;> omega

theorem surplus (f : Front h) (hf : viable f) (j : Nat) (hj : j+1 < h) :
    partialPrice f j + W (VS f j) ≤ partialPrice f (j+1) + W (VS f (j+1)) := by
  obtain ⟨a,b⟩ := vAdj f hf (9+j) (by omega)
  have e := v_mon _ _ a
  rw [partial_next]
  unfold VS VX
  rw [show 9+(j+1)=9+j+1 by omega]
  omega

#print axioms v_mon
#print axioms necessary
#print axioms surplus
end
end RectangleAudit.Cut
