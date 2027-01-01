import Transition
import DataVert2
import DataVert3
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Vert
theorem pass2 : check 17 2 d2 d3 = true := by decide +kernel
#print axioms pass2
end Pack.Vert
