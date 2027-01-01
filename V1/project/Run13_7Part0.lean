import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_7Part0LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLLLLL Run13_7Part0LLLLLR (by decide +kernel)
private theorem Run13_7Part0LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLLLRL Run13_7Part0LLLLRR (by decide +kernel)
private theorem Run13_7Part0LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LLLLL Run13_7Part0LLLLR (by decide +kernel)
private theorem Run13_7Part0LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLLRLL Run13_7Part0LLLRLR (by decide +kernel)
private theorem Run13_7Part0LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLLRRL Run13_7Part0LLLRRR (by decide +kernel)
private theorem Run13_7Part0LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LLLRL Run13_7Part0LLLRR (by decide +kernel)
private theorem Run13_7Part0LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (lhsC stage13_7)))) Run13_7Part0LLLL Run13_7Part0LLLR (by decide +kernel)
private theorem Run13_7Part0LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLRLLL Run13_7Part0LLRLLR (by decide +kernel)
private theorem Run13_7Part0LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLRLRL Run13_7Part0LLRLRR (by decide +kernel)
private theorem Run13_7Part0LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LLRLL Run13_7Part0LLRLR (by decide +kernel)
private theorem Run13_7Part0LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLRRLL Run13_7Part0LLRRLR (by decide +kernel)
private theorem Run13_7Part0LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LLRRRL Run13_7Part0LLRRRR (by decide +kernel)
private theorem Run13_7Part0LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LLRRL Run13_7Part0LLRRR (by decide +kernel)
private theorem Run13_7Part0LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (lhsC stage13_7)))) Run13_7Part0LLRL Run13_7Part0LLRR (by decide +kernel)
private theorem Run13_7Part0LL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_7))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC stage13_7))) Run13_7Part0LLL Run13_7Part0LLR (by decide +kernel)
private theorem Run13_7Part0LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRLLLL Run13_7Part0LRLLLR (by decide +kernel)
private theorem Run13_7Part0LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRLLRL Run13_7Part0LRLLRR (by decide +kernel)
private theorem Run13_7Part0LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LRLLL Run13_7Part0LRLLR (by decide +kernel)
private theorem Run13_7Part0LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRLRLL Run13_7Part0LRLRLR (by decide +kernel)
private theorem Run13_7Part0LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRLRRL Run13_7Part0LRLRRR (by decide +kernel)
private theorem Run13_7Part0LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LRLRL Run13_7Part0LRLRR (by decide +kernel)
private theorem Run13_7Part0LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (lhsC stage13_7)))) Run13_7Part0LRLL Run13_7Part0LRLR (by decide +kernel)
private theorem Run13_7Part0LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRRLLL Run13_7Part0LRRLLR (by decide +kernel)
private theorem Run13_7Part0LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRRLRL Run13_7Part0LRRLRR (by decide +kernel)
private theorem Run13_7Part0LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LRRLL Run13_7Part0LRRLR (by decide +kernel)
private theorem Run13_7Part0LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRRRLL Run13_7Part0LRRRLR (by decide +kernel)
private theorem Run13_7Part0LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7)))))) Run13_7Part0LRRRRL Run13_7Part0LRRRRR (by decide +kernel)
private theorem Run13_7Part0LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_7))))) Run13_7Part0LRRRL Run13_7Part0LRRRR (by decide +kernel)
private theorem Run13_7Part0LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (lhsC stage13_7)))) Run13_7Part0LRRL Run13_7Part0LRRR (by decide +kernel)
private theorem Run13_7Part0LR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_7))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC stage13_7))) Run13_7Part0LRL Run13_7Part0LRR (by decide +kernel)
private theorem Run13_7Part0L : passLayer 13 11340 (lhsC (lhsC stage13_7)) stage13_8 = true := glue13 (lhsC (lhsC stage13_7)) Run13_7Part0LL Run13_7Part0LR (by decide +kernel)
private theorem Run13_7Part0RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLLLLL Run13_7Part0RLLLLR (by decide +kernel)
private theorem Run13_7Part0RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLLLRL Run13_7Part0RLLLRR (by decide +kernel)
private theorem Run13_7Part0RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RLLLL Run13_7Part0RLLLR (by decide +kernel)
private theorem Run13_7Part0RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLLRLL Run13_7Part0RLLRLR (by decide +kernel)
private theorem Run13_7Part0RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLLRRL Run13_7Part0RLLRRR (by decide +kernel)
private theorem Run13_7Part0RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RLLRL Run13_7Part0RLLRR (by decide +kernel)
private theorem Run13_7Part0RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (lhsC stage13_7)))) Run13_7Part0RLLL Run13_7Part0RLLR (by decide +kernel)
private theorem Run13_7Part0RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLRLLL Run13_7Part0RLRLLR (by decide +kernel)
private theorem Run13_7Part0RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLRLRL Run13_7Part0RLRLRR (by decide +kernel)
private theorem Run13_7Part0RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RLRLL Run13_7Part0RLRLR (by decide +kernel)
private theorem Run13_7Part0RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLRRLL Run13_7Part0RLRRLR (by decide +kernel)
private theorem Run13_7Part0RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RLRRRL Run13_7Part0RLRRRR (by decide +kernel)
private theorem Run13_7Part0RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RLRRL Run13_7Part0RLRRR (by decide +kernel)
private theorem Run13_7Part0RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (lhsC stage13_7)))) Run13_7Part0RLRL Run13_7Part0RLRR (by decide +kernel)
private theorem Run13_7Part0RL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_7))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC stage13_7))) Run13_7Part0RLL Run13_7Part0RLR (by decide +kernel)
private theorem Run13_7Part0RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRLLLL Run13_7Part0RRLLLR (by decide +kernel)
private theorem Run13_7Part0RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRLLRL Run13_7Part0RRLLRR (by decide +kernel)
private theorem Run13_7Part0RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RRLLL Run13_7Part0RRLLR (by decide +kernel)
private theorem Run13_7Part0RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRLRLL Run13_7Part0RRLRLR (by decide +kernel)
private theorem Run13_7Part0RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRLRRL Run13_7Part0RRLRRR (by decide +kernel)
private theorem Run13_7Part0RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RRLRL Run13_7Part0RRLRR (by decide +kernel)
private theorem Run13_7Part0RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (lhsC stage13_7)))) Run13_7Part0RRLL Run13_7Part0RRLR (by decide +kernel)
private theorem Run13_7Part0RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRRLLL Run13_7Part0RRRLLR (by decide +kernel)
private theorem Run13_7Part0RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRRLRL Run13_7Part0RRRLRR (by decide +kernel)
private theorem Run13_7Part0RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RRRLL Run13_7Part0RRRLR (by decide +kernel)
private theorem Run13_7Part0RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRRRLL Run13_7Part0RRRRLR (by decide +kernel)
private theorem Run13_7Part0RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))))) stage13_8 = true := by decide +kernel
private theorem Run13_7Part0RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7)))))) Run13_7Part0RRRRRL Run13_7Part0RRRRRR (by decide +kernel)
private theorem Run13_7Part0RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_7))))) Run13_7Part0RRRRL Run13_7Part0RRRRR (by decide +kernel)
private theorem Run13_7Part0RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_7)))) stage13_8 = true := glue13 (rhsC (rhsC (rhsC (lhsC stage13_7)))) Run13_7Part0RRRL Run13_7Part0RRRR (by decide +kernel)
private theorem Run13_7Part0RR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_7))) stage13_8 = true := glue13 (rhsC (rhsC (lhsC stage13_7))) Run13_7Part0RRL Run13_7Part0RRR (by decide +kernel)
private theorem Run13_7Part0R : passLayer 13 11340 (rhsC (lhsC stage13_7)) stage13_8 = true := glue13 (rhsC (lhsC stage13_7)) Run13_7Part0RL Run13_7Part0RR (by decide +kernel)
theorem Run13_7Part0 : passLayer 13 11340 (lhsC stage13_7) stage13_8 = true := glue13 (lhsC stage13_7) Run13_7Part0L Run13_7Part0R (by decide +kernel)
#print axioms Run13_7Part0
end
end RectangleAudit.Thirteen
