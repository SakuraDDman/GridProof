import Transition
import DataVert5
import DataVert6
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Vert
theorem pass5 : check 17 5 d5 d6 = true := by decide +kernel
#print axioms pass5
end Pack.Vert
