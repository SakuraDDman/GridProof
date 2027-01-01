import MemoTight
import MemoDB17
import Phase17_20
import Phase17_21
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_20L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_20) Phase17_21 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_20R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_20) Phase17_21 = true := Rapid.tight_ok (by decide +kernel)
theorem Edge17_20 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_20 Phase17_21 = true := Rapid.split3 Phase17_20 Edge17_20L Edge17_20R (by decide +kernel)
#print axioms Edge17_20

end
end RectangleAudit.Double
