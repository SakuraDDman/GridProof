import Transition
import DataFree2
import DataFree3
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass2 : check 1 2 d2 d3 = true := by decide +kernel
#print axioms pass2
end Pack.Free
