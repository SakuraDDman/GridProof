import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_6Part3LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LLLLLL Run13_6Part3LLLLLR (by decide +kernel)
private theorem Run13_6Part3LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LLLLRL Run13_6Part3LLLLRR (by decide +kernel)
private theorem Run13_6Part3LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LLLLL Run13_6Part3LLLLR (by decide +kernel)
private theorem Run13_6Part3LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LLLRLL Run13_6Part3LLLRLR (by decide +kernel)
private theorem Run13_6Part3LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LLLRL Run13_6Part3LLLRR (by decide +kernel)
private theorem Run13_6Part3LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))) Run13_6Part3LLLL Run13_6Part3LLLR (by decide +kernel)
private theorem Run13_6Part3LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LLRLLL Run13_6Part3LLRLLR (by decide +kernel)
private theorem Run13_6Part3LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LLRLL Run13_6Part3LLRLR (by decide +kernel)
private theorem Run13_6Part3LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LLRRLL Run13_6Part3LLRRLR (by decide +kernel)
private theorem Run13_6Part3LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LLRRL Run13_6Part3LLRRR (by decide +kernel)
private theorem Run13_6Part3LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC stage13_6))))) Run13_6Part3LLRL Run13_6Part3LLRR (by decide +kernel)
private theorem Run13_6Part3LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC stage13_6)))) Run13_6Part3LLL Run13_6Part3LLR (by decide +kernel)
private theorem Run13_6Part3LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LRLLLL Run13_6Part3LRLLLR (by decide +kernel)
private theorem Run13_6Part3LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LRLLL Run13_6Part3LRLLR (by decide +kernel)
private theorem Run13_6Part3LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LRLRLL Run13_6Part3LRLRLR (by decide +kernel)
private theorem Run13_6Part3LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LRLRL Run13_6Part3LRLRR (by decide +kernel)
private theorem Run13_6Part3LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))) Run13_6Part3LRLL Run13_6Part3LRLR (by decide +kernel)
private theorem Run13_6Part3LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LRRLLL Run13_6Part3LRRLLR (by decide +kernel)
private theorem Run13_6Part3LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LRRLL Run13_6Part3LRRLR (by decide +kernel)
private theorem Run13_6Part3LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3LRRRLL Run13_6Part3LRRRLR (by decide +kernel)
private theorem Run13_6Part3LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3LRRRL Run13_6Part3LRRRR (by decide +kernel)
private theorem Run13_6Part3LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC stage13_6))))) Run13_6Part3LRRL Run13_6Part3LRRR (by decide +kernel)
private theorem Run13_6Part3LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (rhsC stage13_6)))) Run13_6Part3LRL Run13_6Part3LRR (by decide +kernel)
private theorem Run13_6Part3L : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_6))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC stage13_6))) Run13_6Part3LL Run13_6Part3LR (by decide +kernel)
private theorem Run13_6Part3RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RLLLLL Run13_6Part3RLLLLR (by decide +kernel)
private theorem Run13_6Part3RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RLLLRL Run13_6Part3RLLLRR (by decide +kernel)
private theorem Run13_6Part3RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RLLLL Run13_6Part3RLLLR (by decide +kernel)
private theorem Run13_6Part3RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RLLRLL Run13_6Part3RLLRLR (by decide +kernel)
private theorem Run13_6Part3RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RLLRL Run13_6Part3RLLRR (by decide +kernel)
private theorem Run13_6Part3RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))) Run13_6Part3RLLL Run13_6Part3RLLR (by decide +kernel)
private theorem Run13_6Part3RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RLRLLL Run13_6Part3RLRLLR (by decide +kernel)
private theorem Run13_6Part3RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RLRLL Run13_6Part3RLRLR (by decide +kernel)
private theorem Run13_6Part3RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RLRRLL Run13_6Part3RLRRLR (by decide +kernel)
private theorem Run13_6Part3RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RLRRL Run13_6Part3RLRRR (by decide +kernel)
private theorem Run13_6Part3RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_6))))) Run13_6Part3RLRL Run13_6Part3RLRR (by decide +kernel)
private theorem Run13_6Part3RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC stage13_6)))) Run13_6Part3RLL Run13_6Part3RLR (by decide +kernel)
private theorem Run13_6Part3RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RRLLLL Run13_6Part3RRLLLR (by decide +kernel)
private theorem Run13_6Part3RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RRLLL Run13_6Part3RRLLR (by decide +kernel)
private theorem Run13_6Part3RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RRLRLL Run13_6Part3RRLRLR (by decide +kernel)
private theorem Run13_6Part3RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RRLRL Run13_6Part3RRLRR (by decide +kernel)
private theorem Run13_6Part3RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))) Run13_6Part3RRLL Run13_6Part3RRLR (by decide +kernel)
private theorem Run13_6Part3RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RRRLLL Run13_6Part3RRRLLR (by decide +kernel)
private theorem Run13_6Part3RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RRRLL Run13_6Part3RRRLR (by decide +kernel)
private theorem Run13_6Part3RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) Run13_6Part3RRRRLL Run13_6Part3RRRRLR (by decide +kernel)
private theorem Run13_6Part3RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))))) stage13_7 = true := by decide +kernel
private theorem Run13_6Part3RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6)))))) Run13_6Part3RRRRL Run13_6Part3RRRRR (by decide +kernel)
private theorem Run13_6Part3RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_6))))) Run13_6Part3RRRL Run13_6Part3RRRR (by decide +kernel)
private theorem Run13_6Part3RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_6)))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC (rhsC stage13_6)))) Run13_6Part3RRL Run13_6Part3RRR (by decide +kernel)
private theorem Run13_6Part3R : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_6))) stage13_7 = true := glue13 (rhsC (rhsC (rhsC stage13_6))) Run13_6Part3RL Run13_6Part3RR (by decide +kernel)
theorem Run13_6Part3 : passLayer 13 11340 (rhsC (rhsC stage13_6)) stage13_7 = true := glue13 (rhsC (rhsC stage13_6)) Run13_6Part3L Run13_6Part3R (by decide +kernel)
#print axioms Run13_6Part3
end
end RectangleAudit.Thirteen
