import Transition
import DataClosed8
import DataClosed9
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Closed
theorem pass8 : check 15 8 d8 d9 = true := by decide +kernel
#print axioms pass8
end Pack.Closed
