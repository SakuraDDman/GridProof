import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Run13_10LLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LLL : passLayer 13 11340 (lhsC (lhsC (lhsC stage13_10))) stage13_11 = true := glue13 (lhsC (lhsC (lhsC stage13_10))) Run13_10LLLL Run13_10LLLR (by decide +kernel)
private theorem Run13_10LLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LLR : passLayer 13 11340 (rhsC (lhsC (lhsC stage13_10))) stage13_11 = true := glue13 (rhsC (lhsC (lhsC stage13_10))) Run13_10LLRL Run13_10LLRR (by decide +kernel)
private theorem Run13_10LL : passLayer 13 11340 (lhsC (lhsC stage13_10)) stage13_11 = true := glue13 (lhsC (lhsC stage13_10)) Run13_10LLL Run13_10LLR (by decide +kernel)
private theorem Run13_10LRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LRL : passLayer 13 11340 (lhsC (rhsC (lhsC stage13_10))) stage13_11 = true := glue13 (lhsC (rhsC (lhsC stage13_10))) Run13_10LRLL Run13_10LRLR (by decide +kernel)
private theorem Run13_10LRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (lhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10LRR : passLayer 13 11340 (rhsC (rhsC (lhsC stage13_10))) stage13_11 = true := glue13 (rhsC (rhsC (lhsC stage13_10))) Run13_10LRRL Run13_10LRRR (by decide +kernel)
private theorem Run13_10LR : passLayer 13 11340 (rhsC (lhsC stage13_10)) stage13_11 = true := glue13 (rhsC (lhsC stage13_10)) Run13_10LRL Run13_10LRR (by decide +kernel)
private theorem Run13_10L : passLayer 13 11340 (lhsC stage13_10) stage13_11 = true := glue13 (lhsC stage13_10) Run13_10LL Run13_10LR (by decide +kernel)
private theorem Run13_10RLLL : passLayer 13 11340 (lhsC (lhsC (lhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RLLR : passLayer 13 11340 (rhsC (lhsC (lhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RLL : passLayer 13 11340 (lhsC (lhsC (rhsC stage13_10))) stage13_11 = true := glue13 (lhsC (lhsC (rhsC stage13_10))) Run13_10RLLL Run13_10RLLR (by decide +kernel)
private theorem Run13_10RLRL : passLayer 13 11340 (lhsC (rhsC (lhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RLRR : passLayer 13 11340 (rhsC (rhsC (lhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RLR : passLayer 13 11340 (rhsC (lhsC (rhsC stage13_10))) stage13_11 = true := glue13 (rhsC (lhsC (rhsC stage13_10))) Run13_10RLRL Run13_10RLRR (by decide +kernel)
private theorem Run13_10RL : passLayer 13 11340 (lhsC (rhsC stage13_10)) stage13_11 = true := glue13 (lhsC (rhsC stage13_10)) Run13_10RLL Run13_10RLR (by decide +kernel)
private theorem Run13_10RRLL : passLayer 13 11340 (lhsC (lhsC (rhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RRLR : passLayer 13 11340 (rhsC (lhsC (rhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RRL : passLayer 13 11340 (lhsC (rhsC (rhsC stage13_10))) stage13_11 = true := glue13 (lhsC (rhsC (rhsC stage13_10))) Run13_10RRLL Run13_10RRLR (by decide +kernel)
private theorem Run13_10RRRL : passLayer 13 11340 (lhsC (rhsC (rhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RRRR : passLayer 13 11340 (rhsC (rhsC (rhsC (rhsC stage13_10)))) stage13_11 = true := by decide +kernel
private theorem Run13_10RRR : passLayer 13 11340 (rhsC (rhsC (rhsC stage13_10))) stage13_11 = true := glue13 (rhsC (rhsC (rhsC stage13_10))) Run13_10RRRL Run13_10RRRR (by decide +kernel)
private theorem Run13_10RR : passLayer 13 11340 (rhsC (rhsC stage13_10)) stage13_11 = true := glue13 (rhsC (rhsC stage13_10)) Run13_10RRL Run13_10RRR (by decide +kernel)
private theorem Run13_10R : passLayer 13 11340 (rhsC stage13_10) stage13_11 = true := glue13 (rhsC stage13_10) Run13_10RL Run13_10RR (by decide +kernel)
theorem Run13_10 : passLayer 13 11340 stage13_10 stage13_11 = true := glue13 stage13_10 Run13_10L Run13_10R (by decide +kernel)
#print axioms Run13_10
end
end RectangleAudit.Thirteen
