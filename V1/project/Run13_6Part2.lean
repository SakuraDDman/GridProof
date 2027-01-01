import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_6Part2LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LLLLLL Run13_6Part2LLLLLR (by decide +kernel)
private theorem Run13_6Part2LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LLLLRL Run13_6Part2LLLLRR (by decide +kernel)
private theorem Run13_6Part2LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LLLLL Run13_6Part2LLLLR (by decide +kernel)
private theorem Run13_6Part2LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LLLRLL Run13_6Part2LLLRLR (by decide +kernel)
private theorem Run13_6Part2LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LLLRL Run13_6Part2LLLRR (by decide +kernel)
private theorem Run13_6Part2LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))) Run13_6Part2LLLL Run13_6Part2LLLR (by decide +kernel)
private theorem Run13_6Part2LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LLRLLL Run13_6Part2LLRLLR (by decide +kernel)
private theorem Run13_6Part2LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LLRLL Run13_6Part2LLRLR (by decide +kernel)
private theorem Run13_6Part2LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LLRRLL Run13_6Part2LLRRLR (by decide +kernel)
private theorem Run13_6Part2LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LLRRL Run13_6Part2LLRRR (by decide +kernel)
private theorem Run13_6Part2LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_6))))) Run13_6Part2LLRL Run13_6Part2LLRR (by decide +kernel)
private theorem Run13_6Part2LL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC stage13_6)))) Run13_6Part2LLL Run13_6Part2LLR (by decide +kernel)
private theorem Run13_6Part2LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LRLLLL Run13_6Part2LRLLLR (by decide +kernel)
private theorem Run13_6Part2LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LRLLRL Run13_6Part2LRLLRR (by decide +kernel)
private theorem Run13_6Part2LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LRLLL Run13_6Part2LRLLR (by decide +kernel)
private theorem Run13_6Part2LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LRLRLL Run13_6Part2LRLRLR (by decide +kernel)
private theorem Run13_6Part2LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LRLRL Run13_6Part2LRLRR (by decide +kernel)
private theorem Run13_6Part2LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))) Run13_6Part2LRLL Run13_6Part2LRLR (by decide +kernel)
private theorem Run13_6Part2LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LRRLLL Run13_6Part2LRRLLR (by decide +kernel)
private theorem Run13_6Part2LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LRRLL Run13_6Part2LRRLR (by decide +kernel)
private theorem Run13_6Part2LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2LRRRLL Run13_6Part2LRRRLR (by decide +kernel)
private theorem Run13_6Part2LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2LRRRL Run13_6Part2LRRRR (by decide +kernel)
private theorem Run13_6Part2LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_6))))) Run13_6Part2LRRL Run13_6Part2LRRR (by decide +kernel)
private theorem Run13_6Part2LR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC stage13_6)))) Run13_6Part2LRL Run13_6Part2LRR (by decide +kernel)
private theorem Run13_6Part2L : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_6))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC stage13_6))) Run13_6Part2LL Run13_6Part2LR (by decide +kernel)
private theorem Run13_6Part2RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RLLLLL Run13_6Part2RLLLLR (by decide +kernel)
private theorem Run13_6Part2RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RLLLRL Run13_6Part2RLLLRR (by decide +kernel)
private theorem Run13_6Part2RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RLLLL Run13_6Part2RLLLR (by decide +kernel)
private theorem Run13_6Part2RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RLLRLL Run13_6Part2RLLRLR (by decide +kernel)
private theorem Run13_6Part2RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RLLRL Run13_6Part2RLLRR (by decide +kernel)
private theorem Run13_6Part2RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))) Run13_6Part2RLLL Run13_6Part2RLLR (by decide +kernel)
private theorem Run13_6Part2RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RLRLLL Run13_6Part2RLRLLR (by decide +kernel)
private theorem Run13_6Part2RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RLRLL Run13_6Part2RLRLR (by decide +kernel)
private theorem Run13_6Part2RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RLRRLL Run13_6Part2RLRRLR (by decide +kernel)
private theorem Run13_6Part2RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RLRRL Run13_6Part2RLRRR (by decide +kernel)
private theorem Run13_6Part2RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_6))))) Run13_6Part2RLRL Run13_6Part2RLRR (by decide +kernel)
private theorem Run13_6Part2RL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC stage13_6)))) Run13_6Part2RLL Run13_6Part2RLR (by decide +kernel)
private theorem Run13_6Part2RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RRLLLL Run13_6Part2RRLLLR (by decide +kernel)
private theorem Run13_6Part2RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RRLLL Run13_6Part2RRLLR (by decide +kernel)
private theorem Run13_6Part2RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RRLRLL Run13_6Part2RRLRLR (by decide +kernel)
private theorem Run13_6Part2RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RRLRL Run13_6Part2RRLRR (by decide +kernel)
private theorem Run13_6Part2RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))) Run13_6Part2RRLL Run13_6Part2RRLR (by decide +kernel)
private theorem Run13_6Part2RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RRRLLL Run13_6Part2RRRLLR (by decide +kernel)
private theorem Run13_6Part2RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RRRLL Run13_6Part2RRRLR (by decide +kernel)
private theorem Run13_6Part2RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) Run13_6Part2RRRRLL Run13_6Part2RRRRLR (by decide +kernel)
private theorem Run13_6Part2RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part2RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6)))))) Run13_6Part2RRRRL Run13_6Part2RRRRR (by decide +kernel)
private theorem Run13_6Part2RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_6))))) Run13_6Part2RRRL Run13_6Part2RRRR (by decide +kernel)
private theorem Run13_6Part2RR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (rhsC stage13_6)))) Run13_6Part2RRL Run13_6Part2RRR (by decide +kernel)
private theorem Run13_6Part2R : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_6))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC stage13_6))) Run13_6Part2RL Run13_6Part2RR (by decide +kernel)
theorem Run13_6Part2 : passLayer 13 11340 (lhsC (rhsC stage13_6)) stage13_7 = true := glue13 (lhsC (rhsC stage13_6)) Run13_6Part2L Run13_6Part2R (by decide +kernel)
#print axioms Run13_6Part2
end
end RectangleAudit.Thirteen
