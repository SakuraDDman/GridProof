import MemoTight
import MemoDB16
import Phase16_13
import Phase16_14
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem Edge16_13 : Rapid.pass Rapid.DB16.bank 16 12482 Phase16_13 Phase16_14 = true := Rapid.tight_ok (by decide +kernel)
#print axioms Edge16_13

end
end RectangleAudit.Double
