import Transition
import DataFree8
import DataFree9
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass8 : check 1 8 d8 d9 = true := by decide +kernel
#print axioms pass8
end Pack.Free
