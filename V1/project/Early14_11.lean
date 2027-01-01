import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine11 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_12 = true)
    (b : passLayer 14 11540 (rightC c) stage14_12 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_12 = true) :
    passLayer 14 11540 c stage14_12 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_11LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11LL : passLayer 14 11540 (leftC (leftC stage14_11)) stage14_12 = true := combine11 (leftC (leftC stage14_11)) early14_11LLL early14_11LLR (by decide +kernel)
private theorem early14_11LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11LR : passLayer 14 11540 (rightC (leftC stage14_11)) stage14_12 = true := combine11 (rightC (leftC stage14_11)) early14_11LRL early14_11LRR (by decide +kernel)
private theorem early14_11L : passLayer 14 11540 (leftC stage14_11) stage14_12 = true := combine11 (leftC stage14_11) early14_11LL early14_11LR (by decide +kernel)
private theorem early14_11RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11RL : passLayer 14 11540 (leftC (rightC stage14_11)) stage14_12 = true := combine11 (leftC (rightC stage14_11)) early14_11RLL early14_11RLR (by decide +kernel)
private theorem early14_11RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_11))) stage14_12 = true := by decide +kernel
private theorem early14_11RR : passLayer 14 11540 (rightC (rightC stage14_11)) stage14_12 = true := combine11 (rightC (rightC stage14_11)) early14_11RRL early14_11RRR (by decide +kernel)
private theorem early14_11R : passLayer 14 11540 (rightC stage14_11) stage14_12 = true := combine11 (rightC stage14_11) early14_11RL early14_11RR (by decide +kernel)
theorem early14_11 : passLayer 14 11540 stage14_11 stage14_12 = true := combine11 stage14_11 early14_11L early14_11R (by decide +kernel)
#print axioms early14_11
end
end RectangleAudit.Double
