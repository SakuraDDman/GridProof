import MemoTight
import MemoDB16
import Phase16_7
import Phase16_8
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem Edge16_7Part0LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (lhsC (lhsC (lhsC Phase16_7)))) Edge16_7Part0LLL Edge16_7Part0LLR (by decide +kernel)
private theorem Edge16_7Part0LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (lhsC (lhsC (lhsC Phase16_7)))) Edge16_7Part0LRL Edge16_7Part0LRR (by decide +kernel)
private theorem Edge16_7Part0L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (lhsC (lhsC (lhsC Phase16_7))) Edge16_7Part0LL Edge16_7Part0LR (by decide +kernel)
private theorem Edge16_7Part0RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (rhsC (lhsC (lhsC Phase16_7)))) Edge16_7Part0RLL Edge16_7Part0RLR (by decide +kernel)
private theorem Edge16_7Part0RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part0RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (rhsC (lhsC (lhsC Phase16_7)))) Edge16_7Part0RRL Edge16_7Part0RRR (by decide +kernel)
private theorem Edge16_7Part0R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (rhsC (lhsC (lhsC Phase16_7))) Edge16_7Part0RL Edge16_7Part0RR (by decide +kernel)
theorem Edge16_7Part0 : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC Phase16_7)) Phase16_8 = true := Rapid.split3 (lhsC (lhsC Phase16_7)) Edge16_7Part0L Edge16_7Part0R (by decide +kernel)
#print axioms Edge16_7Part0

private theorem Edge16_7Part1LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (lhsC (rhsC (lhsC Phase16_7)))) Edge16_7Part1LLL Edge16_7Part1LLR (by decide +kernel)
private theorem Edge16_7Part1LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (lhsC (rhsC (lhsC Phase16_7)))) Edge16_7Part1LRL Edge16_7Part1LRR (by decide +kernel)
private theorem Edge16_7Part1L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (lhsC (rhsC (lhsC Phase16_7))) Edge16_7Part1LL Edge16_7Part1LR (by decide +kernel)
private theorem Edge16_7Part1RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (rhsC (rhsC (lhsC Phase16_7)))) Edge16_7Part1RLL Edge16_7Part1RLR (by decide +kernel)
private theorem Edge16_7Part1RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC (lhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part1RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (rhsC (rhsC (lhsC Phase16_7)))) Edge16_7Part1RRL Edge16_7Part1RRR (by decide +kernel)
private theorem Edge16_7Part1R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (rhsC (rhsC (lhsC Phase16_7))) Edge16_7Part1RL Edge16_7Part1RR (by decide +kernel)
theorem Edge16_7Part1 : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC Phase16_7)) Phase16_8 = true := Rapid.split3 (rhsC (lhsC Phase16_7)) Edge16_7Part1L Edge16_7Part1R (by decide +kernel)
#print axioms Edge16_7Part1

private theorem Edge16_7Part2LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (lhsC (lhsC (rhsC Phase16_7)))) Edge16_7Part2LLL Edge16_7Part2LLR (by decide +kernel)
private theorem Edge16_7Part2LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (lhsC (lhsC (rhsC Phase16_7)))) Edge16_7Part2LRL Edge16_7Part2LRR (by decide +kernel)
private theorem Edge16_7Part2L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (lhsC (lhsC (rhsC Phase16_7))) Edge16_7Part2LL Edge16_7Part2LR (by decide +kernel)
private theorem Edge16_7Part2RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (rhsC (lhsC (rhsC Phase16_7)))) Edge16_7Part2RLL Edge16_7Part2RLR (by decide +kernel)
private theorem Edge16_7Part2RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (lhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part2RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (rhsC (lhsC (rhsC Phase16_7)))) Edge16_7Part2RRL Edge16_7Part2RRR (by decide +kernel)
private theorem Edge16_7Part2R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (rhsC (lhsC (rhsC Phase16_7))) Edge16_7Part2RL Edge16_7Part2RR (by decide +kernel)
theorem Edge16_7Part2 : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC Phase16_7)) Phase16_8 = true := Rapid.split3 (lhsC (rhsC Phase16_7)) Edge16_7Part2L Edge16_7Part2R (by decide +kernel)
#print axioms Edge16_7Part2

private theorem Edge16_7Part3LLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (lhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3LLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (lhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3LL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (lhsC (rhsC (rhsC Phase16_7)))) Edge16_7Part3LLL Edge16_7Part3LLR (by decide +kernel)
private theorem Edge16_7Part3LRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (lhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3LRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (lhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3LR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (lhsC (rhsC (rhsC Phase16_7)))) Edge16_7Part3LRL Edge16_7Part3LRR (by decide +kernel)
private theorem Edge16_7Part3L : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (lhsC (rhsC (rhsC Phase16_7))) Edge16_7Part3LL Edge16_7Part3LR (by decide +kernel)
private theorem Edge16_7Part3RLL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (lhsC (rhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3RLR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (lhsC (rhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3RL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (lhsC (rhsC (rhsC (rhsC Phase16_7)))) Edge16_7Part3RLL Edge16_7Part3RLR (by decide +kernel)
private theorem Edge16_7Part3RRL : Rapid.pass Rapid.DB16.bank 16 12482 (lhsC (rhsC (rhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3RRR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC (rhsC Phase16_7))))) Phase16_8 = true := Rapid.tight_ok (by decide +kernel)
private theorem Edge16_7Part3RR : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC (rhsC Phase16_7)))) Phase16_8 = true := Rapid.split3 (rhsC (rhsC (rhsC (rhsC Phase16_7)))) Edge16_7Part3RRL Edge16_7Part3RRR (by decide +kernel)
private theorem Edge16_7Part3R : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC (rhsC Phase16_7))) Phase16_8 = true := Rapid.split3 (rhsC (rhsC (rhsC Phase16_7))) Edge16_7Part3RL Edge16_7Part3RR (by decide +kernel)
theorem Edge16_7Part3 : Rapid.pass Rapid.DB16.bank 16 12482 (rhsC (rhsC Phase16_7)) Phase16_8 = true := Rapid.split3 (rhsC (rhsC Phase16_7)) Edge16_7Part3L Edge16_7Part3R (by decide +kernel)
#print axioms Edge16_7Part3

end
end RectangleAudit.Double
