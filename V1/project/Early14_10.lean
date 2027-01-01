import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine10 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_11 = true)
    (b : passLayer 14 11540 (rightC c) stage14_11 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_11 = true) :
    passLayer 14 11540 c stage14_11 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_10LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10LL : passLayer 14 11540 (leftC (leftC stage14_10)) stage14_11 = true := combine10 (leftC (leftC stage14_10)) early14_10LLL early14_10LLR (by decide +kernel)
private theorem early14_10LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10LR : passLayer 14 11540 (rightC (leftC stage14_10)) stage14_11 = true := combine10 (rightC (leftC stage14_10)) early14_10LRL early14_10LRR (by decide +kernel)
private theorem early14_10L : passLayer 14 11540 (leftC stage14_10) stage14_11 = true := combine10 (leftC stage14_10) early14_10LL early14_10LR (by decide +kernel)
private theorem early14_10RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10RL : passLayer 14 11540 (leftC (rightC stage14_10)) stage14_11 = true := combine10 (leftC (rightC stage14_10)) early14_10RLL early14_10RLR (by decide +kernel)
private theorem early14_10RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_10))) stage14_11 = true := by decide +kernel
private theorem early14_10RR : passLayer 14 11540 (rightC (rightC stage14_10)) stage14_11 = true := combine10 (rightC (rightC stage14_10)) early14_10RRL early14_10RRR (by decide +kernel)
private theorem early14_10R : passLayer 14 11540 (rightC stage14_10) stage14_11 = true := combine10 (rightC stage14_10) early14_10RL early14_10RR (by decide +kernel)
theorem early14_10 : passLayer 14 11540 stage14_10 stage14_11 = true := combine10 stage14_10 early14_10L early14_10R (by decide +kernel)
#print axioms early14_10
end
end RectangleAudit.Double
