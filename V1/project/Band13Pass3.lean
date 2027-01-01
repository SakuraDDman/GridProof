import Band13
import Band13Data3
import Band13Data4
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass3 : check 3 d3 d4 = true := by decide +kernel
#print axioms pass3
end Pack.Band13
