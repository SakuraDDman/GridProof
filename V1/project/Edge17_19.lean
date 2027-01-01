import MemoTight
import MemoDB17
import Phase17_19
import Phase17_20
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_19L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_19) Phase17_20 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_19R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_19) Phase17_20 = true := Rapid.tight_ok (by decide +kernel)
theorem Edge17_19 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_19 Phase17_20 = true := Rapid.split3 Phase17_19 Edge17_19L Edge17_19R (by decide +kernel)
#print axioms Edge17_19

end
end RectangleAudit.Double
