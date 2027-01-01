import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine4 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_5 = true)
    (b : passLayer 14 11540 (rightC c) stage14_5 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_5 = true) :
    passLayer 14 11540 c stage14_5 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_4LLLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (leftC (leftC (leftC stage14_4)))))) early14_4LLLLLLL early14_4LLLLLLR (by decide +kernel)
private theorem early14_4LLLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (leftC (leftC (leftC stage14_4)))))) early14_4LLLLLRL early14_4LLLLLRR (by decide +kernel)
private theorem early14_4LLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (leftC (leftC (leftC stage14_4))))) early14_4LLLLLL early14_4LLLLLR (by decide +kernel)
private theorem early14_4LLLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (leftC (leftC (leftC stage14_4)))))) early14_4LLLLRLL early14_4LLLLRLR (by decide +kernel)
private theorem early14_4LLLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (leftC (leftC (leftC stage14_4)))))) early14_4LLLLRRL early14_4LLLLRRR (by decide +kernel)
private theorem early14_4LLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (leftC (leftC (leftC stage14_4))))) early14_4LLLLRL early14_4LLLLRR (by decide +kernel)
private theorem early14_4LLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC stage14_4)))) stage14_5 = true := combine4 (leftC (leftC (leftC (leftC stage14_4)))) early14_4LLLLL early14_4LLLLR (by decide +kernel)
private theorem early14_4LLLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (leftC (leftC (leftC stage14_4)))))) early14_4LLLRLLL early14_4LLLRLLR (by decide +kernel)
private theorem early14_4LLLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (leftC (leftC (leftC stage14_4)))))) early14_4LLLRLRL early14_4LLLRLRR (by decide +kernel)
private theorem early14_4LLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (leftC (leftC (leftC stage14_4))))) early14_4LLLRLL early14_4LLLRLR (by decide +kernel)
private theorem early14_4LLLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (leftC (leftC (leftC stage14_4)))))) early14_4LLLRRLL early14_4LLLRRLR (by decide +kernel)
private theorem early14_4LLLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (leftC (leftC (leftC stage14_4)))))) early14_4LLLRRRL early14_4LLLRRRR (by decide +kernel)
private theorem early14_4LLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (leftC (leftC (leftC stage14_4))))) early14_4LLLRRL early14_4LLLRRR (by decide +kernel)
private theorem early14_4LLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC stage14_4)))) stage14_5 = true := combine4 (rightC (leftC (leftC (leftC stage14_4)))) early14_4LLLRL early14_4LLLRR (by decide +kernel)
private theorem early14_4LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_4))) stage14_5 = true := combine4 (leftC (leftC (leftC stage14_4))) early14_4LLLL early14_4LLLR (by decide +kernel)
private theorem early14_4LLRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (rightC (leftC (leftC stage14_4)))))) early14_4LLRLLLL early14_4LLRLLLR (by decide +kernel)
private theorem early14_4LLRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (rightC (leftC (leftC stage14_4)))))) early14_4LLRLLRL early14_4LLRLLRR (by decide +kernel)
private theorem early14_4LLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (rightC (leftC (leftC stage14_4))))) early14_4LLRLLL early14_4LLRLLR (by decide +kernel)
private theorem early14_4LLRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (rightC (leftC (leftC stage14_4)))))) early14_4LLRLRLL early14_4LLRLRLR (by decide +kernel)
private theorem early14_4LLRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (rightC (leftC (leftC stage14_4)))))) early14_4LLRLRRL early14_4LLRLRRR (by decide +kernel)
private theorem early14_4LLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (rightC (leftC (leftC stage14_4))))) early14_4LLRLRL early14_4LLRLRR (by decide +kernel)
private theorem early14_4LLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC stage14_4)))) stage14_5 = true := combine4 (leftC (rightC (leftC (leftC stage14_4)))) early14_4LLRLL early14_4LLRLR (by decide +kernel)
private theorem early14_4LLRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (rightC (leftC (leftC stage14_4)))))) early14_4LLRRLLL early14_4LLRRLLR (by decide +kernel)
private theorem early14_4LLRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (rightC (leftC (leftC stage14_4)))))) early14_4LLRRLRL early14_4LLRRLRR (by decide +kernel)
private theorem early14_4LLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (rightC (leftC (leftC stage14_4))))) early14_4LLRRLL early14_4LLRRLR (by decide +kernel)
private theorem early14_4LLRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (rightC (leftC (leftC stage14_4)))))) early14_4LLRRRLL early14_4LLRRRLR (by decide +kernel)
private theorem early14_4LLRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (leftC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (rightC (leftC (leftC stage14_4)))))) early14_4LLRRRRL early14_4LLRRRRR (by decide +kernel)
private theorem early14_4LLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (rightC (leftC (leftC stage14_4))))) early14_4LLRRRL early14_4LLRRRR (by decide +kernel)
private theorem early14_4LLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC stage14_4)))) stage14_5 = true := combine4 (rightC (rightC (leftC (leftC stage14_4)))) early14_4LLRRL early14_4LLRRR (by decide +kernel)
private theorem early14_4LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_4))) stage14_5 = true := combine4 (rightC (leftC (leftC stage14_4))) early14_4LLRL early14_4LLRR (by decide +kernel)
private theorem early14_4LL : passLayer 14 11540 (leftC (leftC stage14_4)) stage14_5 = true := combine4 (leftC (leftC stage14_4)) early14_4LLL early14_4LLR (by decide +kernel)
private theorem early14_4LRLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (leftC (rightC (leftC stage14_4)))))) early14_4LRLLLLL early14_4LRLLLLR (by decide +kernel)
private theorem early14_4LRLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (leftC (rightC (leftC stage14_4)))))) early14_4LRLLLRL early14_4LRLLLRR (by decide +kernel)
private theorem early14_4LRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (leftC (rightC (leftC stage14_4))))) early14_4LRLLLL early14_4LRLLLR (by decide +kernel)
private theorem early14_4LRLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (leftC (rightC (leftC stage14_4)))))) early14_4LRLLRLL early14_4LRLLRLR (by decide +kernel)
private theorem early14_4LRLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (leftC (rightC (leftC stage14_4)))))) early14_4LRLLRRL early14_4LRLLRRR (by decide +kernel)
private theorem early14_4LRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (leftC (rightC (leftC stage14_4))))) early14_4LRLLRL early14_4LRLLRR (by decide +kernel)
private theorem early14_4LRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC stage14_4)))) stage14_5 = true := combine4 (leftC (leftC (rightC (leftC stage14_4)))) early14_4LRLLL early14_4LRLLR (by decide +kernel)
private theorem early14_4LRLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (leftC (rightC (leftC stage14_4)))))) early14_4LRLRLLL early14_4LRLRLLR (by decide +kernel)
private theorem early14_4LRLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (leftC (rightC (leftC stage14_4)))))) early14_4LRLRLRL early14_4LRLRLRR (by decide +kernel)
private theorem early14_4LRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (leftC (rightC (leftC stage14_4))))) early14_4LRLRLL early14_4LRLRLR (by decide +kernel)
private theorem early14_4LRLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (leftC (rightC (leftC stage14_4)))))) early14_4LRLRRLL early14_4LRLRRLR (by decide +kernel)
private theorem early14_4LRLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (leftC (rightC (leftC stage14_4)))))) early14_4LRLRRRL early14_4LRLRRRR (by decide +kernel)
private theorem early14_4LRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (leftC (rightC (leftC stage14_4))))) early14_4LRLRRL early14_4LRLRRR (by decide +kernel)
private theorem early14_4LRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC stage14_4)))) stage14_5 = true := combine4 (rightC (leftC (rightC (leftC stage14_4)))) early14_4LRLRL early14_4LRLRR (by decide +kernel)
private theorem early14_4LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_4))) stage14_5 = true := combine4 (leftC (rightC (leftC stage14_4))) early14_4LRLL early14_4LRLR (by decide +kernel)
private theorem early14_4LRRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (rightC (rightC (leftC stage14_4)))))) early14_4LRRLLLL early14_4LRRLLLR (by decide +kernel)
private theorem early14_4LRRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (rightC (rightC (leftC stage14_4)))))) early14_4LRRLLRL early14_4LRRLLRR (by decide +kernel)
private theorem early14_4LRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (rightC (rightC (leftC stage14_4))))) early14_4LRRLLL early14_4LRRLLR (by decide +kernel)
private theorem early14_4LRRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (rightC (rightC (leftC stage14_4)))))) early14_4LRRLRLL early14_4LRRLRLR (by decide +kernel)
private theorem early14_4LRRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (rightC (rightC (leftC stage14_4)))))) early14_4LRRLRRL early14_4LRRLRRR (by decide +kernel)
private theorem early14_4LRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (rightC (rightC (leftC stage14_4))))) early14_4LRRLRL early14_4LRRLRR (by decide +kernel)
private theorem early14_4LRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC stage14_4)))) stage14_5 = true := combine4 (leftC (rightC (rightC (leftC stage14_4)))) early14_4LRRLL early14_4LRRLR (by decide +kernel)
private theorem early14_4LRRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (rightC (rightC (leftC stage14_4)))))) early14_4LRRRLLL early14_4LRRRLLR (by decide +kernel)
private theorem early14_4LRRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (rightC (rightC (leftC stage14_4)))))) early14_4LRRRLRL early14_4LRRRLRR (by decide +kernel)
private theorem early14_4LRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (rightC (rightC (leftC stage14_4))))) early14_4LRRRLL early14_4LRRRLR (by decide +kernel)
private theorem early14_4LRRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (rightC (rightC (leftC stage14_4)))))) early14_4LRRRRLL early14_4LRRRRLR (by decide +kernel)
private theorem early14_4LRRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (rightC (leftC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4LRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (leftC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (rightC (rightC (leftC stage14_4)))))) early14_4LRRRRRL early14_4LRRRRRR (by decide +kernel)
private theorem early14_4LRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (rightC (rightC (leftC stage14_4))))) early14_4LRRRRL early14_4LRRRRR (by decide +kernel)
private theorem early14_4LRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC stage14_4)))) stage14_5 = true := combine4 (rightC (rightC (rightC (leftC stage14_4)))) early14_4LRRRL early14_4LRRRR (by decide +kernel)
private theorem early14_4LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_4))) stage14_5 = true := combine4 (rightC (rightC (leftC stage14_4))) early14_4LRRL early14_4LRRR (by decide +kernel)
private theorem early14_4LR : passLayer 14 11540 (rightC (leftC stage14_4)) stage14_5 = true := combine4 (rightC (leftC stage14_4)) early14_4LRL early14_4LRR (by decide +kernel)
private theorem early14_4L : passLayer 14 11540 (leftC stage14_4) stage14_5 = true := combine4 (leftC stage14_4) early14_4LL early14_4LR (by decide +kernel)
private theorem early14_4RLLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (leftC (leftC (rightC stage14_4)))))) early14_4RLLLLLL early14_4RLLLLLR (by decide +kernel)
private theorem early14_4RLLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (leftC (leftC (rightC stage14_4)))))) early14_4RLLLLRL early14_4RLLLLRR (by decide +kernel)
private theorem early14_4RLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (leftC (leftC (rightC stage14_4))))) early14_4RLLLLL early14_4RLLLLR (by decide +kernel)
private theorem early14_4RLLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (leftC (leftC (rightC stage14_4)))))) early14_4RLLLRLL early14_4RLLLRLR (by decide +kernel)
private theorem early14_4RLLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (leftC (leftC (rightC stage14_4)))))) early14_4RLLLRRL early14_4RLLLRRR (by decide +kernel)
private theorem early14_4RLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (leftC (leftC (rightC stage14_4))))) early14_4RLLLRL early14_4RLLLRR (by decide +kernel)
private theorem early14_4RLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC stage14_4)))) stage14_5 = true := combine4 (leftC (leftC (leftC (rightC stage14_4)))) early14_4RLLLL early14_4RLLLR (by decide +kernel)
private theorem early14_4RLLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (leftC (leftC (rightC stage14_4)))))) early14_4RLLRLLL early14_4RLLRLLR (by decide +kernel)
private theorem early14_4RLLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (leftC (leftC (rightC stage14_4)))))) early14_4RLLRLRL early14_4RLLRLRR (by decide +kernel)
private theorem early14_4RLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (leftC (leftC (rightC stage14_4))))) early14_4RLLRLL early14_4RLLRLR (by decide +kernel)
private theorem early14_4RLLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (leftC (leftC (rightC stage14_4)))))) early14_4RLLRRLL early14_4RLLRRLR (by decide +kernel)
private theorem early14_4RLLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (leftC (leftC (rightC stage14_4)))))) early14_4RLLRRRL early14_4RLLRRRR (by decide +kernel)
private theorem early14_4RLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (leftC (leftC (rightC stage14_4))))) early14_4RLLRRL early14_4RLLRRR (by decide +kernel)
private theorem early14_4RLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC stage14_4)))) stage14_5 = true := combine4 (rightC (leftC (leftC (rightC stage14_4)))) early14_4RLLRL early14_4RLLRR (by decide +kernel)
private theorem early14_4RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_4))) stage14_5 = true := combine4 (leftC (leftC (rightC stage14_4))) early14_4RLLL early14_4RLLR (by decide +kernel)
private theorem early14_4RLRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (rightC (leftC (rightC stage14_4)))))) early14_4RLRLLLL early14_4RLRLLLR (by decide +kernel)
private theorem early14_4RLRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (rightC (leftC (rightC stage14_4)))))) early14_4RLRLLRL early14_4RLRLLRR (by decide +kernel)
private theorem early14_4RLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (rightC (leftC (rightC stage14_4))))) early14_4RLRLLL early14_4RLRLLR (by decide +kernel)
private theorem early14_4RLRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (rightC (leftC (rightC stage14_4)))))) early14_4RLRLRLL early14_4RLRLRLR (by decide +kernel)
private theorem early14_4RLRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (rightC (leftC (rightC stage14_4)))))) early14_4RLRLRRL early14_4RLRLRRR (by decide +kernel)
private theorem early14_4RLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (rightC (leftC (rightC stage14_4))))) early14_4RLRLRL early14_4RLRLRR (by decide +kernel)
private theorem early14_4RLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC stage14_4)))) stage14_5 = true := combine4 (leftC (rightC (leftC (rightC stage14_4)))) early14_4RLRLL early14_4RLRLR (by decide +kernel)
private theorem early14_4RLRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (rightC (leftC (rightC stage14_4)))))) early14_4RLRRLLL early14_4RLRRLLR (by decide +kernel)
private theorem early14_4RLRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (rightC (leftC (rightC stage14_4)))))) early14_4RLRRLRL early14_4RLRRLRR (by decide +kernel)
private theorem early14_4RLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (rightC (leftC (rightC stage14_4))))) early14_4RLRRLL early14_4RLRRLR (by decide +kernel)
private theorem early14_4RLRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (rightC (leftC (rightC stage14_4)))))) early14_4RLRRRLL early14_4RLRRRLR (by decide +kernel)
private theorem early14_4RLRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (leftC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (rightC (leftC (rightC stage14_4)))))) early14_4RLRRRRL early14_4RLRRRRR (by decide +kernel)
private theorem early14_4RLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (rightC (leftC (rightC stage14_4))))) early14_4RLRRRL early14_4RLRRRR (by decide +kernel)
private theorem early14_4RLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC stage14_4)))) stage14_5 = true := combine4 (rightC (rightC (leftC (rightC stage14_4)))) early14_4RLRRL early14_4RLRRR (by decide +kernel)
private theorem early14_4RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_4))) stage14_5 = true := combine4 (rightC (leftC (rightC stage14_4))) early14_4RLRL early14_4RLRR (by decide +kernel)
private theorem early14_4RL : passLayer 14 11540 (leftC (rightC stage14_4)) stage14_5 = true := combine4 (leftC (rightC stage14_4)) early14_4RLL early14_4RLR (by decide +kernel)
private theorem early14_4RRLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (leftC (rightC (rightC stage14_4)))))) early14_4RRLLLLL early14_4RRLLLLR (by decide +kernel)
private theorem early14_4RRLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (leftC (rightC (rightC stage14_4)))))) early14_4RRLLLRL early14_4RRLLLRR (by decide +kernel)
private theorem early14_4RRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (leftC (rightC (rightC stage14_4))))) early14_4RRLLLL early14_4RRLLLR (by decide +kernel)
private theorem early14_4RRLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (leftC (rightC (rightC stage14_4)))))) early14_4RRLLRLL early14_4RRLLRLR (by decide +kernel)
private theorem early14_4RRLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (leftC (rightC (rightC stage14_4)))))) early14_4RRLLRRL early14_4RRLLRRR (by decide +kernel)
private theorem early14_4RRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (leftC (rightC (rightC stage14_4))))) early14_4RRLLRL early14_4RRLLRR (by decide +kernel)
private theorem early14_4RRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC stage14_4)))) stage14_5 = true := combine4 (leftC (leftC (rightC (rightC stage14_4)))) early14_4RRLLL early14_4RRLLR (by decide +kernel)
private theorem early14_4RRLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (leftC (rightC (rightC stage14_4)))))) early14_4RRLRLLL early14_4RRLRLLR (by decide +kernel)
private theorem early14_4RRLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (leftC (rightC (rightC stage14_4)))))) early14_4RRLRLRL early14_4RRLRLRR (by decide +kernel)
private theorem early14_4RRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (leftC (rightC (rightC stage14_4))))) early14_4RRLRLL early14_4RRLRLR (by decide +kernel)
private theorem early14_4RRLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (leftC (rightC (rightC stage14_4)))))) early14_4RRLRRLL early14_4RRLRRLR (by decide +kernel)
private theorem early14_4RRLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (leftC (rightC (rightC stage14_4)))))) early14_4RRLRRRL early14_4RRLRRRR (by decide +kernel)
private theorem early14_4RRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (leftC (rightC (rightC stage14_4))))) early14_4RRLRRL early14_4RRLRRR (by decide +kernel)
private theorem early14_4RRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC stage14_4)))) stage14_5 = true := combine4 (rightC (leftC (rightC (rightC stage14_4)))) early14_4RRLRL early14_4RRLRR (by decide +kernel)
private theorem early14_4RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_4))) stage14_5 = true := combine4 (leftC (rightC (rightC stage14_4))) early14_4RRLL early14_4RRLR (by decide +kernel)
private theorem early14_4RRRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (leftC (rightC (rightC (rightC stage14_4)))))) early14_4RRRLLLL early14_4RRRLLLR (by decide +kernel)
private theorem early14_4RRRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (leftC (rightC (rightC (rightC stage14_4)))))) early14_4RRRLLRL early14_4RRRLLRR (by decide +kernel)
private theorem early14_4RRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (leftC (rightC (rightC (rightC stage14_4))))) early14_4RRRLLL early14_4RRRLLR (by decide +kernel)
private theorem early14_4RRRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (leftC (rightC (rightC (rightC stage14_4)))))) early14_4RRRLRLL early14_4RRRLRLR (by decide +kernel)
private theorem early14_4RRRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (leftC (rightC (rightC (rightC stage14_4)))))) early14_4RRRLRRL early14_4RRRLRRR (by decide +kernel)
private theorem early14_4RRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (leftC (rightC (rightC (rightC stage14_4))))) early14_4RRRLRL early14_4RRRLRR (by decide +kernel)
private theorem early14_4RRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC stage14_4)))) stage14_5 = true := combine4 (leftC (rightC (rightC (rightC stage14_4)))) early14_4RRRLL early14_4RRRLR (by decide +kernel)
private theorem early14_4RRRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (leftC (rightC (rightC (rightC (rightC stage14_4)))))) early14_4RRRRLLL early14_4RRRRLLR (by decide +kernel)
private theorem early14_4RRRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (leftC (rightC (rightC (rightC (rightC stage14_4)))))) early14_4RRRRLRL early14_4RRRRLRR (by decide +kernel)
private theorem early14_4RRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (leftC (rightC (rightC (rightC (rightC stage14_4))))) early14_4RRRRLL early14_4RRRRLR (by decide +kernel)
private theorem early14_4RRRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (leftC (rightC (rightC (rightC (rightC (rightC stage14_4)))))) early14_4RRRRRLL early14_4RRRRRLR (by decide +kernel)
private theorem early14_4RRRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (rightC (rightC stage14_4))))))) stage14_5 = true := by decide +kernel
private theorem early14_4RRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (rightC stage14_4)))))) stage14_5 = true := combine4 (rightC (rightC (rightC (rightC (rightC (rightC stage14_4)))))) early14_4RRRRRRL early14_4RRRRRRR (by decide +kernel)
private theorem early14_4RRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC stage14_4))))) stage14_5 = true := combine4 (rightC (rightC (rightC (rightC (rightC stage14_4))))) early14_4RRRRRL early14_4RRRRRR (by decide +kernel)
private theorem early14_4RRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC stage14_4)))) stage14_5 = true := combine4 (rightC (rightC (rightC (rightC stage14_4)))) early14_4RRRRL early14_4RRRRR (by decide +kernel)
private theorem early14_4RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_4))) stage14_5 = true := combine4 (rightC (rightC (rightC stage14_4))) early14_4RRRL early14_4RRRR (by decide +kernel)
private theorem early14_4RR : passLayer 14 11540 (rightC (rightC stage14_4)) stage14_5 = true := combine4 (rightC (rightC stage14_4)) early14_4RRL early14_4RRR (by decide +kernel)
private theorem early14_4R : passLayer 14 11540 (rightC stage14_4) stage14_5 = true := combine4 (rightC stage14_4) early14_4RL early14_4RR (by decide +kernel)
theorem early14_4 : passLayer 14 11540 stage14_4 stage14_5 = true := combine4 stage14_4 early14_4L early14_4R (by decide +kernel)
#print axioms early14_4
end
end RectangleAudit.Double
