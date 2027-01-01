import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part13LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13LLLL Edge15_6Part13LLLR (by decide +kernel)
private theorem Edge15_6Part13LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13LLRL Edge15_6Part13LLRR (by decide +kernel)
private theorem Edge15_6Part13LL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part13LLL Edge15_6Part13LLR (by decide +kernel)
private theorem Edge15_6Part13LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13LRLL Edge15_6Part13LRLR (by decide +kernel)
private theorem Edge15_6Part13LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13LRRL Edge15_6Part13LRRR (by decide +kernel)
private theorem Edge15_6Part13LR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part13LRL Edge15_6Part13LRR (by decide +kernel)
private theorem Edge15_6Part13L : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part13LL Edge15_6Part13LR (by decide +kernel)
private theorem Edge15_6Part13RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13RLLL Edge15_6Part13RLLR (by decide +kernel)
private theorem Edge15_6Part13RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13RLRL Edge15_6Part13RLRR (by decide +kernel)
private theorem Edge15_6Part13RL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part13RLL Edge15_6Part13RLR (by decide +kernel)
private theorem Edge15_6Part13RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13RRLL Edge15_6Part13RRLR (by decide +kernel)
private theorem Edge15_6Part13RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part13RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part13RRRL Edge15_6Part13RRRR (by decide +kernel)
private theorem Edge15_6Part13RR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part13RRL Edge15_6Part13RRR (by decide +kernel)
private theorem Edge15_6Part13R : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part13RL Edge15_6Part13RR (by decide +kernel)
theorem Edge15_6Part13 : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC Phase15_6)))) Edge15_6Part13L Edge15_6Part13R (by decide +kernel)
#print axioms Edge15_6Part13

end
end RectangleAudit.Double
