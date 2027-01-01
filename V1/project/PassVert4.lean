import Transition
import DataVert4
import DataVert5
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Vert
theorem pass4 : check 17 4 d4 d5 = true := by decide +kernel
#print axioms pass4
end Pack.Vert
