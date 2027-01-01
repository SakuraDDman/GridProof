import Transition
import DataVert0
import DataVert1
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Vert
theorem pass0 : check 17 0 d0 d1 = true := by decide +kernel
#print axioms pass0
end Pack.Vert
