import Phase15_7
import Phase15_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_7Part7LLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LLLLL Edge15_7Part7LLLLR (by decide +kernel)
private theorem Edge15_7Part7LLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LLLRL Edge15_7Part7LLLRR (by decide +kernel)
private theorem Edge15_7Part7LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7LLLL Edge15_7Part7LLLR (by decide +kernel)
private theorem Edge15_7Part7LLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LLRLL Edge15_7Part7LLRLR (by decide +kernel)
private theorem Edge15_7Part7LLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LLRRL Edge15_7Part7LLRRR (by decide +kernel)
private theorem Edge15_7Part7LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7LLRL Edge15_7Part7LLRR (by decide +kernel)
private theorem Edge15_7Part7LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part7LLL Edge15_7Part7LLR (by decide +kernel)
private theorem Edge15_7Part7LRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LRLLL Edge15_7Part7LRLLR (by decide +kernel)
private theorem Edge15_7Part7LRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LRLRL Edge15_7Part7LRLRR (by decide +kernel)
private theorem Edge15_7Part7LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7LRLL Edge15_7Part7LRLR (by decide +kernel)
private theorem Edge15_7Part7LRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LRRLL Edge15_7Part7LRRLR (by decide +kernel)
private theorem Edge15_7Part7LRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7LRRRL Edge15_7Part7LRRRR (by decide +kernel)
private theorem Edge15_7Part7LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7LRRL Edge15_7Part7LRRR (by decide +kernel)
private theorem Edge15_7Part7LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part7LRL Edge15_7Part7LRR (by decide +kernel)
private theorem Edge15_7Part7L : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_7)))) Edge15_7Part7LL Edge15_7Part7LR (by decide +kernel)
private theorem Edge15_7Part7RLLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RLLLL Edge15_7Part7RLLLR (by decide +kernel)
private theorem Edge15_7Part7RLLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RLLRL Edge15_7Part7RLLRR (by decide +kernel)
private theorem Edge15_7Part7RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7RLLL Edge15_7Part7RLLR (by decide +kernel)
private theorem Edge15_7Part7RLRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RLRLL Edge15_7Part7RLRLR (by decide +kernel)
private theorem Edge15_7Part7RLRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RLRRL Edge15_7Part7RLRRR (by decide +kernel)
private theorem Edge15_7Part7RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7RLRL Edge15_7Part7RLRR (by decide +kernel)
private theorem Edge15_7Part7RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part7RLL Edge15_7Part7RLR (by decide +kernel)
private theorem Edge15_7Part7RRLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RRLLL Edge15_7Part7RRLLR (by decide +kernel)
private theorem Edge15_7Part7RRLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RRLRL Edge15_7Part7RRLRR (by decide +kernel)
private theorem Edge15_7Part7RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7RRLL Edge15_7Part7RRLR (by decide +kernel)
private theorem Edge15_7Part7RRRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RRRLL Edge15_7Part7RRRLR (by decide +kernel)
private theorem Edge15_7Part7RRRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))))) Phase15_8 = true := by decide +kernel
private theorem Edge15_7Part7RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))))) Edge15_7Part7RRRRL Edge15_7Part7RRRRR (by decide +kernel)
private theorem Edge15_7Part7RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7)))))) Edge15_7Part7RRRL Edge15_7Part7RRRR (by decide +kernel)
private theorem Edge15_7Part7RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_7))))) Edge15_7Part7RRL Edge15_7Part7RRR (by decide +kernel)
private theorem Edge15_7Part7R : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_7)))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_7)))) Edge15_7Part7RL Edge15_7Part7RR (by decide +kernel)
theorem Edge15_7Part7 : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_7))) Phase15_8 = true := pass3 (rhsC (rhsC (rhsC Phase15_7))) Edge15_7Part7L Edge15_7Part7R (by decide +kernel)
#print axioms Edge15_7Part7

end
end RectangleAudit.Double
