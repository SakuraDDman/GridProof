import Phase15_14
import Phase15_15
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_14LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14LL : passLayer 15 12254 (lhsC (lhsC Phase15_14)) Phase15_15 = true := pass3 (lhsC (lhsC Phase15_14)) Edge15_14LLL Edge15_14LLR (by decide +kernel)
private theorem Edge15_14LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14LR : passLayer 15 12254 (rhsC (lhsC Phase15_14)) Phase15_15 = true := pass3 (rhsC (lhsC Phase15_14)) Edge15_14LRL Edge15_14LRR (by decide +kernel)
private theorem Edge15_14L : passLayer 15 12254 (lhsC Phase15_14) Phase15_15 = true := pass3 (lhsC Phase15_14) Edge15_14LL Edge15_14LR (by decide +kernel)
private theorem Edge15_14RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14RL : passLayer 15 12254 (lhsC (rhsC Phase15_14)) Phase15_15 = true := pass3 (lhsC (rhsC Phase15_14)) Edge15_14RLL Edge15_14RLR (by decide +kernel)
private theorem Edge15_14RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_14))) Phase15_15 = true := by decide +kernel
private theorem Edge15_14RR : passLayer 15 12254 (rhsC (rhsC Phase15_14)) Phase15_15 = true := pass3 (rhsC (rhsC Phase15_14)) Edge15_14RRL Edge15_14RRR (by decide +kernel)
private theorem Edge15_14R : passLayer 15 12254 (rhsC Phase15_14) Phase15_15 = true := pass3 (rhsC Phase15_14) Edge15_14RL Edge15_14RR (by decide +kernel)
theorem Edge15_14 : passLayer 15 12254 Phase15_14 Phase15_15 = true := pass3 Phase15_14 Edge15_14L Edge15_14R (by decide +kernel)
#print axioms Edge15_14

end
end RectangleAudit.Double
