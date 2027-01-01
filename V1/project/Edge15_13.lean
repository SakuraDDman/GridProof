import Phase15_13
import Phase15_14
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_13LLL : passLayer 15 12254 (lhsC (lhsC (lhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13LLR : passLayer 15 12254 (rhsC (lhsC (lhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13LL : passLayer 15 12254 (lhsC (lhsC Phase15_13)) Phase15_14 = true := pass3 (lhsC (lhsC Phase15_13)) Edge15_13LLL Edge15_13LLR (by decide +kernel)
private theorem Edge15_13LRL : passLayer 15 12254 (lhsC (rhsC (lhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13LRR : passLayer 15 12254 (rhsC (rhsC (lhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13LR : passLayer 15 12254 (rhsC (lhsC Phase15_13)) Phase15_14 = true := pass3 (rhsC (lhsC Phase15_13)) Edge15_13LRL Edge15_13LRR (by decide +kernel)
private theorem Edge15_13L : passLayer 15 12254 (lhsC Phase15_13) Phase15_14 = true := pass3 (lhsC Phase15_13) Edge15_13LL Edge15_13LR (by decide +kernel)
private theorem Edge15_13RLL : passLayer 15 12254 (lhsC (lhsC (rhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13RLR : passLayer 15 12254 (rhsC (lhsC (rhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13RL : passLayer 15 12254 (lhsC (rhsC Phase15_13)) Phase15_14 = true := pass3 (lhsC (rhsC Phase15_13)) Edge15_13RLL Edge15_13RLR (by decide +kernel)
private theorem Edge15_13RRL : passLayer 15 12254 (lhsC (rhsC (rhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13RRR : passLayer 15 12254 (rhsC (rhsC (rhsC Phase15_13))) Phase15_14 = true := by decide +kernel
private theorem Edge15_13RR : passLayer 15 12254 (rhsC (rhsC Phase15_13)) Phase15_14 = true := pass3 (rhsC (rhsC Phase15_13)) Edge15_13RRL Edge15_13RRR (by decide +kernel)
private theorem Edge15_13R : passLayer 15 12254 (rhsC Phase15_13) Phase15_14 = true := pass3 (rhsC Phase15_13) Edge15_13RL Edge15_13RR (by decide +kernel)
theorem Edge15_13 : passLayer 15 12254 Phase15_13 Phase15_14 = true := pass3 Phase15_13 Edge15_13L Edge15_13R (by decide +kernel)
#print axioms Edge15_13

end
end RectangleAudit.Double
