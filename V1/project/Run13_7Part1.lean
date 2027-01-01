import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_7Part1LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLLLLL Run13_7Part1LLLLLR (by decide +kernel)
private theorem Run13_7Part1LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLLLRL Run13_7Part1LLLLRR (by decide +kernel)
private theorem Run13_7Part1LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LLLLL Run13_7Part1LLLLR (by decide +kernel)
private theorem Run13_7Part1LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLLRLL Run13_7Part1LLLRLR (by decide +kernel)
private theorem Run13_7Part1LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLLRRL Run13_7Part1LLLRRR (by decide +kernel)
private theorem Run13_7Part1LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LLLRL Run13_7Part1LLLRR (by decide +kernel)
private theorem Run13_7Part1LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (rhsC stage13_7)))) Run13_7Part1LLLL Run13_7Part1LLLR (by decide +kernel)
private theorem Run13_7Part1LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLRLLL Run13_7Part1LLRLLR (by decide +kernel)
private theorem Run13_7Part1LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLRLRL Run13_7Part1LLRLRR (by decide +kernel)
private theorem Run13_7Part1LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LLRLL Run13_7Part1LLRLR (by decide +kernel)
private theorem Run13_7Part1LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLRRLL Run13_7Part1LLRRLR (by decide +kernel)
private theorem Run13_7Part1LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LLRRRL Run13_7Part1LLRRRR (by decide +kernel)
private theorem Run13_7Part1LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LLRRL Run13_7Part1LLRRR (by decide +kernel)
private theorem Run13_7Part1LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (rhsC stage13_7)))) Run13_7Part1LLRL Run13_7Part1LLRR (by decide +kernel)
private theorem Run13_7Part1LL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_7))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC stage13_7))) Run13_7Part1LLL Run13_7Part1LLR (by decide +kernel)
private theorem Run13_7Part1LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRLLLL Run13_7Part1LRLLLR (by decide +kernel)
private theorem Run13_7Part1LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRLLRL Run13_7Part1LRLLRR (by decide +kernel)
private theorem Run13_7Part1LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LRLLL Run13_7Part1LRLLR (by decide +kernel)
private theorem Run13_7Part1LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRLRLL Run13_7Part1LRLRLR (by decide +kernel)
private theorem Run13_7Part1LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRLRRL Run13_7Part1LRLRRR (by decide +kernel)
private theorem Run13_7Part1LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LRLRL Run13_7Part1LRLRR (by decide +kernel)
private theorem Run13_7Part1LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (rhsC stage13_7)))) Run13_7Part1LRLL Run13_7Part1LRLR (by decide +kernel)
private theorem Run13_7Part1LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRRLLL Run13_7Part1LRRLLR (by decide +kernel)
private theorem Run13_7Part1LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRRLRL Run13_7Part1LRRLRR (by decide +kernel)
private theorem Run13_7Part1LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LRRLL Run13_7Part1LRRLR (by decide +kernel)
private theorem Run13_7Part1LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRRRLL Run13_7Part1LRRRLR (by decide +kernel)
private theorem Run13_7Part1LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7)))))) Run13_7Part1LRRRRL Run13_7Part1LRRRRR (by decide +kernel)
private theorem Run13_7Part1LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC stage13_7))))) Run13_7Part1LRRRL Run13_7Part1LRRRR (by decide +kernel)
private theorem Run13_7Part1LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (rhsC stage13_7)))) Run13_7Part1LRRL Run13_7Part1LRRR (by decide +kernel)
private theorem Run13_7Part1LR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_7))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC stage13_7))) Run13_7Part1LRL Run13_7Part1LRR (by decide +kernel)
private theorem Run13_7Part1L : passLayer 13 11340 (lhsC (rhsC stage13_7)) stage13_8 = true := glue13 (lhsC (rhsC stage13_7)) Run13_7Part1LL Run13_7Part1LR (by decide +kernel)
private theorem Run13_7Part1RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLLLLL Run13_7Part1RLLLLR (by decide +kernel)
private theorem Run13_7Part1RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLLLRL Run13_7Part1RLLLRR (by decide +kernel)
private theorem Run13_7Part1RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RLLLL Run13_7Part1RLLLR (by decide +kernel)
private theorem Run13_7Part1RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLLRLL Run13_7Part1RLLRLR (by decide +kernel)
private theorem Run13_7Part1RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLLRRL Run13_7Part1RLLRRR (by decide +kernel)
private theorem Run13_7Part1RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RLLRL Run13_7Part1RLLRR (by decide +kernel)
private theorem Run13_7Part1RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (rhsC stage13_7)))) Run13_7Part1RLLL Run13_7Part1RLLR (by decide +kernel)
private theorem Run13_7Part1RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLRLLL Run13_7Part1RLRLLR (by decide +kernel)
private theorem Run13_7Part1RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLRLRL Run13_7Part1RLRLRR (by decide +kernel)
private theorem Run13_7Part1RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RLRLL Run13_7Part1RLRLR (by decide +kernel)
private theorem Run13_7Part1RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLRRLL Run13_7Part1RLRRLR (by decide +kernel)
private theorem Run13_7Part1RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RLRRRL Run13_7Part1RLRRRR (by decide +kernel)
private theorem Run13_7Part1RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RLRRL Run13_7Part1RLRRR (by decide +kernel)
private theorem Run13_7Part1RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (rhsC stage13_7)))) Run13_7Part1RLRL Run13_7Part1RLRR (by decide +kernel)
private theorem Run13_7Part1RL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_7))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC stage13_7))) Run13_7Part1RLL Run13_7Part1RLR (by decide +kernel)
private theorem Run13_7Part1RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRLLLL Run13_7Part1RRLLLR (by decide +kernel)
private theorem Run13_7Part1RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRLLRL Run13_7Part1RRLLRR (by decide +kernel)
private theorem Run13_7Part1RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RRLLL Run13_7Part1RRLLR (by decide +kernel)
private theorem Run13_7Part1RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRLRLL Run13_7Part1RRLRLR (by decide +kernel)
private theorem Run13_7Part1RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRLRRL Run13_7Part1RRLRRR (by decide +kernel)
private theorem Run13_7Part1RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RRLRL Run13_7Part1RRLRR (by decide +kernel)
private theorem Run13_7Part1RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (rhsC stage13_7)))) Run13_7Part1RRLL Run13_7Part1RRLR (by decide +kernel)
private theorem Run13_7Part1RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRRLLL Run13_7Part1RRRLLR (by decide +kernel)
private theorem Run13_7Part1RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRRLRL Run13_7Part1RRRLRR (by decide +kernel)
private theorem Run13_7Part1RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RRRLL Run13_7Part1RRRLR (by decide +kernel)
private theorem Run13_7Part1RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRRRLL Run13_7Part1RRRRLR (by decide +kernel)
private theorem Run13_7Part1RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part1RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7)))))) Run13_7Part1RRRRRL Run13_7Part1RRRRRR (by decide +kernel)
private theorem Run13_7Part1RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_7))))) Run13_7Part1RRRRL Run13_7Part1RRRRR (by decide +kernel)
private theorem Run13_7Part1RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (rhsC stage13_7)))) Run13_7Part1RRRL Run13_7Part1RRRR (by decide +kernel)
private theorem Run13_7Part1RR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_7))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC stage13_7))) Run13_7Part1RRL Run13_7Part1RRR (by decide +kernel)
private theorem Run13_7Part1R : passLayer 13 11340 (rhsC (rhsC stage13_7)) stage13_8 = true := glue13 (rhsC (rhsC stage13_7)) Run13_7Part1RL Run13_7Part1RR (by decide +kernel)
theorem Run13_7Part1 : passLayer 13 11340 (rhsC stage13_7) stage13_8 = true := glue13 (rhsC stage13_7) Run13_7Part1L Run13_7Part1R (by decide +kernel)
#print axioms Run13_7Part1
end
end RectangleAudit.Thirteen
