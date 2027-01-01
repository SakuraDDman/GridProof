import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine6 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_7 = true)
    (b : passLayer 14 11540 (rightC c) stage14_7 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_7 = true) :
    passLayer 14 11540 c stage14_7 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_6LLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (leftC (leftC (leftC stage14_6))))) early14_6LLLLLL early14_6LLLLLR (by decide +kernel)
private theorem early14_6LLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (leftC (leftC (leftC stage14_6))))) early14_6LLLLRL early14_6LLLLRR (by decide +kernel)
private theorem early14_6LLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC stage14_6)))) stage14_7 = true := combine6 (leftC (leftC (leftC (leftC stage14_6)))) early14_6LLLLL early14_6LLLLR (by decide +kernel)
private theorem early14_6LLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (leftC (leftC (leftC stage14_6))))) early14_6LLLRLL early14_6LLLRLR (by decide +kernel)
private theorem early14_6LLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (leftC (leftC (leftC stage14_6))))) early14_6LLLRRL early14_6LLLRRR (by decide +kernel)
private theorem early14_6LLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC stage14_6)))) stage14_7 = true := combine6 (rightC (leftC (leftC (leftC stage14_6)))) early14_6LLLRL early14_6LLLRR (by decide +kernel)
private theorem early14_6LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_6))) stage14_7 = true := combine6 (leftC (leftC (leftC stage14_6))) early14_6LLLL early14_6LLLR (by decide +kernel)
private theorem early14_6LLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (rightC (leftC (leftC stage14_6))))) early14_6LLRLLL early14_6LLRLLR (by decide +kernel)
private theorem early14_6LLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (rightC (leftC (leftC stage14_6))))) early14_6LLRLRL early14_6LLRLRR (by decide +kernel)
private theorem early14_6LLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC stage14_6)))) stage14_7 = true := combine6 (leftC (rightC (leftC (leftC stage14_6)))) early14_6LLRLL early14_6LLRLR (by decide +kernel)
private theorem early14_6LLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (rightC (leftC (leftC stage14_6))))) early14_6LLRRLL early14_6LLRRLR (by decide +kernel)
private theorem early14_6LLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (rightC (leftC (leftC stage14_6))))) early14_6LLRRRL early14_6LLRRRR (by decide +kernel)
private theorem early14_6LLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC stage14_6)))) stage14_7 = true := combine6 (rightC (rightC (leftC (leftC stage14_6)))) early14_6LLRRL early14_6LLRRR (by decide +kernel)
private theorem early14_6LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_6))) stage14_7 = true := combine6 (rightC (leftC (leftC stage14_6))) early14_6LLRL early14_6LLRR (by decide +kernel)
private theorem early14_6LL : passLayer 14 11540 (leftC (leftC stage14_6)) stage14_7 = true := combine6 (leftC (leftC stage14_6)) early14_6LLL early14_6LLR (by decide +kernel)
private theorem early14_6LRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (leftC (rightC (leftC stage14_6))))) early14_6LRLLLL early14_6LRLLLR (by decide +kernel)
private theorem early14_6LRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (leftC (rightC (leftC stage14_6))))) early14_6LRLLRL early14_6LRLLRR (by decide +kernel)
private theorem early14_6LRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC stage14_6)))) stage14_7 = true := combine6 (leftC (leftC (rightC (leftC stage14_6)))) early14_6LRLLL early14_6LRLLR (by decide +kernel)
private theorem early14_6LRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (leftC (rightC (leftC stage14_6))))) early14_6LRLRLL early14_6LRLRLR (by decide +kernel)
private theorem early14_6LRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (leftC (rightC (leftC stage14_6))))) early14_6LRLRRL early14_6LRLRRR (by decide +kernel)
private theorem early14_6LRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC stage14_6)))) stage14_7 = true := combine6 (rightC (leftC (rightC (leftC stage14_6)))) early14_6LRLRL early14_6LRLRR (by decide +kernel)
private theorem early14_6LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_6))) stage14_7 = true := combine6 (leftC (rightC (leftC stage14_6))) early14_6LRLL early14_6LRLR (by decide +kernel)
private theorem early14_6LRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (rightC (rightC (leftC stage14_6))))) early14_6LRRLLL early14_6LRRLLR (by decide +kernel)
private theorem early14_6LRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (rightC (rightC (leftC stage14_6))))) early14_6LRRLRL early14_6LRRLRR (by decide +kernel)
private theorem early14_6LRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC stage14_6)))) stage14_7 = true := combine6 (leftC (rightC (rightC (leftC stage14_6)))) early14_6LRRLL early14_6LRRLR (by decide +kernel)
private theorem early14_6LRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (rightC (rightC (leftC stage14_6))))) early14_6LRRRLL early14_6LRRRLR (by decide +kernel)
private theorem early14_6LRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (leftC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6LRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (rightC (rightC (leftC stage14_6))))) early14_6LRRRRL early14_6LRRRRR (by decide +kernel)
private theorem early14_6LRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC stage14_6)))) stage14_7 = true := combine6 (rightC (rightC (rightC (leftC stage14_6)))) early14_6LRRRL early14_6LRRRR (by decide +kernel)
private theorem early14_6LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_6))) stage14_7 = true := combine6 (rightC (rightC (leftC stage14_6))) early14_6LRRL early14_6LRRR (by decide +kernel)
private theorem early14_6LR : passLayer 14 11540 (rightC (leftC stage14_6)) stage14_7 = true := combine6 (rightC (leftC stage14_6)) early14_6LRL early14_6LRR (by decide +kernel)
private theorem early14_6L : passLayer 14 11540 (leftC stage14_6) stage14_7 = true := combine6 (leftC stage14_6) early14_6LL early14_6LR (by decide +kernel)
private theorem early14_6RLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (leftC (leftC (rightC stage14_6))))) early14_6RLLLLL early14_6RLLLLR (by decide +kernel)
private theorem early14_6RLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (leftC (leftC (rightC stage14_6))))) early14_6RLLLRL early14_6RLLLRR (by decide +kernel)
private theorem early14_6RLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC stage14_6)))) stage14_7 = true := combine6 (leftC (leftC (leftC (rightC stage14_6)))) early14_6RLLLL early14_6RLLLR (by decide +kernel)
private theorem early14_6RLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (leftC (leftC (rightC stage14_6))))) early14_6RLLRLL early14_6RLLRLR (by decide +kernel)
private theorem early14_6RLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (leftC (leftC (rightC stage14_6))))) early14_6RLLRRL early14_6RLLRRR (by decide +kernel)
private theorem early14_6RLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC stage14_6)))) stage14_7 = true := combine6 (rightC (leftC (leftC (rightC stage14_6)))) early14_6RLLRL early14_6RLLRR (by decide +kernel)
private theorem early14_6RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_6))) stage14_7 = true := combine6 (leftC (leftC (rightC stage14_6))) early14_6RLLL early14_6RLLR (by decide +kernel)
private theorem early14_6RLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (rightC (leftC (rightC stage14_6))))) early14_6RLRLLL early14_6RLRLLR (by decide +kernel)
private theorem early14_6RLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (rightC (leftC (rightC stage14_6))))) early14_6RLRLRL early14_6RLRLRR (by decide +kernel)
private theorem early14_6RLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC stage14_6)))) stage14_7 = true := combine6 (leftC (rightC (leftC (rightC stage14_6)))) early14_6RLRLL early14_6RLRLR (by decide +kernel)
private theorem early14_6RLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (rightC (leftC (rightC stage14_6))))) early14_6RLRRLL early14_6RLRRLR (by decide +kernel)
private theorem early14_6RLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (rightC (leftC (rightC stage14_6))))) early14_6RLRRRL early14_6RLRRRR (by decide +kernel)
private theorem early14_6RLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC stage14_6)))) stage14_7 = true := combine6 (rightC (rightC (leftC (rightC stage14_6)))) early14_6RLRRL early14_6RLRRR (by decide +kernel)
private theorem early14_6RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_6))) stage14_7 = true := combine6 (rightC (leftC (rightC stage14_6))) early14_6RLRL early14_6RLRR (by decide +kernel)
private theorem early14_6RL : passLayer 14 11540 (leftC (rightC stage14_6)) stage14_7 = true := combine6 (leftC (rightC stage14_6)) early14_6RLL early14_6RLR (by decide +kernel)
private theorem early14_6RRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (leftC (rightC (rightC stage14_6))))) early14_6RRLLLL early14_6RRLLLR (by decide +kernel)
private theorem early14_6RRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (leftC (rightC (rightC stage14_6))))) early14_6RRLLRL early14_6RRLLRR (by decide +kernel)
private theorem early14_6RRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC stage14_6)))) stage14_7 = true := combine6 (leftC (leftC (rightC (rightC stage14_6)))) early14_6RRLLL early14_6RRLLR (by decide +kernel)
private theorem early14_6RRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (leftC (rightC (rightC stage14_6))))) early14_6RRLRLL early14_6RRLRLR (by decide +kernel)
private theorem early14_6RRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (leftC (rightC (rightC stage14_6))))) early14_6RRLRRL early14_6RRLRRR (by decide +kernel)
private theorem early14_6RRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC stage14_6)))) stage14_7 = true := combine6 (rightC (leftC (rightC (rightC stage14_6)))) early14_6RRLRL early14_6RRLRR (by decide +kernel)
private theorem early14_6RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_6))) stage14_7 = true := combine6 (leftC (rightC (rightC stage14_6))) early14_6RRLL early14_6RRLR (by decide +kernel)
private theorem early14_6RRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (leftC (rightC (rightC (rightC stage14_6))))) early14_6RRRLLL early14_6RRRLLR (by decide +kernel)
private theorem early14_6RRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (leftC (rightC (rightC (rightC stage14_6))))) early14_6RRRLRL early14_6RRRLRR (by decide +kernel)
private theorem early14_6RRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC stage14_6)))) stage14_7 = true := combine6 (leftC (rightC (rightC (rightC stage14_6)))) early14_6RRRLL early14_6RRRLR (by decide +kernel)
private theorem early14_6RRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (leftC (rightC (rightC (rightC (rightC stage14_6))))) early14_6RRRRLL early14_6RRRRLR (by decide +kernel)
private theorem early14_6RRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (rightC stage14_6)))))) stage14_7 = true := by decide +kernel
private theorem early14_6RRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC stage14_6))))) stage14_7 = true := combine6 (rightC (rightC (rightC (rightC (rightC stage14_6))))) early14_6RRRRRL early14_6RRRRRR (by decide +kernel)
private theorem early14_6RRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC stage14_6)))) stage14_7 = true := combine6 (rightC (rightC (rightC (rightC stage14_6)))) early14_6RRRRL early14_6RRRRR (by decide +kernel)
private theorem early14_6RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_6))) stage14_7 = true := combine6 (rightC (rightC (rightC stage14_6))) early14_6RRRL early14_6RRRR (by decide +kernel)
private theorem early14_6RR : passLayer 14 11540 (rightC (rightC stage14_6)) stage14_7 = true := combine6 (rightC (rightC stage14_6)) early14_6RRL early14_6RRR (by decide +kernel)
private theorem early14_6R : passLayer 14 11540 (rightC stage14_6) stage14_7 = true := combine6 (rightC stage14_6) early14_6RL early14_6RR (by decide +kernel)
theorem early14_6 : passLayer 14 11540 stage14_6 stage14_7 = true := combine6 stage14_6 early14_6L early14_6R (by decide +kernel)
#print axioms early14_6
end
end RectangleAudit.Double
