import Transition
import DataVert8
import DataVert9
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Vert
theorem pass8 : check 17 8 d8 d9 = true := by decide +kernel
#print axioms pass8
end Pack.Vert
