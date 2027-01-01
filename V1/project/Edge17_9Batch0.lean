import MemoTight
import MemoDB17
import Phase17_9
import Phase17_10
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge17_9Part0LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (lhsC (lhsC (lhsC Phase17_9)))) Edge17_9Part0LLL Edge17_9Part0LLR (by decide +kernel)
private theorem Edge17_9Part0LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (lhsC (lhsC (lhsC Phase17_9)))) Edge17_9Part0LRL Edge17_9Part0LRR (by decide +kernel)
private theorem Edge17_9Part0L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase17_9))) Edge17_9Part0LL Edge17_9Part0LR (by decide +kernel)
private theorem Edge17_9Part0RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (rhsC (lhsC (lhsC Phase17_9)))) Edge17_9Part0RLL Edge17_9Part0RLR (by decide +kernel)
private theorem Edge17_9Part0RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (lhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part0RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (rhsC (lhsC (lhsC Phase17_9)))) Edge17_9Part0RRL Edge17_9Part0RRR (by decide +kernel)
private theorem Edge17_9Part0R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase17_9))) Edge17_9Part0RL Edge17_9Part0RR (by decide +kernel)
theorem Edge17_9Part0 : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC Phase17_9)) Phase17_10 = true := Rapid.split3 (lhsC (lhsC Phase17_9)) Edge17_9Part0L Edge17_9Part0R (by decide +kernel)
#print axioms Edge17_9Part0

private theorem Edge17_9Part1LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (lhsC (rhsC (lhsC Phase17_9)))) Edge17_9Part1LLL Edge17_9Part1LLR (by decide +kernel)
private theorem Edge17_9Part1LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (lhsC (rhsC (lhsC Phase17_9)))) Edge17_9Part1LRL Edge17_9Part1LRR (by decide +kernel)
private theorem Edge17_9Part1L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase17_9))) Edge17_9Part1LL Edge17_9Part1LR (by decide +kernel)
private theorem Edge17_9Part1RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (rhsC (rhsC (lhsC Phase17_9)))) Edge17_9Part1RLL Edge17_9Part1RLR (by decide +kernel)
private theorem Edge17_9Part1RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (rhsC (lhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part1RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (lhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (rhsC (rhsC (lhsC Phase17_9)))) Edge17_9Part1RRL Edge17_9Part1RRR (by decide +kernel)
private theorem Edge17_9Part1R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase17_9))) Edge17_9Part1RL Edge17_9Part1RR (by decide +kernel)
theorem Edge17_9Part1 : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC Phase17_9)) Phase17_10 = true := Rapid.split3 (rhsC (lhsC Phase17_9)) Edge17_9Part1L Edge17_9Part1R (by decide +kernel)
#print axioms Edge17_9Part1

private theorem Edge17_9Part2LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (lhsC (lhsC (rhsC Phase17_9)))) Edge17_9Part2LLL Edge17_9Part2LLR (by decide +kernel)
private theorem Edge17_9Part2LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (lhsC (lhsC (rhsC Phase17_9)))) Edge17_9Part2LRL Edge17_9Part2LRR (by decide +kernel)
private theorem Edge17_9Part2L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase17_9))) Edge17_9Part2LL Edge17_9Part2LR (by decide +kernel)
private theorem Edge17_9Part2RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (rhsC (lhsC (rhsC Phase17_9)))) Edge17_9Part2RLL Edge17_9Part2RLR (by decide +kernel)
private theorem Edge17_9Part2RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (lhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part2RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (rhsC (lhsC (rhsC Phase17_9)))) Edge17_9Part2RRL Edge17_9Part2RRR (by decide +kernel)
private theorem Edge17_9Part2R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase17_9))) Edge17_9Part2RL Edge17_9Part2RR (by decide +kernel)
theorem Edge17_9Part2 : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC Phase17_9)) Phase17_10 = true := Rapid.split3 (lhsC (rhsC Phase17_9)) Edge17_9Part2L Edge17_9Part2R (by decide +kernel)
#print axioms Edge17_9Part2

private theorem Edge17_9Part3LLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (lhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3LLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (lhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3LL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (lhsC (rhsC (rhsC Phase17_9)))) Edge17_9Part3LLL Edge17_9Part3LLR (by decide +kernel)
private theorem Edge17_9Part3LRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (lhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3LRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (lhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3LR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (lhsC (rhsC (rhsC Phase17_9)))) Edge17_9Part3LRL Edge17_9Part3LRR (by decide +kernel)
private theorem Edge17_9Part3L : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase17_9))) Edge17_9Part3LL Edge17_9Part3LR (by decide +kernel)
private theorem Edge17_9Part3RLL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (lhsC (rhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3RLR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (lhsC (rhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3RL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (lhsC (rhsC (rhsC (rhsC Phase17_9)))) Edge17_9Part3RLL Edge17_9Part3RLR (by decide +kernel)
private theorem Edge17_9Part3RRL : Rapid.pass Rapid.DB17.bank 17 12854 (lhsC (rhsC (rhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3RRR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (rhsC (rhsC Phase17_9))))) Phase17_10 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge17_9Part3RR : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC (rhsC Phase17_9)))) Phase17_10 = true := Rapid.split3 (rhsC (rhsC (rhsC (rhsC Phase17_9)))) Edge17_9Part3RRL Edge17_9Part3RRR (by decide +kernel)
private theorem Edge17_9Part3R : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC (rhsC Phase17_9))) Phase17_10 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase17_9))) Edge17_9Part3RL Edge17_9Part3RR (by decide +kernel)
theorem Edge17_9Part3 : Rapid.pass Rapid.DB17.bank 17 12854 (rhsC (rhsC Phase17_9)) Phase17_10 = true := Rapid.split3 (rhsC (rhsC Phase17_9)) Edge17_9Part3L Edge17_9Part3R (by decide +kernel)
#print axioms Edge17_9Part3

end
end RectangleAudit.Double
