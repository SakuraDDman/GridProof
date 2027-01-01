import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_4Part1LLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLLLLL Run13_4Part1LLLLLR (by decide +kernel)
private theorem Run13_4Part1LLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLLLRL Run13_4Part1LLLLRR (by decide +kernel)
private theorem Run13_4Part1LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LLLLL Run13_4Part1LLLLR (by decide +kernel)
private theorem Run13_4Part1LLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLLRLL Run13_4Part1LLLRLR (by decide +kernel)
private theorem Run13_4Part1LLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLLRRL Run13_4Part1LLLRRR (by decide +kernel)
private theorem Run13_4Part1LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LLLRL Run13_4Part1LLLRR (by decide +kernel)
private theorem Run13_4Part1LLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1LLLL Run13_4Part1LLLR (by decide +kernel)
private theorem Run13_4Part1LLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLRLLL Run13_4Part1LLRLLR (by decide +kernel)
private theorem Run13_4Part1LLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLRLRL Run13_4Part1LLRLRR (by decide +kernel)
private theorem Run13_4Part1LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LLRLL Run13_4Part1LLRLR (by decide +kernel)
private theorem Run13_4Part1LLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLRRLL Run13_4Part1LLRRLR (by decide +kernel)
private theorem Run13_4Part1LLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LLRRRL Run13_4Part1LLRRRR (by decide +kernel)
private theorem Run13_4Part1LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LLRRL Run13_4Part1LLRRR (by decide +kernel)
private theorem Run13_4Part1LLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1LLRL Run13_4Part1LLRR (by decide +kernel)
private theorem Run13_4Part1LL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))) Run13_4Part1LLL Run13_4Part1LLR (by decide +kernel)
private theorem Run13_4Part1LRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRLLLL Run13_4Part1LRLLLR (by decide +kernel)
private theorem Run13_4Part1LRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRLLRL Run13_4Part1LRLLRR (by decide +kernel)
private theorem Run13_4Part1LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LRLLL Run13_4Part1LRLLR (by decide +kernel)
private theorem Run13_4Part1LRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRLRLL Run13_4Part1LRLRLR (by decide +kernel)
private theorem Run13_4Part1LRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRLRRL Run13_4Part1LRLRRR (by decide +kernel)
private theorem Run13_4Part1LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LRLRL Run13_4Part1LRLRR (by decide +kernel)
private theorem Run13_4Part1LRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1LRLL Run13_4Part1LRLR (by decide +kernel)
private theorem Run13_4Part1LRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRRLLL Run13_4Part1LRRLLR (by decide +kernel)
private theorem Run13_4Part1LRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRRLRL Run13_4Part1LRRLRR (by decide +kernel)
private theorem Run13_4Part1LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LRRLL Run13_4Part1LRRLR (by decide +kernel)
private theorem Run13_4Part1LRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRRRLL Run13_4Part1LRRRLR (by decide +kernel)
private theorem Run13_4Part1LRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1LRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1LRRRRL Run13_4Part1LRRRRR (by decide +kernel)
private theorem Run13_4Part1LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1LRRRL Run13_4Part1LRRRR (by decide +kernel)
private theorem Run13_4Part1LRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1LRRL Run13_4Part1LRRR (by decide +kernel)
private theorem Run13_4Part1LR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (lhsC stage13_4))))) Run13_4Part1LRL Run13_4Part1LRR (by decide +kernel)
private theorem Run13_4Part1L : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC stage13_4)))) Run13_4Part1LL Run13_4Part1LR (by decide +kernel)
private theorem Run13_4Part1RLLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLLLLL Run13_4Part1RLLLLR (by decide +kernel)
private theorem Run13_4Part1RLLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLLLRL Run13_4Part1RLLLRR (by decide +kernel)
private theorem Run13_4Part1RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RLLLL Run13_4Part1RLLLR (by decide +kernel)
private theorem Run13_4Part1RLLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLLRLL Run13_4Part1RLLRLR (by decide +kernel)
private theorem Run13_4Part1RLLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLLRRL Run13_4Part1RLLRRR (by decide +kernel)
private theorem Run13_4Part1RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RLLRL Run13_4Part1RLLRR (by decide +kernel)
private theorem Run13_4Part1RLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1RLLL Run13_4Part1RLLR (by decide +kernel)
private theorem Run13_4Part1RLRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLRLLL Run13_4Part1RLRLLR (by decide +kernel)
private theorem Run13_4Part1RLRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLRLRL Run13_4Part1RLRLRR (by decide +kernel)
private theorem Run13_4Part1RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RLRLL Run13_4Part1RLRLR (by decide +kernel)
private theorem Run13_4Part1RLRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLRRLL Run13_4Part1RLRRLR (by decide +kernel)
private theorem Run13_4Part1RLRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RLRRRL Run13_4Part1RLRRRR (by decide +kernel)
private theorem Run13_4Part1RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RLRRL Run13_4Part1RLRRR (by decide +kernel)
private theorem Run13_4Part1RLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1RLRL Run13_4Part1RLRR (by decide +kernel)
private theorem Run13_4Part1RL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))) Run13_4Part1RLL Run13_4Part1RLR (by decide +kernel)
private theorem Run13_4Part1RRLLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRLLLL Run13_4Part1RRLLLR (by decide +kernel)
private theorem Run13_4Part1RRLLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRLLRL Run13_4Part1RRLLRR (by decide +kernel)
private theorem Run13_4Part1RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RRLLL Run13_4Part1RRLLR (by decide +kernel)
private theorem Run13_4Part1RRLRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRLRLL Run13_4Part1RRLRLR (by decide +kernel)
private theorem Run13_4Part1RRLRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRLRRL Run13_4Part1RRLRRR (by decide +kernel)
private theorem Run13_4Part1RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RRLRL Run13_4Part1RRLRR (by decide +kernel)
private theorem Run13_4Part1RRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1RRLL Run13_4Part1RRLR (by decide +kernel)
private theorem Run13_4Part1RRRLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRRLLL Run13_4Part1RRRLLR (by decide +kernel)
private theorem Run13_4Part1RRRLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRRLRL Run13_4Part1RRRLRR (by decide +kernel)
private theorem Run13_4Part1RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RRRLL Run13_4Part1RRRLR (by decide +kernel)
private theorem Run13_4Part1RRRRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRRRLL Run13_4Part1RRRRLR (by decide +kernel)
private theorem Run13_4Part1RRRRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))))) stage13_5 = true := by decide +kernel
private theorem Run13_4Part1RRRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))))) Run13_4Part1RRRRRL Run13_4Part1RRRRRR (by decide +kernel)
private theorem Run13_4Part1RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))))) Run13_4Part1RRRRL Run13_4Part1RRRRR (by decide +kernel)
private theorem Run13_4Part1RRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4)))))) Run13_4Part1RRRL Run13_4Part1RRRR (by decide +kernel)
private theorem Run13_4Part1RR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))) stage13_5 = true := glue13 (rhsC (rhsC (rhsC (lhsC (lhsC stage13_4))))) Run13_4Part1RRL Run13_4Part1RRR (by decide +kernel)
private theorem Run13_4Part1R : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_4)))) stage13_5 = true := glue13 (rhsC (rhsC (lhsC (lhsC stage13_4)))) Run13_4Part1RL Run13_4Part1RR (by decide +kernel)
theorem Run13_4Part1 : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_4))) stage13_5 = true := glue13 (rhsC (lhsC (lhsC stage13_4))) Run13_4Part1L Run13_4Part1R (by decide +kernel)
#print axioms Run13_4Part1
end
end RectangleAudit.Thirteen
