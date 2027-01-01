import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_6Part0LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LLLLLL Run13_6Part0LLLLLR (by decide +kernel)
private theorem Run13_6Part0LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LLLLRL Run13_6Part0LLLLRR (by decide +kernel)
private theorem Run13_6Part0LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LLLLL Run13_6Part0LLLLR (by decide +kernel)
private theorem Run13_6Part0LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LLLRLL Run13_6Part0LLLRLR (by decide +kernel)
private theorem Run13_6Part0LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LLLRL Run13_6Part0LLLRR (by decide +kernel)
private theorem Run13_6Part0LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))) Run13_6Part0LLLL Run13_6Part0LLLR (by decide +kernel)
private theorem Run13_6Part0LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LLRLLL Run13_6Part0LLRLLR (by decide +kernel)
private theorem Run13_6Part0LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LLRLL Run13_6Part0LLRLR (by decide +kernel)
private theorem Run13_6Part0LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LLRRLL Run13_6Part0LLRRLR (by decide +kernel)
private theorem Run13_6Part0LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LLRRL Run13_6Part0LLRRR (by decide +kernel)
private theorem Run13_6Part0LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_6))))) Run13_6Part0LLRL Run13_6Part0LLRR (by decide +kernel)
private theorem Run13_6Part0LL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC stage13_6)))) Run13_6Part0LLL Run13_6Part0LLR (by decide +kernel)
private theorem Run13_6Part0LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LRLLLL Run13_6Part0LRLLLR (by decide +kernel)
private theorem Run13_6Part0LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LRLLRL Run13_6Part0LRLLRR (by decide +kernel)
private theorem Run13_6Part0LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LRLLL Run13_6Part0LRLLR (by decide +kernel)
private theorem Run13_6Part0LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LRLRLL Run13_6Part0LRLRLR (by decide +kernel)
private theorem Run13_6Part0LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LRLRL Run13_6Part0LRLRR (by decide +kernel)
private theorem Run13_6Part0LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))) Run13_6Part0LRLL Run13_6Part0LRLR (by decide +kernel)
private theorem Run13_6Part0LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LRRLLL Run13_6Part0LRRLLR (by decide +kernel)
private theorem Run13_6Part0LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LRRLL Run13_6Part0LRRLR (by decide +kernel)
private theorem Run13_6Part0LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0LRRRLL Run13_6Part0LRRRLR (by decide +kernel)
private theorem Run13_6Part0LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0LRRRL Run13_6Part0LRRRR (by decide +kernel)
private theorem Run13_6Part0LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_6))))) Run13_6Part0LRRL Run13_6Part0LRRR (by decide +kernel)
private theorem Run13_6Part0LR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC stage13_6)))) Run13_6Part0LRL Run13_6Part0LRR (by decide +kernel)
private theorem Run13_6Part0L : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_6))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC stage13_6))) Run13_6Part0LL Run13_6Part0LR (by decide +kernel)
private theorem Run13_6Part0RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RLLLLL Run13_6Part0RLLLLR (by decide +kernel)
private theorem Run13_6Part0RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RLLLRL Run13_6Part0RLLLRR (by decide +kernel)
private theorem Run13_6Part0RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RLLLL Run13_6Part0RLLLR (by decide +kernel)
private theorem Run13_6Part0RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RLLRLL Run13_6Part0RLLRLR (by decide +kernel)
private theorem Run13_6Part0RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RLLRL Run13_6Part0RLLRR (by decide +kernel)
private theorem Run13_6Part0RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))) Run13_6Part0RLLL Run13_6Part0RLLR (by decide +kernel)
private theorem Run13_6Part0RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RLRLLL Run13_6Part0RLRLLR (by decide +kernel)
private theorem Run13_6Part0RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RLRLL Run13_6Part0RLRLR (by decide +kernel)
private theorem Run13_6Part0RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RLRRLL Run13_6Part0RLRRLR (by decide +kernel)
private theorem Run13_6Part0RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RLRRL Run13_6Part0RLRRR (by decide +kernel)
private theorem Run13_6Part0RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_6))))) Run13_6Part0RLRL Run13_6Part0RLRR (by decide +kernel)
private theorem Run13_6Part0RL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC stage13_6)))) Run13_6Part0RLL Run13_6Part0RLR (by decide +kernel)
private theorem Run13_6Part0RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RRLLLL Run13_6Part0RRLLLR (by decide +kernel)
private theorem Run13_6Part0RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RRLLL Run13_6Part0RRLLR (by decide +kernel)
private theorem Run13_6Part0RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RRLRLL Run13_6Part0RRLRLR (by decide +kernel)
private theorem Run13_6Part0RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RRLRL Run13_6Part0RRLRR (by decide +kernel)
private theorem Run13_6Part0RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))) Run13_6Part0RRLL Run13_6Part0RRLR (by decide +kernel)
private theorem Run13_6Part0RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RRRLLL Run13_6Part0RRRLLR (by decide +kernel)
private theorem Run13_6Part0RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RRRLL Run13_6Part0RRRLR (by decide +kernel)
private theorem Run13_6Part0RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) Run13_6Part0RRRRLL Run13_6Part0RRRRLR (by decide +kernel)
private theorem Run13_6Part0RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part0RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6)))))) Run13_6Part0RRRRL Run13_6Part0RRRRR (by decide +kernel)
private theorem Run13_6Part0RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_6))))) Run13_6Part0RRRL Run13_6Part0RRRR (by decide +kernel)
private theorem Run13_6Part0RR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (lhsC stage13_6)))) Run13_6Part0RRL Run13_6Part0RRR (by decide +kernel)
private theorem Run13_6Part0R : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_6))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC stage13_6))) Run13_6Part0RL Run13_6Part0RR (by decide +kernel)
theorem Run13_6Part0 : passLayer 13 11340 (lhsC (lhsC stage13_6)) stage13_7 = true := glue13 (lhsC (lhsC stage13_6)) Run13_6Part0L Run13_6Part0R (by decide +kernel)
#print axioms Run13_6Part0
end
end RectangleAudit.Thirteen
