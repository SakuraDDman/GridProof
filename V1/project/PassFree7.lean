import Transition
import DataFree7
import DataFree8
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass7 : check 1 7 d7 d8 = true := by decide +kernel
#print axioms pass7
end Pack.Free
