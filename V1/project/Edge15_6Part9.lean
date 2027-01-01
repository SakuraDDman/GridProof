import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part9LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9LLLL Edge15_6Part9LLLR (by decide +kernel)
private theorem Edge15_6Part9LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9LLRL Edge15_6Part9LLRR (by decide +kernel)
private theorem Edge15_6Part9LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part9LLL Edge15_6Part9LLR (by decide +kernel)
private theorem Edge15_6Part9LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9LRLL Edge15_6Part9LRLR (by decide +kernel)
private theorem Edge15_6Part9LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9LRRL Edge15_6Part9LRRR (by decide +kernel)
private theorem Edge15_6Part9LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part9LRL Edge15_6Part9LRR (by decide +kernel)
private theorem Edge15_6Part9L : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part9LL Edge15_6Part9LR (by decide +kernel)
private theorem Edge15_6Part9RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9RLLL Edge15_6Part9RLLR (by decide +kernel)
private theorem Edge15_6Part9RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9RLRL Edge15_6Part9RLRR (by decide +kernel)
private theorem Edge15_6Part9RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part9RLL Edge15_6Part9RLR (by decide +kernel)
private theorem Edge15_6Part9RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9RRLL Edge15_6Part9RRLR (by decide +kernel)
private theorem Edge15_6Part9RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part9RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))))) Edge15_6Part9RRRL Edge15_6Part9RRRR (by decide +kernel)
private theorem Edge15_6Part9RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6)))))) Edge15_6Part9RRL Edge15_6Part9RRR (by decide +kernel)
private theorem Edge15_6Part9R : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC (rhsC Phase15_6))))) Edge15_6Part9RL Edge15_6Part9RR (by decide +kernel)
theorem Edge15_6Part9 : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC Phase15_6)))) Edge15_6Part9L Edge15_6Part9R (by decide +kernel)
#print axioms Edge15_6Part9

end
end RectangleAudit.Double
