import Phase15_9
import Phase15_10
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_9Part3LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3LLLL Edge15_9Part3LLLR (by decide +kernel)
private theorem Edge15_9Part3LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3LLRL Edge15_9Part3LLRR (by decide +kernel)
private theorem Edge15_9Part3LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (lhsC (rhsC (rhsC Phase15_9)))) Edge15_9Part3LLL Edge15_9Part3LLR (by decide +kernel)
private theorem Edge15_9Part3LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3LRLL Edge15_9Part3LRLR (by decide +kernel)
private theorem Edge15_9Part3LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3LRRL Edge15_9Part3LRRR (by decide +kernel)
private theorem Edge15_9Part3LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_9)))) Edge15_9Part3LRL Edge15_9Part3LRR (by decide +kernel)
private theorem Edge15_9Part3L : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_9))) Phase15_10 = true := pass3 (lhsC (rhsC (rhsC Phase15_9))) Edge15_9Part3LL Edge15_9Part3LR (by decide +kernel)
private theorem Edge15_9Part3RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3RLLL Edge15_9Part3RLLR (by decide +kernel)
private theorem Edge15_9Part3RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3RLRL Edge15_9Part3RLRR (by decide +kernel)
private theorem Edge15_9Part3RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (lhsC (rhsC (rhsC (rhsC Phase15_9)))) Edge15_9Part3RLL Edge15_9Part3RLR (by decide +kernel)
private theorem Edge15_9Part3RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3RRLL Edge15_9Part3RRLR (by decide +kernel)
private theorem Edge15_9Part3RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_9)))))) Phase15_10 = true := by decide +kernel
private theorem Edge15_9Part3RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_9))))) Phase15_10 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_9))))) Edge15_9Part3RRRL Edge15_9Part3RRRR (by decide +kernel)
private theorem Edge15_9Part3RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_9)))) Phase15_10 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_9)))) Edge15_9Part3RRL Edge15_9Part3RRR (by decide +kernel)
private theorem Edge15_9Part3R : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_9))) Phase15_10 = true := pass3 (rhsC (rhsC (rhsC Phase15_9))) Edge15_9Part3RL Edge15_9Part3RR (by decide +kernel)
theorem Edge15_9Part3 : passLayer 15 12254 (rhsC (rhsC Phase15_9)) Phase15_10 = true := pass3 (rhsC (rhsC Phase15_9)) Edge15_9Part3L Edge15_9Part3R (by decide +kernel)
#print axioms Edge15_9Part3

end
end RectangleAudit.Double
