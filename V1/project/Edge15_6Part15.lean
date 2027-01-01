import Phase15_6
import Phase15_7
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_6Part15LLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15LLLL Edge15_6Part15LLLR (by decide +kernel)
private theorem Edge15_6Part15LLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15LLRL Edge15_6Part15LLRR (by decide +kernel)
private theorem Edge15_6Part15LL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part15LLL Edge15_6Part15LLR (by decide +kernel)
private theorem Edge15_6Part15LRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15LRLL Edge15_6Part15LRLR (by decide +kernel)
private theorem Edge15_6Part15LRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15LRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15LRRL Edge15_6Part15LRRR (by decide +kernel)
private theorem Edge15_6Part15LR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part15LRL Edge15_6Part15LRR (by decide +kernel)
private theorem Edge15_6Part15L : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part15LL Edge15_6Part15LR (by decide +kernel)
private theorem Edge15_6Part15RLLL : passLayer 15 12254 (lhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RLLR : passLayer 15 12254 (rhsC (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15RLLL Edge15_6Part15RLLR (by decide +kernel)
private theorem Edge15_6Part15RLRL : passLayer 15 12254 (lhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RLRR : passLayer 15 12254 (rhsC (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15RLRL Edge15_6Part15RLRR (by decide +kernel)
private theorem Edge15_6Part15RL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part15RLL Edge15_6Part15RLR (by decide +kernel)
private theorem Edge15_6Part15RRLL : passLayer 15 12254 (lhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RRLR : passLayer 15 12254 (rhsC (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15RRLL Edge15_6Part15RRLR (by decide +kernel)
private theorem Edge15_6Part15RRRL : passLayer 15 12254 (lhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RRRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))))) Phase15_7 = true := by decide +kernel
private theorem Edge15_6Part15RRR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))))) Edge15_6Part15RRRL Edge15_6Part15RRRR (by decide +kernel)
private theorem Edge15_6Part15RR : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6)))))) Edge15_6Part15RRL Edge15_6Part15RRR (by decide +kernel)
private theorem Edge15_6Part15R : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC (rhsC Phase15_6))))) Edge15_6Part15RL Edge15_6Part15RR (by decide +kernel)
theorem Edge15_6Part15 : passLayer 15 12254 (rhsC (rhsC (rhsC (rhsC Phase15_6)))) Phase15_7 = true := pass3 (rhsC (rhsC (rhsC (rhsC Phase15_6)))) Edge15_6Part15L Edge15_6Part15R (by decide +kernel)
#print axioms Edge15_6Part15

end
end RectangleAudit.Double
