import Transition
import DataFree3
import DataFree4
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Free
theorem pass3 : check 1 3 d3 d4 = true := by decide +kernel
#print axioms pass3
end Pack.Free
