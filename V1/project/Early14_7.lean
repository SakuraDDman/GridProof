import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine7 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_8 = true)
    (b : passLayer 14 11540 (rightC c) stage14_8 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_8 = true) :
    passLayer 14 11540 c stage14_8 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_7LLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_7))) stage14_8 = true := combine7 (leftC (leftC (leftC stage14_7))) early14_7LLLL early14_7LLLR (by decide +kernel)
private theorem early14_7LLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_7))) stage14_8 = true := combine7 (rightC (leftC (leftC stage14_7))) early14_7LLRL early14_7LLRR (by decide +kernel)
private theorem early14_7LL : passLayer 14 11540 (leftC (leftC stage14_7)) stage14_8 = true := combine7 (leftC (leftC stage14_7)) early14_7LLL early14_7LLR (by decide +kernel)
private theorem early14_7LRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_7))) stage14_8 = true := combine7 (leftC (rightC (leftC stage14_7))) early14_7LRLL early14_7LRLR (by decide +kernel)
private theorem early14_7LRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_7))) stage14_8 = true := combine7 (rightC (rightC (leftC stage14_7))) early14_7LRRL early14_7LRRR (by decide +kernel)
private theorem early14_7LR : passLayer 14 11540 (rightC (leftC stage14_7)) stage14_8 = true := combine7 (rightC (leftC stage14_7)) early14_7LRL early14_7LRR (by decide +kernel)
private theorem early14_7L : passLayer 14 11540 (leftC stage14_7) stage14_8 = true := combine7 (leftC stage14_7) early14_7LL early14_7LR (by decide +kernel)
private theorem early14_7RLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_7))) stage14_8 = true := combine7 (leftC (leftC (rightC stage14_7))) early14_7RLLL early14_7RLLR (by decide +kernel)
private theorem early14_7RLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_7))) stage14_8 = true := combine7 (rightC (leftC (rightC stage14_7))) early14_7RLRL early14_7RLRR (by decide +kernel)
private theorem early14_7RL : passLayer 14 11540 (leftC (rightC stage14_7)) stage14_8 = true := combine7 (leftC (rightC stage14_7)) early14_7RLL early14_7RLR (by decide +kernel)
private theorem early14_7RRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_7))) stage14_8 = true := combine7 (leftC (rightC (rightC stage14_7))) early14_7RRLL early14_7RRLR (by decide +kernel)
private theorem early14_7RRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC stage14_7)))) stage14_8 = true := by decide +kernel
private theorem early14_7RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_7))) stage14_8 = true := combine7 (rightC (rightC (rightC stage14_7))) early14_7RRRL early14_7RRRR (by decide +kernel)
private theorem early14_7RR : passLayer 14 11540 (rightC (rightC stage14_7)) stage14_8 = true := combine7 (rightC (rightC stage14_7)) early14_7RRL early14_7RRR (by decide +kernel)
private theorem early14_7R : passLayer 14 11540 (rightC stage14_7) stage14_8 = true := combine7 (rightC stage14_7) early14_7RL early14_7RR (by decide +kernel)
theorem early14_7 : passLayer 14 11540 stage14_7 stage14_8 = true := combine7 stage14_7 early14_7L early14_7R (by decide +kernel)
#print axioms early14_7
end
end RectangleAudit.Double
