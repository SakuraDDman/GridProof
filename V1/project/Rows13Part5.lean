import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part5LLLL : (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LLLR : (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LLL : (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5LLLL Rows13Part5LLLR (by decide +kernel)
private theorem Rows13Part5LLRL : (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LLRR : (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LLR : (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5LLRL Rows13Part5LLRR (by decide +kernel)
private theorem Rows13Part5LL : (lhsC (lhsC (rhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (rhsC (lhsC (rhsC seeds13))))) Rows13Part5LLL Rows13Part5LLR (by decide +kernel)
private theorem Rows13Part5LRLL : (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LRLR : (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LRL : (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5LRLL Rows13Part5LRLR (by decide +kernel)
private theorem Rows13Part5LRRL : (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LRRR : (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5LRR : (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5LRRL Rows13Part5LRRR (by decide +kernel)
private theorem Rows13Part5LR : (rhsC (lhsC (rhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (rhsC (lhsC (rhsC seeds13))))) Rows13Part5LRL Rows13Part5LRR (by decide +kernel)
private theorem Rows13Part5L : (lhsC (rhsC (lhsC (rhsC seeds13)))).all check13 = true := all3 (lhsC (rhsC (lhsC (rhsC seeds13)))) Rows13Part5LL Rows13Part5LR (by decide +kernel)
private theorem Rows13Part5RLLL : (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RLLR : (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RLL : (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5RLLL Rows13Part5RLLR (by decide +kernel)
private theorem Rows13Part5RLRL : (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RLRR : (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RLR : (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5RLRL Rows13Part5RLRR (by decide +kernel)
private theorem Rows13Part5RL : (lhsC (rhsC (rhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (rhsC (lhsC (rhsC seeds13))))) Rows13Part5RLL Rows13Part5RLR (by decide +kernel)
private theorem Rows13Part5RRLL : (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RRLR : (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RRL : (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5RRLL Rows13Part5RRLR (by decide +kernel)
private theorem Rows13Part5RRRL : (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RRRR : (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part5RRR : (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC seeds13)))))) Rows13Part5RRRL Rows13Part5RRRR (by decide +kernel)
private theorem Rows13Part5RR : (rhsC (rhsC (rhsC (lhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (rhsC (lhsC (rhsC seeds13))))) Rows13Part5RRL Rows13Part5RRR (by decide +kernel)
private theorem Rows13Part5R : (rhsC (rhsC (lhsC (rhsC seeds13)))).all check13 = true := all3 (rhsC (rhsC (lhsC (rhsC seeds13)))) Rows13Part5RL Rows13Part5RR (by decide +kernel)
theorem Rows13Part5 : (rhsC (lhsC (rhsC seeds13))).all check13 = true := all3 (rhsC (lhsC (rhsC seeds13))) Rows13Part5L Rows13Part5R (by decide +kernel)
#print axioms Rows13Part5
end
end RectangleAudit.Thirteen
