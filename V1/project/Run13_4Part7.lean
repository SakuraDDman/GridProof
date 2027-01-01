import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part7LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLLLLL Run13_4Part7LLLLLR (by decide +kernel)
private theorem Run13_4Part7LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLLLRL Run13_4Part7LLLLRR (by decide +kernel)
private theorem Run13_4Part7LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LLLLL Run13_4Part7LLLLR (by decide +kernel)
private theorem Run13_4Part7LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLLRLL Run13_4Part7LLLRLR (by decide +kernel)
private theorem Run13_4Part7LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLLRRL Run13_4Part7LLLRRR (by decide +kernel)
private theorem Run13_4Part7LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LLLRL Run13_4Part7LLLRR (by decide +kernel)
private theorem Run13_4Part7LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7LLLL Run13_4Part7LLLR (by decide +kernel)
private theorem Run13_4Part7LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLRLLL Run13_4Part7LLRLLR (by decide +kernel)
private theorem Run13_4Part7LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLRLRL Run13_4Part7LLRLRR (by decide +kernel)
private theorem Run13_4Part7LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LLRLL Run13_4Part7LLRLR (by decide +kernel)
private theorem Run13_4Part7LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLRRLL Run13_4Part7LLRRLR (by decide +kernel)
private theorem Run13_4Part7LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LLRRRL Run13_4Part7LLRRRR (by decide +kernel)
private theorem Run13_4Part7LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LLRRL Run13_4Part7LLRRR (by decide +kernel)
private theorem Run13_4Part7LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7LLRL Run13_4Part7LLRR (by decide +kernel)
private theorem Run13_4Part7LL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))) Run13_4Part7LLL Run13_4Part7LLR (by decide +kernel)
private theorem Run13_4Part7LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRLLLL Run13_4Part7LRLLLR (by decide +kernel)
private theorem Run13_4Part7LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRLLRL Run13_4Part7LRLLRR (by decide +kernel)
private theorem Run13_4Part7LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LRLLL Run13_4Part7LRLLR (by decide +kernel)
private theorem Run13_4Part7LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRLRLL Run13_4Part7LRLRLR (by decide +kernel)
private theorem Run13_4Part7LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRLRRL Run13_4Part7LRLRRR (by decide +kernel)
private theorem Run13_4Part7LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LRLRL Run13_4Part7LRLRR (by decide +kernel)
private theorem Run13_4Part7LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7LRLL Run13_4Part7LRLR (by decide +kernel)
private theorem Run13_4Part7LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRRLLL Run13_4Part7LRRLLR (by decide +kernel)
private theorem Run13_4Part7LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRRLRL Run13_4Part7LRRLRR (by decide +kernel)
private theorem Run13_4Part7LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LRRLL Run13_4Part7LRRLR (by decide +kernel)
private theorem Run13_4Part7LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRRRLL Run13_4Part7LRRRLR (by decide +kernel)
private theorem Run13_4Part7LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7LRRRRL Run13_4Part7LRRRRR (by decide +kernel)
private theorem Run13_4Part7LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7LRRRL Run13_4Part7LRRRR (by decide +kernel)
private theorem Run13_4Part7LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7LRRL Run13_4Part7LRRR (by decide +kernel)
private theorem Run13_4Part7LR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC stage13_4))))) Run13_4Part7LRL Run13_4Part7LRR (by decide +kernel)
private theorem Run13_4Part7L : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC stage13_4)))) Run13_4Part7LL Run13_4Part7LR (by decide +kernel)
private theorem Run13_4Part7RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLLLLL Run13_4Part7RLLLLR (by decide +kernel)
private theorem Run13_4Part7RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLLLRL Run13_4Part7RLLLRR (by decide +kernel)
private theorem Run13_4Part7RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RLLLL Run13_4Part7RLLLR (by decide +kernel)
private theorem Run13_4Part7RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLLRLL Run13_4Part7RLLRLR (by decide +kernel)
private theorem Run13_4Part7RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLLRRL Run13_4Part7RLLRRR (by decide +kernel)
private theorem Run13_4Part7RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RLLRL Run13_4Part7RLLRR (by decide +kernel)
private theorem Run13_4Part7RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7RLLL Run13_4Part7RLLR (by decide +kernel)
private theorem Run13_4Part7RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLRLLL Run13_4Part7RLRLLR (by decide +kernel)
private theorem Run13_4Part7RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLRLRL Run13_4Part7RLRLRR (by decide +kernel)
private theorem Run13_4Part7RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RLRLL Run13_4Part7RLRLR (by decide +kernel)
private theorem Run13_4Part7RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLRRLL Run13_4Part7RLRRLR (by decide +kernel)
private theorem Run13_4Part7RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RLRRRL Run13_4Part7RLRRRR (by decide +kernel)
private theorem Run13_4Part7RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RLRRL Run13_4Part7RLRRR (by decide +kernel)
private theorem Run13_4Part7RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7RLRL Run13_4Part7RLRR (by decide +kernel)
private theorem Run13_4Part7RL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))) Run13_4Part7RLL Run13_4Part7RLR (by decide +kernel)
private theorem Run13_4Part7RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRLLLL Run13_4Part7RRLLLR (by decide +kernel)
private theorem Run13_4Part7RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRLLRL Run13_4Part7RRLLRR (by decide +kernel)
private theorem Run13_4Part7RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RRLLL Run13_4Part7RRLLR (by decide +kernel)
private theorem Run13_4Part7RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRLRLL Run13_4Part7RRLRLR (by decide +kernel)
private theorem Run13_4Part7RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRLRRL Run13_4Part7RRLRRR (by decide +kernel)
private theorem Run13_4Part7RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RRLRL Run13_4Part7RRLRR (by decide +kernel)
private theorem Run13_4Part7RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7RRLL Run13_4Part7RRLR (by decide +kernel)
private theorem Run13_4Part7RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRRLLL Run13_4Part7RRRLLR (by decide +kernel)
private theorem Run13_4Part7RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRRLRL Run13_4Part7RRRLRR (by decide +kernel)
private theorem Run13_4Part7RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RRRLL Run13_4Part7RRRLR (by decide +kernel)
private theorem Run13_4Part7RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRRRLL Run13_4Part7RRRRLR (by decide +kernel)
private theorem Run13_4Part7RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part7RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))))) Run13_4Part7RRRRRL Run13_4Part7RRRRRR (by decide +kernel)
private theorem Run13_4Part7RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))))) Run13_4Part7RRRRL Run13_4Part7RRRRR (by decide +kernel)
private theorem Run13_4Part7RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4)))))) Run13_4Part7RRRL Run13_4Part7RRRR (by decide +kernel)
private theorem Run13_4Part7RR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC stage13_4))))) Run13_4Part7RRL Run13_4Part7RRR (by decide +kernel)
private theorem Run13_4Part7R : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC stage13_4)))) Run13_4Part7RL Run13_4Part7RR (by decide +kernel)
theorem Run13_4Part7 : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_4))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC stage13_4))) Run13_4Part7L Run13_4Part7R (by decide +kernel)
#print axioms Run13_4Part7
end
end RectangleAudit.Thirteen
