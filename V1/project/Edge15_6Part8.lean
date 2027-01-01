import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part8LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8LLLL Edge15_6Part8LLLR (by decide +kernel)
private theorem Edge15_6Part8LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8LLRL Edge15_6Part8LLRR (by decide +kernel)
private theorem Edge15_6Part8LL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part8LLL Edge15_6Part8LLR (by decide +kernel)
private theorem Edge15_6Part8LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8LRLL Edge15_6Part8LRLR (by decide +kernel)
private theorem Edge15_6Part8LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8LRRL Edge15_6Part8LRRR (by decide +kernel)
private theorem Edge15_6Part8LR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part8LRL Edge15_6Part8LRR (by decide +kernel)
private theorem Edge15_6Part8L : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part8LL Edge15_6Part8LR (by decide +kernel)
private theorem Edge15_6Part8RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8RLLL Edge15_6Part8RLLR (by decide +kernel)
private theorem Edge15_6Part8RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8RLRL Edge15_6Part8RLRR (by decide +kernel)
private theorem Edge15_6Part8RL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part8RLL Edge15_6Part8RLR (by decide +kernel)
private theorem Edge15_6Part8RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8RRLL Edge15_6Part8RRLR (by decide +kernel)
private theorem Edge15_6Part8RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part8RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part8RRRL Edge15_6Part8RRRR (by decide +kernel)
private theorem Edge15_6Part8RR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part8RRL Edge15_6Part8RRR (by decide +kernel)
private theorem Edge15_6Part8R : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part8RL Edge15_6Part8RR (by decide +kernel)
theorem Edge15_6Part8 : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC Phase15_6)))) Edge15_6Part8L Edge15_6Part8R (by decide +kernel)
#print axioms Edge15_6Part8

end
end RectangleAudit.Double
