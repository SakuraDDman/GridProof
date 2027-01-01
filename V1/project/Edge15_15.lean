import Phase15_15
import Phase15_16
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_15LL : passLayer 15 12254 (lhsC (lhsC Phase15_15)) Phase15_16 = true := by decide +kernel
private theorem Edge15_15LR : passLayer 15 12254 (rhsC (lhsC Phase15_15)) Phase15_16 = true := by decide +kernel
private theorem Edge15_15L : passLayer 15 12254 (lhsC Phase15_15) Phase15_16 = true := pass3 (lhsC Phase15_15) Edge15_15LL Edge15_15LR (by decide +kernel)
private theorem Edge15_15RL : passLayer 15 12254 (lhsC (rhsC Phase15_15)) Phase15_16 = true := by decide +kernel
private theorem Edge15_15RR : passLayer 15 12254 (rhsC (rhsC Phase15_15)) Phase15_16 = true := by decide +kernel
private theorem Edge15_15R : passLayer 15 12254 (rhsC Phase15_15) Phase15_16 = true := pass3 (rhsC Phase15_15) Edge15_15RL Edge15_15RR (by decide +kernel)
theorem Edge15_15 : passLayer 15 12254 Phase15_15 Phase15_16 = true := pass3 Phase15_15 Edge15_15L Edge15_15R (by decide +kernel)
#print axioms Edge15_15

end
end RectangleAudit.Double
