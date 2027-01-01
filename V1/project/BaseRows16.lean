import MemoFastBase
import Phase16_0
import MemoSeed16
import BaseRows16Part0
import BaseRows16Part1
import BaseRows16Part2
import BaseRows16Part3
import BaseRows16Part4
import BaseRows16Part5
import BaseRows16Part6
import BaseRows16Part7
import BaseRows16Part8
import BaseRows16Part9
import BaseRows16Part10
import BaseRows16Part11
import BaseRows16Part12
import BaseRows16Part13
import BaseRows16Part14
import BaseRows16Part15
namespace RectangleAudit.Double
noncomputable section
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
private theorem BaseRows16LLL : (lhsC (lhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (lhsC (lhsC (lhsC catalog17))) BaseRows16Part0 BaseRows16Part1 (by decide +kernel)
private theorem BaseRows16LLR : (rhsC (lhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (rhsC (lhsC (lhsC catalog17))) BaseRows16Part2 BaseRows16Part3 (by decide +kernel)
private theorem BaseRows16LL : (lhsC (lhsC catalog17)).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (lhsC (lhsC catalog17)) BaseRows16LLL BaseRows16LLR (by decide +kernel)
private theorem BaseRows16LRL : (lhsC (rhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (lhsC (rhsC (lhsC catalog17))) BaseRows16Part4 BaseRows16Part5 (by decide +kernel)
private theorem BaseRows16LRR : (rhsC (rhsC (lhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (rhsC (rhsC (lhsC catalog17))) BaseRows16Part6 BaseRows16Part7 (by decide +kernel)
private theorem BaseRows16LR : (rhsC (lhsC catalog17)).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (rhsC (lhsC catalog17)) BaseRows16LRL BaseRows16LRR (by decide +kernel)
private theorem BaseRows16L : (lhsC catalog17).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (lhsC catalog17) BaseRows16LL BaseRows16LR (by decide +kernel)
private theorem BaseRows16RLL : (lhsC (lhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (lhsC (lhsC (rhsC catalog17))) BaseRows16Part8 BaseRows16Part9 (by decide +kernel)
private theorem BaseRows16RLR : (rhsC (lhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (rhsC (lhsC (rhsC catalog17))) BaseRows16Part10 BaseRows16Part11 (by decide +kernel)
private theorem BaseRows16RL : (lhsC (rhsC catalog17)).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (lhsC (rhsC catalog17)) BaseRows16RLL BaseRows16RLR (by decide +kernel)
private theorem BaseRows16RRL : (lhsC (rhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (lhsC (rhsC (rhsC catalog17))) BaseRows16Part12 BaseRows16Part13 (by decide +kernel)
private theorem BaseRows16RRR : (rhsC (rhsC (rhsC catalog17))).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (rhsC (rhsC (rhsC catalog17))) BaseRows16Part14 BaseRows16Part15 (by decide +kernel)
private theorem BaseRows16RR : (rhsC (rhsC catalog17)).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (rhsC (rhsC catalog17)) BaseRows16RRL BaseRows16RRR (by decide +kernel)
private theorem BaseRows16R : (rhsC catalog17).all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 (rhsC catalog17) BaseRows16RL BaseRows16RR (by decide +kernel)
theorem BaseRows16 : catalog17.all (fun w => Rapid.cheapRow 16 12482 SeedBank16 Phase16_0 (seedState w)) = true := all3 catalog17 BaseRows16L BaseRows16R (by decide +kernel)
#print axioms BaseRows16

end
end RectangleAudit.Double
