import Band13
import Band13Data5
import Band13Data6
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace Pack.Band13
theorem pass5 : check 5 d5 d6 = true := by decide +kernel
#print axioms pass5
end Pack.Band13
