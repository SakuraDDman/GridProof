import Phase15_17
import Phase15_18
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge15_17L : passLayer 15 12254 (lhsC Phase15_17) Phase15_18 = true := by decide +kernel
private theorem Edge15_17R : passLayer 15 12254 (rhsC Phase15_17) Phase15_18 = true := by decide +kernel
theorem Edge15_17 : passLayer 15 12254 Phase15_17 Phase15_18 = true := pass3 Phase15_17 Edge15_17L Edge15_17R (by decide +kernel)
#print axioms Edge15_17

end
end RectangleAudit.Double
