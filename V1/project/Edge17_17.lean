import MemoTight
import MemoDB17
import Phase17_17
import Phase17_18
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_17L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_17) Phase17_18 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_17R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_17) Phase17_18 = true := Rapid.tight_ok (by decide +kernel)
theorem Edge17_17 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_17 Phase17_18 = true := Rapid.split3 Phase17_17 Edge17_17L Edge17_17R (by decide +kernel)
#print axioms Edge17_17

end
end RectangleAudit.Double
