import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part2LLLL : (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LLLR : (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LLL : (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2LLLL Rows13Part2LLLR (by decide +kernel)
private theorem Rows13Part2LLRL : (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LLRR : (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LLR : (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2LLRL Rows13Part2LLRR (by decide +kernel)
private theorem Rows13Part2LL : (lhsC (lhsC (lhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (lhsC (rhsC (lhsC seeds13))))) Rows13Part2LLL Rows13Part2LLR (by decide +kernel)
private theorem Rows13Part2LRLL : (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LRLR : (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LRL : (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2LRLL Rows13Part2LRLR (by decide +kernel)
private theorem Rows13Part2LRRL : (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LRRR : (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2LRR : (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2LRRL Rows13Part2LRRR (by decide +kernel)
private theorem Rows13Part2LR : (rhsC (lhsC (lhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (lhsC (rhsC (lhsC seeds13))))) Rows13Part2LRL Rows13Part2LRR (by decide +kernel)
private theorem Rows13Part2L : (lhsC (lhsC (rhsC (lhsC seeds13)))).all check13 = true := all3 (lhsC (lhsC (rhsC (lhsC seeds13)))) Rows13Part2LL Rows13Part2LR (by decide +kernel)
private theorem Rows13Part2RLLL : (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RLLR : (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RLL : (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2RLLL Rows13Part2RLLR (by decide +kernel)
private theorem Rows13Part2RLRL : (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RLRR : (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RLR : (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2RLRL Rows13Part2RLRR (by decide +kernel)
private theorem Rows13Part2RL : (lhsC (rhsC (lhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (lhsC (rhsC (lhsC seeds13))))) Rows13Part2RLL Rows13Part2RLR (by decide +kernel)
private theorem Rows13Part2RRLL : (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RRLR : (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RRL : (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2RRLL Rows13Part2RRLR (by decide +kernel)
private theorem Rows13Part2RRRL : (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RRRR : (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part2RRR : (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC seeds13)))))) Rows13Part2RRRL Rows13Part2RRRR (by decide +kernel)
private theorem Rows13Part2RR : (rhsC (rhsC (lhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (lhsC (rhsC (lhsC seeds13))))) Rows13Part2RRL Rows13Part2RRR (by decide +kernel)
private theorem Rows13Part2R : (rhsC (lhsC (rhsC (lhsC seeds13)))).all check13 = true := all3 (rhsC (lhsC (rhsC (lhsC seeds13)))) Rows13Part2RL Rows13Part2RR (by decide +kernel)
theorem Rows13Part2 : (lhsC (rhsC (lhsC seeds13))).all check13 = true := all3 (lhsC (rhsC (lhsC seeds13))) Rows13Part2L Rows13Part2R (by decide +kernel)
#print axioms Rows13Part2
end
end RectangleAudit.Thirteen
