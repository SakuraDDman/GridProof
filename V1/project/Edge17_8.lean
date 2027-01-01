import MemoTight
import Edge17_8Batch0
import MemoDB17
import Phase17_8
import Phase17_9
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_8LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_8)) Phase17_9 = true := Rapid.split3 (lhsC (lhsC Phase17_8)) Edge17_8Part0 Edge17_8Part1 (by decide +kernel)
private theorem Edge17_8LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_8)) Phase17_9 = true := Rapid.split3 (rhsC (lhsC Phase17_8)) Edge17_8Part2 Edge17_8Part3 (by decide +kernel)
private theorem Edge17_8L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_8) Phase17_9 = true := Rapid.split3 (lhsC Phase17_8) Edge17_8LL Edge17_8LR (by decide +kernel)
private theorem Edge17_8RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_8)) Phase17_9 = true := Rapid.split3 (lhsC (rhsC Phase17_8)) Edge17_8Part4 Edge17_8Part5 (by decide +kernel)
private theorem Edge17_8RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_8)) Phase17_9 = true := Rapid.split3 (rhsC (rhsC Phase17_8)) Edge17_8Part6 Edge17_8Part7 (by decide +kernel)
private theorem Edge17_8R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_8) Phase17_9 = true := Rapid.split3 (rhsC Phase17_8) Edge17_8RL Edge17_8RR (by decide +kernel)
theorem Edge17_8 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_8 Phase17_9 = true := Rapid.split3 Phase17_8 Edge17_8L Edge17_8R (by decide +kernel)
#print axioms Edge17_8

end
end RectangleAudit.Double
