import Band13
import Band13Data2
import Band13Data3
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass2 : check 2 d2 d3 = true := by decide +kernel
#print axioms pass2
end Pack.Band13
