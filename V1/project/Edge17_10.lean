import MemoTight
import Edge17_10Batch0
import MemoDB17
import Phase17_10
import Phase17_11
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
theorem Edge17_10 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_10 Phase17_11 = true := Rapid.split3 Phase17_10 Edge17_10Part0 Edge17_10Part1 (by decide +kernel)
#print axioms Edge17_10

end
end RectangleAudit.Double
