import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part5LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5LLLL Edge15_6Part5LLLR (by decide +kernel)
private theorem Edge15_6Part5LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5LLRL Edge15_6Part5LLRR (by decide +kernel)
private theorem Edge15_6Part5LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part5LLL Edge15_6Part5LLR (by decide +kernel)
private theorem Edge15_6Part5LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5LRLL Edge15_6Part5LRLR (by decide +kernel)
private theorem Edge15_6Part5LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5LRRL Edge15_6Part5LRRR (by decide +kernel)
private theorem Edge15_6Part5LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part5LRL Edge15_6Part5LRR (by decide +kernel)
private theorem Edge15_6Part5L : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part5LL Edge15_6Part5LR (by decide +kernel)
private theorem Edge15_6Part5RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5RLLL Edge15_6Part5RLLR (by decide +kernel)
private theorem Edge15_6Part5RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5RLRL Edge15_6Part5RLRR (by decide +kernel)
private theorem Edge15_6Part5RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part5RLL Edge15_6Part5RLR (by decide +kernel)
private theorem Edge15_6Part5RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5RRLL Edge15_6Part5RRLR (by decide +kernel)
private theorem Edge15_6Part5RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part5RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))))) Edge15_6Part5RRRL Edge15_6Part5RRRR (by decide +kernel)
private theorem Edge15_6Part5RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6)))))) Edge15_6Part5RRL Edge15_6Part5RRR (by decide +kernel)
private theorem Edge15_6Part5R : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC Phase15_6))))) Edge15_6Part5RL Edge15_6Part5RR (by decide +kernel)
theorem Edge15_6Part5 : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC Phase15_6)))) Edge15_6Part5L Edge15_6Part5R (by decide +kernel)
#print axioms Edge15_6Part5

end
end RectangleAudit.Double
