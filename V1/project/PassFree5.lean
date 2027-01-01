import Transition
import DataFree5
import DataFree6
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass5 : check 1 5 d5 d6 = true := by decide +kernel
#print axioms pass5
end Pack.Free
