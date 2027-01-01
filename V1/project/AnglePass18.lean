import Diagonal
import ByChunks
import DataAngle18
import DataAngle19
namespace Pack.Angle.Stage18
set_option maxHeartbeats 200000000
set_option maxRecDepth 30000
theorem c0 : chunk (verify 2 0 d18 d19) 0 = true := by decide +kernel
theorem c1 : chunk (verify 2 0 d18 d19) 1 = true := by decide +kernel
theorem c2 : chunk (verify 2 0 d18 d19) 2 = true := by decide +kernel
theorem c3 : chunk (verify 2 0 d18 d19) 3 = true := by decide +kernel
theorem c4 : chunk (verify 2 0 d18 d19) 4 = true := by decide +kernel
theorem c5 : chunk (verify 2 0 d18 d19) 5 = true := by decide +kernel
theorem c6 : chunk (verify 2 0 d18 d19) 6 = true := by decide +kernel
theorem c7 : chunk (verify 2 0 d18 d19) 7 = true := by decide +kernel
theorem c8 : chunk (verify 2 0 d18 d19) 8 = true := by decide +kernel
theorem c9 : chunk (verify 2 0 d18 d19) 9 = true := by decide +kernel
theorem c10 : chunk (verify 2 0 d18 d19) 10 = true := by decide +kernel
theorem c11 : chunk (verify 2 0 d18 d19) 11 = true := by decide +kernel
theorem c12 : chunk (verify 2 0 d18 d19) 12 = true := by decide +kernel
theorem c13 : chunk (verify 2 0 d18 d19) 13 = true := by decide +kernel
theorem c14 : chunk (verify 2 0 d18 d19) 14 = true := by decide +kernel
theorem c15 : chunk (verify 2 0 d18 d19) 15 = true := by decide +kernel
theorem c16 : chunk (verify 2 0 d18 d19) 16 = true := by decide +kernel
theorem c17 : chunk (verify 2 0 d18 d19) 17 = true := by decide +kernel
theorem c18 : chunk (verify 2 0 d18 d19) 18 = true := by decide +kernel
theorem c19 : chunk (verify 2 0 d18 d19) 19 = true := by decide +kernel
theorem c20 : chunk (verify 2 0 d18 d19) 20 = true := by decide +kernel
theorem c21 : chunk (verify 2 0 d18 d19) 21 = true := by decide +kernel
theorem c22 : chunk (verify 2 0 d18 d19) 22 = true := by decide +kernel
theorem c23 : chunk (verify 2 0 d18 d19) 23 = true := by decide +kernel
theorem c24 : chunk (verify 2 0 d18 d19) 24 = true := by decide +kernel
theorem c25 : chunk (verify 2 0 d18 d19) 25 = true := by decide +kernel
theorem c26 : chunk (verify 2 0 d18 d19) 26 = true := by decide +kernel
theorem c27 : chunk (verify 2 0 d18 d19) 27 = true := by decide +kernel
theorem c28 : chunk (verify 2 0 d18 d19) 28 = true := by decide +kernel
theorem c29 : chunk (verify 2 0 d18 d19) 29 = true := by decide +kernel
theorem c30 : chunk (verify 2 0 d18 d19) 30 = true := by decide +kernel
theorem c31 : chunk (verify 2 0 d18 d19) 31 = true := by decide +kernel
theorem c32 : chunk (verify 2 0 d18 d19) 32 = true := by decide +kernel
theorem c33 : chunk (verify 2 0 d18 d19) 33 = true := by decide +kernel
theorem c34 : chunk (verify 2 0 d18 d19) 34 = true := by decide +kernel
theorem c35 : chunk (verify 2 0 d18 d19) 35 = true := by decide +kernel
theorem valid : (List.range 1296).all (verify 2 0 d18 d19) = true := byChunks _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 c18 c19 c20 c21 c22 c23 c24 c25 c26 c27 c28 c29 c30 c31 c32 c33 c34 c35
#print axioms valid
end Pack.Angle.Stage18
