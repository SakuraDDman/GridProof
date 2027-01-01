import Transition
import DataFree1
import DataFree2
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass1 : check 1 1 d1 d2 = true := by decide +kernel
#print axioms pass1
end Pack.Free
