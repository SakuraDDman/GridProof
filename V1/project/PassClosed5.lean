import Transition
import DataClosed5
import DataClosed6
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass5 : check 15 5 d5 d6 = true := by decide +kernel
#print axioms pass5
end Pack.Closed
