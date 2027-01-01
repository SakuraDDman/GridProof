import BeginParts14
namespace RectangleAudit.Double
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem combine5 (c : Catalog)
    (a : passLayer 14 11540 (leftC c) stage14_6 = true)
    (b : passLayer 14 11540 (rightC c) stage14_6 = true)
    (e : passLayer 14 11540 (singletonC c) stage14_6 = true) :
    passLayer 14 11540 c stage14_6 = true := by
  unfold passLayer at *
  cases c with
  | nil => rfl
  | node k v x y =>
    simp only [leftC] at a
    simp only [rightC] at b
    simp only [singletonC,Catalog.check,Bool.and_true] at e
    simp only [Catalog.check,e,a,b,Bool.and_true]
private theorem early14_5LLLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (leftC (leftC (leftC stage14_5)))))) early14_5LLLLLLL early14_5LLLLLLR (by decide +kernel)
private theorem early14_5LLLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (leftC (leftC (leftC stage14_5)))))) early14_5LLLLLRL early14_5LLLLLRR (by decide +kernel)
private theorem early14_5LLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (leftC (leftC (leftC stage14_5))))) early14_5LLLLLL early14_5LLLLLR (by decide +kernel)
private theorem early14_5LLLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (leftC (leftC (leftC stage14_5)))))) early14_5LLLLRLL early14_5LLLLRLR (by decide +kernel)
private theorem early14_5LLLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (leftC (leftC (leftC stage14_5)))))) early14_5LLLLRRL early14_5LLLLRRR (by decide +kernel)
private theorem early14_5LLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (leftC (leftC (leftC stage14_5))))) early14_5LLLLRL early14_5LLLLRR (by decide +kernel)
private theorem early14_5LLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC stage14_5)))) stage14_6 = true := combine5 (leftC (leftC (leftC (leftC stage14_5)))) early14_5LLLLL early14_5LLLLR (by decide +kernel)
private theorem early14_5LLLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (leftC (leftC (leftC stage14_5)))))) early14_5LLLRLLL early14_5LLLRLLR (by decide +kernel)
private theorem early14_5LLLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (leftC (leftC (leftC stage14_5)))))) early14_5LLLRLRL early14_5LLLRLRR (by decide +kernel)
private theorem early14_5LLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (leftC (leftC (leftC stage14_5))))) early14_5LLLRLL early14_5LLLRLR (by decide +kernel)
private theorem early14_5LLLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (leftC (leftC (leftC stage14_5)))))) early14_5LLLRRLL early14_5LLLRRLR (by decide +kernel)
private theorem early14_5LLLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (leftC (leftC (leftC stage14_5)))))) early14_5LLLRRRL early14_5LLLRRRR (by decide +kernel)
private theorem early14_5LLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (leftC (leftC (leftC stage14_5))))) early14_5LLLRRL early14_5LLLRRR (by decide +kernel)
private theorem early14_5LLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC stage14_5)))) stage14_6 = true := combine5 (rightC (leftC (leftC (leftC stage14_5)))) early14_5LLLRL early14_5LLLRR (by decide +kernel)
private theorem early14_5LLL : passLayer 14 11540 (leftC (leftC (leftC stage14_5))) stage14_6 = true := combine5 (leftC (leftC (leftC stage14_5))) early14_5LLLL early14_5LLLR (by decide +kernel)
private theorem early14_5LLRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (rightC (leftC (leftC stage14_5)))))) early14_5LLRLLLL early14_5LLRLLLR (by decide +kernel)
private theorem early14_5LLRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (rightC (leftC (leftC stage14_5)))))) early14_5LLRLLRL early14_5LLRLLRR (by decide +kernel)
private theorem early14_5LLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (rightC (leftC (leftC stage14_5))))) early14_5LLRLLL early14_5LLRLLR (by decide +kernel)
private theorem early14_5LLRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (rightC (leftC (leftC stage14_5)))))) early14_5LLRLRLL early14_5LLRLRLR (by decide +kernel)
private theorem early14_5LLRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (rightC (leftC (leftC stage14_5)))))) early14_5LLRLRRL early14_5LLRLRRR (by decide +kernel)
private theorem early14_5LLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (rightC (leftC (leftC stage14_5))))) early14_5LLRLRL early14_5LLRLRR (by decide +kernel)
private theorem early14_5LLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC stage14_5)))) stage14_6 = true := combine5 (leftC (rightC (leftC (leftC stage14_5)))) early14_5LLRLL early14_5LLRLR (by decide +kernel)
private theorem early14_5LLRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (rightC (leftC (leftC stage14_5)))))) early14_5LLRRLLL early14_5LLRRLLR (by decide +kernel)
private theorem early14_5LLRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (rightC (leftC (leftC stage14_5)))))) early14_5LLRRLRL early14_5LLRRLRR (by decide +kernel)
private theorem early14_5LLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (rightC (leftC (leftC stage14_5))))) early14_5LLRRLL early14_5LLRRLR (by decide +kernel)
private theorem early14_5LLRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (rightC (leftC (leftC stage14_5)))))) early14_5LLRRRLL early14_5LLRRRLR (by decide +kernel)
private theorem early14_5LLRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (leftC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (rightC (leftC (leftC stage14_5)))))) early14_5LLRRRRL early14_5LLRRRRR (by decide +kernel)
private theorem early14_5LLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (rightC (leftC (leftC stage14_5))))) early14_5LLRRRL early14_5LLRRRR (by decide +kernel)
private theorem early14_5LLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC stage14_5)))) stage14_6 = true := combine5 (rightC (rightC (leftC (leftC stage14_5)))) early14_5LLRRL early14_5LLRRR (by decide +kernel)
private theorem early14_5LLR : passLayer 14 11540 (rightC (leftC (leftC stage14_5))) stage14_6 = true := combine5 (rightC (leftC (leftC stage14_5))) early14_5LLRL early14_5LLRR (by decide +kernel)
private theorem early14_5LL : passLayer 14 11540 (leftC (leftC stage14_5)) stage14_6 = true := combine5 (leftC (leftC stage14_5)) early14_5LLL early14_5LLR (by decide +kernel)
private theorem early14_5LRLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (leftC (rightC (leftC stage14_5)))))) early14_5LRLLLLL early14_5LRLLLLR (by decide +kernel)
private theorem early14_5LRLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (leftC (rightC (leftC stage14_5)))))) early14_5LRLLLRL early14_5LRLLLRR (by decide +kernel)
private theorem early14_5LRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (leftC (rightC (leftC stage14_5))))) early14_5LRLLLL early14_5LRLLLR (by decide +kernel)
private theorem early14_5LRLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (leftC (rightC (leftC stage14_5)))))) early14_5LRLLRLL early14_5LRLLRLR (by decide +kernel)
private theorem early14_5LRLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (leftC (rightC (leftC stage14_5)))))) early14_5LRLLRRL early14_5LRLLRRR (by decide +kernel)
private theorem early14_5LRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (leftC (rightC (leftC stage14_5))))) early14_5LRLLRL early14_5LRLLRR (by decide +kernel)
private theorem early14_5LRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC stage14_5)))) stage14_6 = true := combine5 (leftC (leftC (rightC (leftC stage14_5)))) early14_5LRLLL early14_5LRLLR (by decide +kernel)
private theorem early14_5LRLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (leftC (rightC (leftC stage14_5)))))) early14_5LRLRLLL early14_5LRLRLLR (by decide +kernel)
private theorem early14_5LRLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (leftC (rightC (leftC stage14_5)))))) early14_5LRLRLRL early14_5LRLRLRR (by decide +kernel)
private theorem early14_5LRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (leftC (rightC (leftC stage14_5))))) early14_5LRLRLL early14_5LRLRLR (by decide +kernel)
private theorem early14_5LRLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (leftC (rightC (leftC stage14_5)))))) early14_5LRLRRLL early14_5LRLRRLR (by decide +kernel)
private theorem early14_5LRLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (leftC (rightC (leftC stage14_5)))))) early14_5LRLRRRL early14_5LRLRRRR (by decide +kernel)
private theorem early14_5LRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (leftC (rightC (leftC stage14_5))))) early14_5LRLRRL early14_5LRLRRR (by decide +kernel)
private theorem early14_5LRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC stage14_5)))) stage14_6 = true := combine5 (rightC (leftC (rightC (leftC stage14_5)))) early14_5LRLRL early14_5LRLRR (by decide +kernel)
private theorem early14_5LRL : passLayer 14 11540 (leftC (rightC (leftC stage14_5))) stage14_6 = true := combine5 (leftC (rightC (leftC stage14_5))) early14_5LRLL early14_5LRLR (by decide +kernel)
private theorem early14_5LRRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (rightC (rightC (leftC stage14_5)))))) early14_5LRRLLLL early14_5LRRLLLR (by decide +kernel)
private theorem early14_5LRRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (rightC (rightC (leftC stage14_5)))))) early14_5LRRLLRL early14_5LRRLLRR (by decide +kernel)
private theorem early14_5LRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (rightC (rightC (leftC stage14_5))))) early14_5LRRLLL early14_5LRRLLR (by decide +kernel)
private theorem early14_5LRRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (rightC (rightC (leftC stage14_5)))))) early14_5LRRLRLL early14_5LRRLRLR (by decide +kernel)
private theorem early14_5LRRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (rightC (rightC (leftC stage14_5)))))) early14_5LRRLRRL early14_5LRRLRRR (by decide +kernel)
private theorem early14_5LRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (rightC (rightC (leftC stage14_5))))) early14_5LRRLRL early14_5LRRLRR (by decide +kernel)
private theorem early14_5LRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC stage14_5)))) stage14_6 = true := combine5 (leftC (rightC (rightC (leftC stage14_5)))) early14_5LRRLL early14_5LRRLR (by decide +kernel)
private theorem early14_5LRRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (rightC (rightC (leftC stage14_5)))))) early14_5LRRRLLL early14_5LRRRLLR (by decide +kernel)
private theorem early14_5LRRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (rightC (rightC (leftC stage14_5)))))) early14_5LRRRLRL early14_5LRRRLRR (by decide +kernel)
private theorem early14_5LRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (rightC (rightC (leftC stage14_5))))) early14_5LRRRLL early14_5LRRRLR (by decide +kernel)
private theorem early14_5LRRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (rightC (rightC (leftC stage14_5)))))) early14_5LRRRRLL early14_5LRRRRLR (by decide +kernel)
private theorem early14_5LRRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (rightC (leftC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5LRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (leftC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (rightC (rightC (leftC stage14_5)))))) early14_5LRRRRRL early14_5LRRRRRR (by decide +kernel)
private theorem early14_5LRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (rightC (rightC (leftC stage14_5))))) early14_5LRRRRL early14_5LRRRRR (by decide +kernel)
private theorem early14_5LRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC stage14_5)))) stage14_6 = true := combine5 (rightC (rightC (rightC (leftC stage14_5)))) early14_5LRRRL early14_5LRRRR (by decide +kernel)
private theorem early14_5LRR : passLayer 14 11540 (rightC (rightC (leftC stage14_5))) stage14_6 = true := combine5 (rightC (rightC (leftC stage14_5))) early14_5LRRL early14_5LRRR (by decide +kernel)
private theorem early14_5LR : passLayer 14 11540 (rightC (leftC stage14_5)) stage14_6 = true := combine5 (rightC (leftC stage14_5)) early14_5LRL early14_5LRR (by decide +kernel)
private theorem early14_5L : passLayer 14 11540 (leftC stage14_5) stage14_6 = true := combine5 (leftC stage14_5) early14_5LL early14_5LR (by decide +kernel)
private theorem early14_5RLLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (leftC (leftC (rightC stage14_5)))))) early14_5RLLLLLL early14_5RLLLLLR (by decide +kernel)
private theorem early14_5RLLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (leftC (leftC (rightC stage14_5)))))) early14_5RLLLLRL early14_5RLLLLRR (by decide +kernel)
private theorem early14_5RLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (leftC (leftC (rightC stage14_5))))) early14_5RLLLLL early14_5RLLLLR (by decide +kernel)
private theorem early14_5RLLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (leftC (leftC (rightC stage14_5)))))) early14_5RLLLRLL early14_5RLLLRLR (by decide +kernel)
private theorem early14_5RLLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (leftC (leftC (rightC stage14_5)))))) early14_5RLLLRRL early14_5RLLLRRR (by decide +kernel)
private theorem early14_5RLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (leftC (leftC (rightC stage14_5))))) early14_5RLLLRL early14_5RLLLRR (by decide +kernel)
private theorem early14_5RLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC stage14_5)))) stage14_6 = true := combine5 (leftC (leftC (leftC (rightC stage14_5)))) early14_5RLLLL early14_5RLLLR (by decide +kernel)
private theorem early14_5RLLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (leftC (leftC (rightC stage14_5)))))) early14_5RLLRLLL early14_5RLLRLLR (by decide +kernel)
private theorem early14_5RLLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (leftC (leftC (rightC stage14_5)))))) early14_5RLLRLRL early14_5RLLRLRR (by decide +kernel)
private theorem early14_5RLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (leftC (leftC (rightC stage14_5))))) early14_5RLLRLL early14_5RLLRLR (by decide +kernel)
private theorem early14_5RLLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (leftC (leftC (rightC stage14_5)))))) early14_5RLLRRLL early14_5RLLRRLR (by decide +kernel)
private theorem early14_5RLLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (leftC (leftC (rightC stage14_5)))))) early14_5RLLRRRL early14_5RLLRRRR (by decide +kernel)
private theorem early14_5RLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (leftC (leftC (rightC stage14_5))))) early14_5RLLRRL early14_5RLLRRR (by decide +kernel)
private theorem early14_5RLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC stage14_5)))) stage14_6 = true := combine5 (rightC (leftC (leftC (rightC stage14_5)))) early14_5RLLRL early14_5RLLRR (by decide +kernel)
private theorem early14_5RLL : passLayer 14 11540 (leftC (leftC (rightC stage14_5))) stage14_6 = true := combine5 (leftC (leftC (rightC stage14_5))) early14_5RLLL early14_5RLLR (by decide +kernel)
private theorem early14_5RLRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (rightC (leftC (rightC stage14_5)))))) early14_5RLRLLLL early14_5RLRLLLR (by decide +kernel)
private theorem early14_5RLRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (rightC (leftC (rightC stage14_5)))))) early14_5RLRLLRL early14_5RLRLLRR (by decide +kernel)
private theorem early14_5RLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (rightC (leftC (rightC stage14_5))))) early14_5RLRLLL early14_5RLRLLR (by decide +kernel)
private theorem early14_5RLRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (rightC (leftC (rightC stage14_5)))))) early14_5RLRLRLL early14_5RLRLRLR (by decide +kernel)
private theorem early14_5RLRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (rightC (leftC (rightC stage14_5)))))) early14_5RLRLRRL early14_5RLRLRRR (by decide +kernel)
private theorem early14_5RLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (rightC (leftC (rightC stage14_5))))) early14_5RLRLRL early14_5RLRLRR (by decide +kernel)
private theorem early14_5RLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC stage14_5)))) stage14_6 = true := combine5 (leftC (rightC (leftC (rightC stage14_5)))) early14_5RLRLL early14_5RLRLR (by decide +kernel)
private theorem early14_5RLRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (rightC (leftC (rightC stage14_5)))))) early14_5RLRRLLL early14_5RLRRLLR (by decide +kernel)
private theorem early14_5RLRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (rightC (leftC (rightC stage14_5)))))) early14_5RLRRLRL early14_5RLRRLRR (by decide +kernel)
private theorem early14_5RLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (rightC (leftC (rightC stage14_5))))) early14_5RLRRLL early14_5RLRRLR (by decide +kernel)
private theorem early14_5RLRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (rightC (leftC (rightC stage14_5)))))) early14_5RLRRRLL early14_5RLRRRLR (by decide +kernel)
private theorem early14_5RLRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (leftC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (rightC (leftC (rightC stage14_5)))))) early14_5RLRRRRL early14_5RLRRRRR (by decide +kernel)
private theorem early14_5RLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (rightC (leftC (rightC stage14_5))))) early14_5RLRRRL early14_5RLRRRR (by decide +kernel)
private theorem early14_5RLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC stage14_5)))) stage14_6 = true := combine5 (rightC (rightC (leftC (rightC stage14_5)))) early14_5RLRRL early14_5RLRRR (by decide +kernel)
private theorem early14_5RLR : passLayer 14 11540 (rightC (leftC (rightC stage14_5))) stage14_6 = true := combine5 (rightC (leftC (rightC stage14_5))) early14_5RLRL early14_5RLRR (by decide +kernel)
private theorem early14_5RL : passLayer 14 11540 (leftC (rightC stage14_5)) stage14_6 = true := combine5 (leftC (rightC stage14_5)) early14_5RLL early14_5RLR (by decide +kernel)
private theorem early14_5RRLLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (leftC (rightC (rightC stage14_5)))))) early14_5RRLLLLL early14_5RRLLLLR (by decide +kernel)
private theorem early14_5RRLLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (leftC (rightC (rightC stage14_5)))))) early14_5RRLLLRL early14_5RRLLLRR (by decide +kernel)
private theorem early14_5RRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (leftC (rightC (rightC stage14_5))))) early14_5RRLLLL early14_5RRLLLR (by decide +kernel)
private theorem early14_5RRLLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (leftC (rightC (rightC stage14_5)))))) early14_5RRLLRLL early14_5RRLLRLR (by decide +kernel)
private theorem early14_5RRLLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (leftC (rightC (rightC stage14_5)))))) early14_5RRLLRRL early14_5RRLLRRR (by decide +kernel)
private theorem early14_5RRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (leftC (rightC (rightC stage14_5))))) early14_5RRLLRL early14_5RRLLRR (by decide +kernel)
private theorem early14_5RRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC stage14_5)))) stage14_6 = true := combine5 (leftC (leftC (rightC (rightC stage14_5)))) early14_5RRLLL early14_5RRLLR (by decide +kernel)
private theorem early14_5RRLRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (leftC (rightC (rightC stage14_5)))))) early14_5RRLRLLL early14_5RRLRLLR (by decide +kernel)
private theorem early14_5RRLRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (leftC (rightC (rightC stage14_5)))))) early14_5RRLRLRL early14_5RRLRLRR (by decide +kernel)
private theorem early14_5RRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (leftC (rightC (rightC stage14_5))))) early14_5RRLRLL early14_5RRLRLR (by decide +kernel)
private theorem early14_5RRLRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (leftC (rightC (rightC stage14_5)))))) early14_5RRLRRLL early14_5RRLRRLR (by decide +kernel)
private theorem early14_5RRLRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (leftC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (leftC (rightC (rightC stage14_5)))))) early14_5RRLRRRL early14_5RRLRRRR (by decide +kernel)
private theorem early14_5RRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (leftC (rightC (rightC stage14_5))))) early14_5RRLRRL early14_5RRLRRR (by decide +kernel)
private theorem early14_5RRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC stage14_5)))) stage14_6 = true := combine5 (rightC (leftC (rightC (rightC stage14_5)))) early14_5RRLRL early14_5RRLRR (by decide +kernel)
private theorem early14_5RRL : passLayer 14 11540 (leftC (rightC (rightC stage14_5))) stage14_6 = true := combine5 (leftC (rightC (rightC stage14_5))) early14_5RRLL early14_5RRLR (by decide +kernel)
private theorem early14_5RRRLLLL : passLayer 14 11540 (leftC (leftC (leftC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLLLR : passLayer 14 11540 (rightC (leftC (leftC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (leftC (rightC (rightC (rightC stage14_5)))))) early14_5RRRLLLL early14_5RRRLLLR (by decide +kernel)
private theorem early14_5RRRLLRL : passLayer 14 11540 (leftC (rightC (leftC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLLRR : passLayer 14 11540 (rightC (rightC (leftC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (leftC (rightC (rightC (rightC stage14_5)))))) early14_5RRRLLRL early14_5RRRLLRR (by decide +kernel)
private theorem early14_5RRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (leftC (rightC (rightC (rightC stage14_5))))) early14_5RRRLLL early14_5RRRLLR (by decide +kernel)
private theorem early14_5RRRLRLL : passLayer 14 11540 (leftC (leftC (rightC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLRLR : passLayer 14 11540 (rightC (leftC (rightC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (leftC (rightC (rightC (rightC stage14_5)))))) early14_5RRRLRLL early14_5RRRLRLR (by decide +kernel)
private theorem early14_5RRRLRRL : passLayer 14 11540 (leftC (rightC (rightC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLRRR : passLayer 14 11540 (rightC (rightC (rightC (leftC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (leftC (rightC (rightC (rightC stage14_5)))))) early14_5RRRLRRL early14_5RRRLRRR (by decide +kernel)
private theorem early14_5RRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (leftC (rightC (rightC (rightC stage14_5))))) early14_5RRRLRL early14_5RRRLRR (by decide +kernel)
private theorem early14_5RRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC stage14_5)))) stage14_6 = true := combine5 (leftC (rightC (rightC (rightC stage14_5)))) early14_5RRRLL early14_5RRRLR (by decide +kernel)
private theorem early14_5RRRRLLL : passLayer 14 11540 (leftC (leftC (leftC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRLLR : passLayer 14 11540 (rightC (leftC (leftC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (leftC (rightC (rightC (rightC (rightC stage14_5)))))) early14_5RRRRLLL early14_5RRRRLLR (by decide +kernel)
private theorem early14_5RRRRLRL : passLayer 14 11540 (leftC (rightC (leftC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRLRR : passLayer 14 11540 (rightC (rightC (leftC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (leftC (rightC (rightC (rightC (rightC stage14_5)))))) early14_5RRRRLRL early14_5RRRRLRR (by decide +kernel)
private theorem early14_5RRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (leftC (rightC (rightC (rightC (rightC stage14_5))))) early14_5RRRRLL early14_5RRRRLR (by decide +kernel)
private theorem early14_5RRRRRLL : passLayer 14 11540 (leftC (leftC (rightC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRRLR : passLayer 14 11540 (rightC (leftC (rightC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (leftC (rightC (rightC (rightC (rightC (rightC stage14_5)))))) early14_5RRRRRLL early14_5RRRRRLR (by decide +kernel)
private theorem early14_5RRRRRRL : passLayer 14 11540 (leftC (rightC (rightC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (rightC (rightC stage14_5))))))) stage14_6 = true := by decide +kernel
private theorem early14_5RRRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC (rightC stage14_5)))))) stage14_6 = true := combine5 (rightC (rightC (rightC (rightC (rightC (rightC stage14_5)))))) early14_5RRRRRRL early14_5RRRRRRR (by decide +kernel)
private theorem early14_5RRRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC (rightC stage14_5))))) stage14_6 = true := combine5 (rightC (rightC (rightC (rightC (rightC stage14_5))))) early14_5RRRRRL early14_5RRRRRR (by decide +kernel)
private theorem early14_5RRRR : passLayer 14 11540 (rightC (rightC (rightC (rightC stage14_5)))) stage14_6 = true := combine5 (rightC (rightC (rightC (rightC stage14_5)))) early14_5RRRRL early14_5RRRRR (by decide +kernel)
private theorem early14_5RRR : passLayer 14 11540 (rightC (rightC (rightC stage14_5))) stage14_6 = true := combine5 (rightC (rightC (rightC stage14_5))) early14_5RRRL early14_5RRRR (by decide +kernel)
private theorem early14_5RR : passLayer 14 11540 (rightC (rightC stage14_5)) stage14_6 = true := combine5 (rightC (rightC stage14_5)) early14_5RRL early14_5RRR (by decide +kernel)
private theorem early14_5R : passLayer 14 11540 (rightC stage14_5) stage14_6 = true := combine5 (rightC stage14_5) early14_5RL early14_5RR (by decide +kernel)
theorem early14_5 : passLayer 14 11540 stage14_5 stage14_6 = true := combine5 stage14_5 early14_5L early14_5R (by decide +kernel)
#print axioms early14_5
end
end RectangleAudit.Double
