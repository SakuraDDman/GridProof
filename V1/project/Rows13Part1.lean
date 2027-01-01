import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part1LLLL : (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LLLR : (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LLL : (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1LLLL Rows13Part1LLLR (by decide +kernel)
private theorem Rows13Part1LLRL : (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LLRR : (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LLR : (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1LLRL Rows13Part1LLRR (by decide +kernel)
private theorem Rows13Part1LL : (lhsC (lhsC (rhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (rhsC (lhsC (lhsC seeds13))))) Rows13Part1LLL Rows13Part1LLR (by decide +kernel)
private theorem Rows13Part1LRLL : (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LRLR : (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LRL : (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1LRLL Rows13Part1LRLR (by decide +kernel)
private theorem Rows13Part1LRRL : (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LRRR : (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1LRR : (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1LRRL Rows13Part1LRRR (by decide +kernel)
private theorem Rows13Part1LR : (rhsC (lhsC (rhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (rhsC (lhsC (lhsC seeds13))))) Rows13Part1LRL Rows13Part1LRR (by decide +kernel)
private theorem Rows13Part1L : (lhsC (rhsC (lhsC (lhsC seeds13)))).all check13 = true := all3 (lhsC (rhsC (lhsC (lhsC seeds13)))) Rows13Part1LL Rows13Part1LR (by decide +kernel)
private theorem Rows13Part1RLLL : (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RLLR : (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RLL : (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1RLLL Rows13Part1RLLR (by decide +kernel)
private theorem Rows13Part1RLRL : (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RLRR : (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RLR : (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1RLRL Rows13Part1RLRR (by decide +kernel)
private theorem Rows13Part1RL : (lhsC (rhsC (rhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (rhsC (lhsC (lhsC seeds13))))) Rows13Part1RLL Rows13Part1RLR (by decide +kernel)
private theorem Rows13Part1RRLL : (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RRLR : (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RRL : (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1RRLL Rows13Part1RRLR (by decide +kernel)
private theorem Rows13Part1RRRL : (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RRRR : (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part1RRR : (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC seeds13)))))) Rows13Part1RRRL Rows13Part1RRRR (by decide +kernel)
private theorem Rows13Part1RR : (rhsC (rhsC (rhsC (lhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (rhsC (lhsC (lhsC seeds13))))) Rows13Part1RRL Rows13Part1RRR (by decide +kernel)
private theorem Rows13Part1R : (rhsC (rhsC (lhsC (lhsC seeds13)))).all check13 = true := all3 (rhsC (rhsC (lhsC (lhsC seeds13)))) Rows13Part1RL Rows13Part1RR (by decide +kernel)
theorem Rows13Part1 : (rhsC (lhsC (lhsC seeds13))).all check13 = true := all3 (rhsC (lhsC (lhsC seeds13))) Rows13Part1L Rows13Part1R (by decide +kernel)
#print axioms Rows13Part1
end
end RectangleAudit.Thirteen
