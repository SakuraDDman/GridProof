import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine9 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_10 = true)
    (b : passLayer 14 11540 (rightC c) stage14_10 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_10 = true) :
    passLayer 14 11540 c stage14_10 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_9LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9LL : passLayer 14 11540 (leftC (leftC stage14_9)) stage14_10 = true := combine9 (leftC (leftC stage14_9)) early14_9LLL early14_9LLR (by decide +kernel)
private theorem early14_9LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9LR : passLayer 14 11540 (rightC (leftC stage14_9)) stage14_10 = true := combine9 (rightC (leftC stage14_9)) early14_9LRL early14_9LRR (by decide +kernel)
private theorem early14_9L : passLayer 14 11540 (leftC stage14_9) stage14_10 = true := combine9 (leftC stage14_9) early14_9LL early14_9LR (by decide +kernel)
private theorem early14_9RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9RL : passLayer 14 11540 (leftC (rightC stage14_9)) stage14_10 = true := combine9 (leftC (rightC stage14_9)) early14_9RLL early14_9RLR (by decide +kernel)
private theorem early14_9RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_9))) stage14_10 = true := by decide +kernel
private theorem early14_9RR : passLayer 14 11540 (rightC (rightC stage14_9)) stage14_10 = true := combine9 (rightC (rightC stage14_9)) early14_9RRL early14_9RRR (by decide +kernel)
private theorem early14_9R : passLayer 14 11540 (rightC stage14_9) stage14_10 = true := combine9 (rightC stage14_9) early14_9RL early14_9RR (by decide +kernel)
theorem early14_9 : passLayer 14 11540 stage14_9 stage14_10 = true := combine9 stage14_9 early14_9L early14_9R (by decide +kernel)
#print axioms early14_9
end
end RectangleAudit.Double
