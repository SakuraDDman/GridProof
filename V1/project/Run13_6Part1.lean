import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_6Part1LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LLLLLL Run13_6Part1LLLLLR (by decide +kernel)
private theorem Run13_6Part1LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LLLLRL Run13_6Part1LLLLRR (by decide +kernel)
private theorem Run13_6Part1LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LLLLL Run13_6Part1LLLLR (by decide +kernel)
private theorem Run13_6Part1LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LLLRLL Run13_6Part1LLLRLR (by decide +kernel)
private theorem Run13_6Part1LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LLLRL Run13_6Part1LLLRR (by decide +kernel)
private theorem Run13_6Part1LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))) Run13_6Part1LLLL Run13_6Part1LLLR (by decide +kernel)
private theorem Run13_6Part1LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LLRLLL Run13_6Part1LLRLLR (by decide +kernel)
private theorem Run13_6Part1LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LLRLL Run13_6Part1LLRLR (by decide +kernel)
private theorem Run13_6Part1LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LLRRLL Run13_6Part1LLRRLR (by decide +kernel)
private theorem Run13_6Part1LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LLRRL Run13_6Part1LLRRR (by decide +kernel)
private theorem Run13_6Part1LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_6))))) Run13_6Part1LLRL Run13_6Part1LLRR (by decide +kernel)
private theorem Run13_6Part1LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC stage13_6)))) Run13_6Part1LLL Run13_6Part1LLR (by decide +kernel)
private theorem Run13_6Part1LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LRLLLL Run13_6Part1LRLLLR (by decide +kernel)
private theorem Run13_6Part1LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LRLLRL Run13_6Part1LRLLRR (by decide +kernel)
private theorem Run13_6Part1LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LRLLL Run13_6Part1LRLLR (by decide +kernel)
private theorem Run13_6Part1LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LRLRLL Run13_6Part1LRLRLR (by decide +kernel)
private theorem Run13_6Part1LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LRLRL Run13_6Part1LRLRR (by decide +kernel)
private theorem Run13_6Part1LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))) Run13_6Part1LRLL Run13_6Part1LRLR (by decide +kernel)
private theorem Run13_6Part1LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LRRLLL Run13_6Part1LRRLLR (by decide +kernel)
private theorem Run13_6Part1LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LRRLL Run13_6Part1LRRLR (by decide +kernel)
private theorem Run13_6Part1LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1LRRRLL Run13_6Part1LRRRLR (by decide +kernel)
private theorem Run13_6Part1LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1LRRRL Run13_6Part1LRRRR (by decide +kernel)
private theorem Run13_6Part1LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_6))))) Run13_6Part1LRRL Run13_6Part1LRRR (by decide +kernel)
private theorem Run13_6Part1LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (lhsC stage13_6)))) Run13_6Part1LRL Run13_6Part1LRR (by decide +kernel)
private theorem Run13_6Part1L : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_6))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC stage13_6))) Run13_6Part1LL Run13_6Part1LR (by decide +kernel)
private theorem Run13_6Part1RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RLLLLL Run13_6Part1RLLLLR (by decide +kernel)
private theorem Run13_6Part1RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RLLLRL Run13_6Part1RLLLRR (by decide +kernel)
private theorem Run13_6Part1RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RLLLL Run13_6Part1RLLLR (by decide +kernel)
private theorem Run13_6Part1RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RLLRLL Run13_6Part1RLLRLR (by decide +kernel)
private theorem Run13_6Part1RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RLLRL Run13_6Part1RLLRR (by decide +kernel)
private theorem Run13_6Part1RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))) Run13_6Part1RLLL Run13_6Part1RLLR (by decide +kernel)
private theorem Run13_6Part1RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RLRLLL Run13_6Part1RLRLLR (by decide +kernel)
private theorem Run13_6Part1RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RLRLL Run13_6Part1RLRLR (by decide +kernel)
private theorem Run13_6Part1RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RLRRLL Run13_6Part1RLRRLR (by decide +kernel)
private theorem Run13_6Part1RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RLRRL Run13_6Part1RLRRR (by decide +kernel)
private theorem Run13_6Part1RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_6))))) Run13_6Part1RLRL Run13_6Part1RLRR (by decide +kernel)
private theorem Run13_6Part1RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC stage13_6)))) Run13_6Part1RLL Run13_6Part1RLR (by decide +kernel)
private theorem Run13_6Part1RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RRLLLL Run13_6Part1RRLLLR (by decide +kernel)
private theorem Run13_6Part1RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RRLLL Run13_6Part1RRLLR (by decide +kernel)
private theorem Run13_6Part1RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RRLRLL Run13_6Part1RRLRLR (by decide +kernel)
private theorem Run13_6Part1RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RRLRL Run13_6Part1RRLRR (by decide +kernel)
private theorem Run13_6Part1RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))) Run13_6Part1RRLL Run13_6Part1RRLR (by decide +kernel)
private theorem Run13_6Part1RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RRRLLL Run13_6Part1RRRLLR (by decide +kernel)
private theorem Run13_6Part1RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RRRLL Run13_6Part1RRRLR (by decide +kernel)
private theorem Run13_6Part1RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) Run13_6Part1RRRRLL Run13_6Part1RRRRLR (by decide +kernel)
private theorem Run13_6Part1RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part1RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6)))))) Run13_6Part1RRRRL Run13_6Part1RRRRR (by decide +kernel)
private theorem Run13_6Part1RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_6))))) Run13_6Part1RRRL Run13_6Part1RRRR (by decide +kernel)
private theorem Run13_6Part1RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (lhsC stage13_6)))) Run13_6Part1RRL Run13_6Part1RRR (by decide +kernel)
private theorem Run13_6Part1R : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_6))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC stage13_6))) Run13_6Part1RL Run13_6Part1RR (by decide +kernel)
theorem Run13_6Part1 : passLayer 13 11340 (rhsC (lhsC stage13_6)) stage13_7 = true := glue13 (rhsC (lhsC stage13_6)) Run13_6Part1L Run13_6Part1R (by decide +kernel)
#print axioms Run13_6Part1
end
end RectangleAudit.Thirteen
