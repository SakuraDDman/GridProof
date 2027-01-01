import Transition
import DataFree6
import DataFree7
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass6 : check 1 6 d6 d7 = true := by decide +kernel
#print axioms pass6
end Pack.Free
