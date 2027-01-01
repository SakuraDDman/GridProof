import MemoTight
import Edge17_7Batch0
import Edge17_7Batch1
import MemoDB17
import Phase17_7
import Phase17_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_7LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase17_7))) Edge17_7Part0 Edge17_7Part1 (by decide +kernel)
private theorem Edge17_7LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase17_7))) Edge17_7Part2 Edge17_7Part3 (by decide +kernel)
private theorem Edge17_7LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_7)) Phase17_8 = true := Rapid.split3 (lhsC (lhsC Phase17_7)) Edge17_7LLL Edge17_7LLR (by decide +kernel)
private theorem Edge17_7LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase17_7))) Edge17_7Part4 Edge17_7Part5 (by decide +kernel)
private theorem Edge17_7LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase17_7))) Edge17_7Part6 Edge17_7Part7 (by decide +kernel)
private theorem Edge17_7LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_7)) Phase17_8 = true := Rapid.split3 (rhsC (lhsC Phase17_7)) Edge17_7LRL Edge17_7LRR (by decide +kernel)
private theorem Edge17_7L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC Phase17_7) Phase17_8 = true := Rapid.split3 (lhsC Phase17_7) Edge17_7LL Edge17_7LR (by decide +kernel)
private theorem Edge17_7RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase17_7))) Edge17_7Part8 Edge17_7Part9 (by decide +kernel)
private theorem Edge17_7RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase17_7))) Edge17_7Part10 Edge17_7Part11 (by decide +kernel)
private theorem Edge17_7RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_7)) Phase17_8 = true := Rapid.split3 (lhsC (rhsC Phase17_7)) Edge17_7RLL Edge17_7RLR (by decide +kernel)
private theorem Edge17_7RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase17_7))) Edge17_7Part12 Edge17_7Part13 (by decide +kernel)
private theorem Edge17_7RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC Phase17_7))) Phase17_8 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase17_7))) Edge17_7Part14 Edge17_7Part15 (by decide +kernel)
private theorem Edge17_7RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_7)) Phase17_8 = true := Rapid.split3 (rhsC (rhsC Phase17_7)) Edge17_7RRL Edge17_7RRR (by decide +kernel)
private theorem Edge17_7R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC Phase17_7) Phase17_8 = true := Rapid.split3 (rhsC Phase17_7) Edge17_7RL Edge17_7RR (by decide +kernel)
theorem Edge17_7 : Rapid.pass Rapid.DB17.bank 17 12854 Phase17_7 Phase17_8 = true := Rapid.split3 Phase17_7 Edge17_7L Edge17_7R (by decide +kernel)
#print axioms Edge17_7

end
end RectangleAudit.Double
