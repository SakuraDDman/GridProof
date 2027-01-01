import Blocks13
namespace RectangleAudit.Thirteen
open Double (all3 lhsC rhsC rootC Catalog atPrice nextPhase)
noncomputable section
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
set_option Elab.async false
private theorem Rows13Part7LLLL : (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LLLR : (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LLL : (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7LLLL Rows13Part7LLLR (by decide +kernel)
private theorem Rows13Part7LLRL : (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LLRR : (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LLR : (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7LLRL Rows13Part7LLRR (by decide +kernel)
private theorem Rows13Part7LL : (lhsC (lhsC (rhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (lhsC (rhsC (rhsC (rhsC seeds13))))) Rows13Part7LLL Rows13Part7LLR (by decide +kernel)
private theorem Rows13Part7LRLL : (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LRLR : (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LRL : (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7LRLL Rows13Part7LRLR (by decide +kernel)
private theorem Rows13Part7LRRL : (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LRRR : (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7LRR : (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7LRRL Rows13Part7LRRR (by decide +kernel)
private theorem Rows13Part7LR : (rhsC (lhsC (rhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (lhsC (rhsC (rhsC (rhsC seeds13))))) Rows13Part7LRL Rows13Part7LRR (by decide +kernel)
private theorem Rows13Part7L : (lhsC (rhsC (rhsC (rhsC seeds13)))).all check13 = true := all3 (lhsC (rhsC (rhsC (rhsC seeds13)))) Rows13Part7LL Rows13Part7LR (by decide +kernel)
private theorem Rows13Part7RLLL : (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RLLR : (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RLL : (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7RLLL Rows13Part7RLLR (by decide +kernel)
private theorem Rows13Part7RLRL : (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RLRR : (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RLR : (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7RLRL Rows13Part7RLRR (by decide +kernel)
private theorem Rows13Part7RL : (lhsC (rhsC (rhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (lhsC (rhsC (rhsC (rhsC (rhsC seeds13))))) Rows13Part7RLL Rows13Part7RLR (by decide +kernel)
private theorem Rows13Part7RRLL : (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RRLR : (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RRL : (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7RRLL Rows13Part7RRLR (by decide +kernel)
private theorem Rows13Part7RRRL : (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RRRR : (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13))))))).all check13 = true := by decide +kernel
private theorem Rows13Part7RRR : (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))).all check13 = true := all3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC seeds13)))))) Rows13Part7RRRL Rows13Part7RRRR (by decide +kernel)
private theorem Rows13Part7RR : (rhsC (rhsC (rhsC (rhsC (rhsC seeds13))))).all check13 = true := all3 (rhsC (rhsC (rhsC (rhsC (rhsC seeds13))))) Rows13Part7RRL Rows13Part7RRR (by decide +kernel)
private theorem Rows13Part7R : (rhsC (rhsC (rhsC (rhsC seeds13)))).all check13 = true := all3 (rhsC (rhsC (rhsC (rhsC seeds13)))) Rows13Part7RL Rows13Part7RR (by decide +kernel)
theorem Rows13Part7 : (rhsC (rhsC (rhsC seeds13))).all check13 = true := all3 (rhsC (rhsC (rhsC seeds13))) Rows13Part7L Rows13Part7R (by decide +kernel)
#print axioms Rows13Part7
end
end RectangleAudit.Thirteen
