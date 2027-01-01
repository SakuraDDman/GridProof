import Transition
import DataClosed4
import DataClosed5
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass4 : check 15 4 d4 d5 = true := by decide +kernel
#print axioms pass4
end Pack.Closed
