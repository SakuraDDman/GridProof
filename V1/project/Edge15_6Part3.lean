import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part3LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3LLLL Edge15_6Part3LLLR (by decide +kernel)
private theorem Edge15_6Part3LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3LLRL Edge15_6Part3LLRR (by decide +kernel)
private theorem Edge15_6Part3LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part3LLL Edge15_6Part3LLR (by decide +kernel)
private theorem Edge15_6Part3LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3LRLL Edge15_6Part3LRLR (by decide +kernel)
private theorem Edge15_6Part3LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3LRRL Edge15_6Part3LRRR (by decide +kernel)
private theorem Edge15_6Part3LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part3LRL Edge15_6Part3LRR (by decide +kernel)
private theorem Edge15_6Part3L : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part3LL Edge15_6Part3LR (by decide +kernel)
private theorem Edge15_6Part3RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3RLLL Edge15_6Part3RLLR (by decide +kernel)
private theorem Edge15_6Part3RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3RLRL Edge15_6Part3RLRR (by decide +kernel)
private theorem Edge15_6Part3RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part3RLL Edge15_6Part3RLR (by decide +kernel)
private theorem Edge15_6Part3RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3RRLL Edge15_6Part3RRLR (by decide +kernel)
private theorem Edge15_6Part3RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part3RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))))) Edge15_6Part3RRRL Edge15_6Part3RRRR (by decide +kernel)
private theorem Edge15_6Part3RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6)))))) Edge15_6Part3RRL Edge15_6Part3RRR (by decide +kernel)
private theorem Edge15_6Part3R : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (lhsC (lhsC Phase15_6))))) Edge15_6Part3RL Edge15_6Part3RR (by decide +kernel)
theorem Edge15_6Part3 : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (lhsC Phase15_6)))) Edge15_6Part3L Edge15_6Part3R (by decide +kernel)
#print axioms Edge15_6Part3

end
end RectangleAudit.Double
