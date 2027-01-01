import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part3LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLLLLL Run13_4Part3LLLLLR (by decide +kernel)
private theorem Run13_4Part3LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLLLRL Run13_4Part3LLLLRR (by decide +kernel)
private theorem Run13_4Part3LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LLLLL Run13_4Part3LLLLR (by decide +kernel)
private theorem Run13_4Part3LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLLRLL Run13_4Part3LLLRLR (by decide +kernel)
private theorem Run13_4Part3LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLLRRL Run13_4Part3LLLRRR (by decide +kernel)
private theorem Run13_4Part3LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LLLRL Run13_4Part3LLLRR (by decide +kernel)
private theorem Run13_4Part3LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3LLLL Run13_4Part3LLLR (by decide +kernel)
private theorem Run13_4Part3LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLRLLL Run13_4Part3LLRLLR (by decide +kernel)
private theorem Run13_4Part3LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLRLRL Run13_4Part3LLRLRR (by decide +kernel)
private theorem Run13_4Part3LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LLRLL Run13_4Part3LLRLR (by decide +kernel)
private theorem Run13_4Part3LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLRRLL Run13_4Part3LLRRLR (by decide +kernel)
private theorem Run13_4Part3LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LLRRRL Run13_4Part3LLRRRR (by decide +kernel)
private theorem Run13_4Part3LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LLRRL Run13_4Part3LLRRR (by decide +kernel)
private theorem Run13_4Part3LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3LLRL Run13_4Part3LLRR (by decide +kernel)
private theorem Run13_4Part3LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))) Run13_4Part3LLL Run13_4Part3LLR (by decide +kernel)
private theorem Run13_4Part3LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRLLLL Run13_4Part3LRLLLR (by decide +kernel)
private theorem Run13_4Part3LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRLLRL Run13_4Part3LRLLRR (by decide +kernel)
private theorem Run13_4Part3LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LRLLL Run13_4Part3LRLLR (by decide +kernel)
private theorem Run13_4Part3LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRLRLL Run13_4Part3LRLRLR (by decide +kernel)
private theorem Run13_4Part3LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRLRRL Run13_4Part3LRLRRR (by decide +kernel)
private theorem Run13_4Part3LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LRLRL Run13_4Part3LRLRR (by decide +kernel)
private theorem Run13_4Part3LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3LRLL Run13_4Part3LRLR (by decide +kernel)
private theorem Run13_4Part3LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRRLLL Run13_4Part3LRRLLR (by decide +kernel)
private theorem Run13_4Part3LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRRLRL Run13_4Part3LRRLRR (by decide +kernel)
private theorem Run13_4Part3LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LRRLL Run13_4Part3LRRLR (by decide +kernel)
private theorem Run13_4Part3LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRRRLL Run13_4Part3LRRRLR (by decide +kernel)
private theorem Run13_4Part3LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3LRRRRL Run13_4Part3LRRRRR (by decide +kernel)
private theorem Run13_4Part3LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3LRRRL Run13_4Part3LRRRR (by decide +kernel)
private theorem Run13_4Part3LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3LRRL Run13_4Part3LRRR (by decide +kernel)
private theorem Run13_4Part3LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC stage13_4))))) Run13_4Part3LRL Run13_4Part3LRR (by decide +kernel)
private theorem Run13_4Part3L : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC stage13_4)))) Run13_4Part3LL Run13_4Part3LR (by decide +kernel)
private theorem Run13_4Part3RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLLLLL Run13_4Part3RLLLLR (by decide +kernel)
private theorem Run13_4Part3RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLLLRL Run13_4Part3RLLLRR (by decide +kernel)
private theorem Run13_4Part3RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RLLLL Run13_4Part3RLLLR (by decide +kernel)
private theorem Run13_4Part3RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLLRLL Run13_4Part3RLLRLR (by decide +kernel)
private theorem Run13_4Part3RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLLRRL Run13_4Part3RLLRRR (by decide +kernel)
private theorem Run13_4Part3RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RLLRL Run13_4Part3RLLRR (by decide +kernel)
private theorem Run13_4Part3RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3RLLL Run13_4Part3RLLR (by decide +kernel)
private theorem Run13_4Part3RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLRLLL Run13_4Part3RLRLLR (by decide +kernel)
private theorem Run13_4Part3RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLRLRL Run13_4Part3RLRLRR (by decide +kernel)
private theorem Run13_4Part3RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RLRLL Run13_4Part3RLRLR (by decide +kernel)
private theorem Run13_4Part3RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLRRLL Run13_4Part3RLRRLR (by decide +kernel)
private theorem Run13_4Part3RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RLRRRL Run13_4Part3RLRRRR (by decide +kernel)
private theorem Run13_4Part3RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RLRRL Run13_4Part3RLRRR (by decide +kernel)
private theorem Run13_4Part3RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3RLRL Run13_4Part3RLRR (by decide +kernel)
private theorem Run13_4Part3RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))) Run13_4Part3RLL Run13_4Part3RLR (by decide +kernel)
private theorem Run13_4Part3RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRLLLL Run13_4Part3RRLLLR (by decide +kernel)
private theorem Run13_4Part3RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRLLRL Run13_4Part3RRLLRR (by decide +kernel)
private theorem Run13_4Part3RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RRLLL Run13_4Part3RRLLR (by decide +kernel)
private theorem Run13_4Part3RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRLRLL Run13_4Part3RRLRLR (by decide +kernel)
private theorem Run13_4Part3RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRLRRL Run13_4Part3RRLRRR (by decide +kernel)
private theorem Run13_4Part3RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RRLRL Run13_4Part3RRLRR (by decide +kernel)
private theorem Run13_4Part3RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3RRLL Run13_4Part3RRLR (by decide +kernel)
private theorem Run13_4Part3RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRRLLL Run13_4Part3RRRLLR (by decide +kernel)
private theorem Run13_4Part3RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRRLRL Run13_4Part3RRRLRR (by decide +kernel)
private theorem Run13_4Part3RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RRRLL Run13_4Part3RRRLR (by decide +kernel)
private theorem Run13_4Part3RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRRRLL Run13_4Part3RRRRLR (by decide +kernel)
private theorem Run13_4Part3RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part3RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))))) Run13_4Part3RRRRRL Run13_4Part3RRRRRR (by decide +kernel)
private theorem Run13_4Part3RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))))) Run13_4Part3RRRRL Run13_4Part3RRRRR (by decide +kernel)
private theorem Run13_4Part3RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4)))))) Run13_4Part3RRRL Run13_4Part3RRRR (by decide +kernel)
private theorem Run13_4Part3RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC stage13_4))))) Run13_4Part3RRL Run13_4Part3RRR (by decide +kernel)
private theorem Run13_4Part3R : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC stage13_4)))) Run13_4Part3RL Run13_4Part3RR (by decide +kernel)
theorem Run13_4Part3 : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_4))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC stage13_4))) Run13_4Part3L Run13_4Part3R (by decide +kernel)
#print axioms Run13_4Part3
end
end RectangleAudit.Thirteen
