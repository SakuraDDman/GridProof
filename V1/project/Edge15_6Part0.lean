import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part0LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0LLLL Edge15_6Part0LLLR (by decide +kernel)
private theorem Edge15_6Part0LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0LLRL Edge15_6Part0LLRR (by decide +kernel)
private theorem Edge15_6Part0LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part0LLL Edge15_6Part0LLR (by decide +kernel)
private theorem Edge15_6Part0LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0LRLL Edge15_6Part0LRLR (by decide +kernel)
private theorem Edge15_6Part0LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0LRRL Edge15_6Part0LRRR (by decide +kernel)
private theorem Edge15_6Part0LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part0LRL Edge15_6Part0LRR (by decide +kernel)
private theorem Edge15_6Part0L : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part0LL Edge15_6Part0LR (by decide +kernel)
private theorem Edge15_6Part0RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0RLLL Edge15_6Part0RLLR (by decide +kernel)
private theorem Edge15_6Part0RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0RLRL Edge15_6Part0RLRR (by decide +kernel)
private theorem Edge15_6Part0RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part0RLL Edge15_6Part0RLR (by decide +kernel)
private theorem Edge15_6Part0RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0RRLL Edge15_6Part0RRLR (by decide +kernel)
private theorem Edge15_6Part0RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part0RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part0RRRL Edge15_6Part0RRRR (by decide +kernel)
private theorem Edge15_6Part0RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part0RRL Edge15_6Part0RRR (by decide +kernel)
private theorem Edge15_6Part0R : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part0RL Edge15_6Part0RR (by decide +kernel)
theorem Edge15_6Part0 : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC Phase15_6)))) Edge15_6Part0L Edge15_6Part0R (by decide +kernel)
#print axioms Edge15_6Part0

end
end RectangleAudit.Double
