import Transition
import DataFree9
import DataFree0
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass9 : checkCycle 1 d0 d9 = true := by decide +kernel
#print axioms pass9
end Pack.Free
