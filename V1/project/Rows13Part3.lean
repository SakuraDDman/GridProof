import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part3LLLL : (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LLLR : (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LLL : (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3LLLL Rows13Part3LLLR (by decide +kernel)
private theorem Rows13Part3LLRL : (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LLRR : (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LLR : (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3LLRL Rows13Part3LLRR (by decide +kernel)
private theorem Rows13Part3LL : (lhsC (lhsC (rhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (rhsC (rhsC (lhsC seeds13))))) Rows13Part3LLL Rows13Part3LLR (by decide +kernel)
private theorem Rows13Part3LRLL : (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LRLR : (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LRL : (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3LRLL Rows13Part3LRLR (by decide +kernel)
private theorem Rows13Part3LRRL : (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LRRR : (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3LRR : (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3LRRL Rows13Part3LRRR (by decide +kernel)
private theorem Rows13Part3LR : (rhsC (lhsC (rhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (rhsC (rhsC (lhsC seeds13))))) Rows13Part3LRL Rows13Part3LRR (by decide +kernel)
private theorem Rows13Part3L : (lhsC (rhsC (rhsC (lhsC seeds13)))).all check13 = true := all3 (lhsC (rhsC (rhsC (lhsC seeds13)))) Rows13Part3LL Rows13Part3LR (by decide +kernel)
private theorem Rows13Part3RLLL : (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RLLR : (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RLL : (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3RLLL Rows13Part3RLLR (by decide +kernel)
private theorem Rows13Part3RLRL : (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RLRR : (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RLR : (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3RLRL Rows13Part3RLRR (by decide +kernel)
private theorem Rows13Part3RL : (lhsC (rhsC (rhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (rhsC (rhsC (lhsC seeds13))))) Rows13Part3RLL Rows13Part3RLR (by decide +kernel)
private theorem Rows13Part3RRLL : (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RRLR : (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RRL : (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3RRLL Rows13Part3RRLR (by decide +kernel)
private theorem Rows13Part3RRRL : (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RRRR : (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part3RRR : (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC seeds13)))))) Rows13Part3RRRL Rows13Part3RRRR (by decide +kernel)
private theorem Rows13Part3RR : (rhsC (rhsC (rhsC (rhsC (lhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (rhsC (rhsC (lhsC seeds13))))) Rows13Part3RRL Rows13Part3RRR (by decide +kernel)
private theorem Rows13Part3R : (rhsC (rhsC (rhsC (lhsC seeds13)))).all check13 = true := all3 (rhsC (rhsC (rhsC (lhsC seeds13)))) Rows13Part3RL Rows13Part3RR (by decide +kernel)
theorem Rows13Part3 : (rhsC (rhsC (lhsC seeds13))).all check13 = true := all3 (rhsC (rhsC (lhsC seeds13))) Rows13Part3L Rows13Part3R (by decide +kernel)
#print axioms Rows13Part3
end
end RectangleAudit.Thirteen
