import Phase15_16
import Phase15_17
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_16LL : passLayer 15 12254 (lhsC (lhsC Phase15_16)) Phase15_17 = true := by decide +kernel
private theorem Edge15_16LR : passLayer 15 12254 (rhsC (lhsC Phase15_16)) Phase15_17 = true := by decide +kernel
private theorem Edge15_16L : passLayer 15 12254 (lhsC Phase15_16) Phase15_17 = true := pass3 (lhsC Phase15_16) Edge15_16LL Edge15_16LR (by decide +kernel)
private theorem Edge15_16R : passLayer 15 12254 (rhsC Phase15_16) Phase15_17 = true := by decide +kernel
theorem Edge15_16 : passLayer 15 12254 Phase15_16 Phase15_17 = true := pass3 Phase15_16 Edge15_16L Edge15_16R (by decide +kernel)
#print axioms Edge15_16

end
end RectangleAudit.Double
