import Transition
import DataVert3
import DataVert4
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Vert
theorem pass3 : check 17 3 d3 d4 = true := by decide +kernel
#print axioms pass3
end Pack.Vert
