import Transition
import DataFree0
import DataFree1
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass0 : check 1 0 d0 d1 = true := by decide +kernel
#print axioms pass0
end Pack.Free
