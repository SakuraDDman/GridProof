import MemoTight
import Edge17_9Batch0
import MemoDB17
import Phase17_9
import Phase17_10
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_9L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_9) Phase17_10 = true := Rapid.split3 (lhsC Phase17_9) Edge17_9Part0 Edge17_9Part1 (by decide +kernel)
private theorem Edge17_9R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_9) Phase17_10 = true := Rapid.split3 (rhsC Phase17_9) Edge17_9Part2 Edge17_9Part3 (by decide +kernel)
theorem Edge17_9 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_9 Phase17_10 = true := Rapid.split3 Phase17_9 Edge17_9L Edge17_9R (by decide +kernel)
#print axioms Edge17_9

end
end RectangleAudit.Double
