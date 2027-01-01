import MemoTight
import MemoDB16
import Phase16_12
import Phase16_13
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_12LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_12)) Phase16_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_12LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_12)) Phase16_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_12L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC Phase16_12) Phase16_13 = true := Rapid.split3 (lhsC Phase16_12) Edge16_12LL Edge16_12LR (by decide +kernel)
private theorem Edge16_12RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_12)) Phase16_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_12RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_12)) Phase16_13 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_12R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC Phase16_12) Phase16_13 = true := Rapid.split3 (rhsC Phase16_12) Edge16_12RL Edge16_12RR (by decide +kernel)
theorem Edge16_12 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_12 Phase16_13 = true := Rapid.split3 Phase16_12 Edge16_12L Edge16_12R (by decide +kernel)
#print axioms Edge16_12

end
end RectangleAudit.Double
