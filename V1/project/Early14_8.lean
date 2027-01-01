import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine8 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_9 = true)
    (b : passLayer 14 11540 (rightC c) stage14_9 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_9 = true) :
    passLayer 14 11540 c stage14_9 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_8LLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8LLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_8))) stage14_9 = true := combine8 (leftC (leftC (leftC stage14_8))) early14_8LLLL early14_8LLLR (by decide +kernel)
private theorem early14_8LLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8LLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_8))) stage14_9 = true := combine8 (rightC (leftC (leftC stage14_8))) early14_8LLRL early14_8LLRR (by decide +kernel)
private theorem early14_8LL : passLayer 14 11540 (leftC (leftC stage14_8)) stage14_9 = true := combine8 (leftC (leftC stage14_8)) early14_8LLL early14_8LLR (by decide +kernel)
private theorem early14_8LRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8LRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_8))) stage14_9 = true := combine8 (leftC (rightC (leftC stage14_8))) early14_8LRLL early14_8LRLR (by decide +kernel)
private theorem early14_8LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_8))) stage14_9 = true := by decide +kernel
private theorem early14_8LR : passLayer 14 11540 (rightC (leftC stage14_8)) stage14_9 = true := combine8 (rightC (leftC stage14_8)) early14_8LRL early14_8LRR (by decide +kernel)
private theorem early14_8L : passLayer 14 11540 (leftC stage14_8) stage14_9 = true := combine8 (leftC stage14_8) early14_8LL early14_8LR (by decide +kernel)
private theorem early14_8RLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8RLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_8))) stage14_9 = true := combine8 (leftC (leftC (rightC stage14_8))) early14_8RLLL early14_8RLLR (by decide +kernel)
private theorem early14_8RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_8))) stage14_9 = true := by decide +kernel
private theorem early14_8RL : passLayer 14 11540 (leftC (rightC stage14_8)) stage14_9 = true := combine8 (leftC (rightC stage14_8)) early14_8RLL early14_8RLR (by decide +kernel)
private theorem early14_8RRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8RRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC stage14_8)))) stage14_9 = true := by decide +kernel
private theorem early14_8RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_8))) stage14_9 = true := combine8 (leftC (rightC (rightC stage14_8))) early14_8RRLL early14_8RRLR (by decide +kernel)
private theorem early14_8RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_8))) stage14_9 = true := by decide +kernel
private theorem early14_8RR : passLayer 14 11540 (rightC (rightC stage14_8)) stage14_9 = true := combine8 (rightC (rightC stage14_8)) early14_8RRL early14_8RRR (by decide +kernel)
private theorem early14_8R : passLayer 14 11540 (rightC stage14_8) stage14_9 = true := combine8 (rightC stage14_8) early14_8RL early14_8RR (by decide +kernel)
theorem early14_8 : passLayer 14 11540 stage14_8 stage14_9 = true := combine8 stage14_8 early14_8L early14_8R (by decide +kernel)
#print axioms early14_8
end
end RectangleAudit.Double
