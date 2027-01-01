import Diagonal
import ByChunks
import DataAngle32
import DataAngle33
namespace Pack.Angle.Stage32
set_option maxHeartbeats 200000000
set_option maxRecDepth 30000
theorem c0 : chunk (verify 2 4 d32 d33) 0 = true := by decide +kernel
theorem c1 : chunk (verify 2 4 d32 d33) 1 = true := by decide +kernel
theorem c2 : chunk (verify 2 4 d32 d33) 2 = true := by decide +kernel
theorem c3 : chunk (verify 2 4 d32 d33) 3 = true := by decide +kernel
theorem c4 : chunk (verify 2 4 d32 d33) 4 = true := by decide +kernel
theorem c5 : chunk (verify 2 4 d32 d33) 5 = true := by decide +kernel
theorem c6 : chunk (verify 2 4 d32 d33) 6 = true := by decide +kernel
theorem c7 : chunk (verify 2 4 d32 d33) 7 = true := by decide +kernel
theorem c8 : chunk (verify 2 4 d32 d33) 8 = true := by decide +kernel
theorem c9 : chunk (verify 2 4 d32 d33) 9 = true := by decide +kernel
theorem c10 : chunk (verify 2 4 d32 d33) 10 = true := by decide +kernel
theorem c11 : chunk (verify 2 4 d32 d33) 11 = true := by decide +kernel
theorem c12 : chunk (verify 2 4 d32 d33) 12 = true := by decide +kernel
theorem c13 : chunk (verify 2 4 d32 d33) 13 = true := by decide +kernel
theorem c14 : chunk (verify 2 4 d32 d33) 14 = true := by decide +kernel
theorem c15 : chunk (verify 2 4 d32 d33) 15 = true := by decide +kernel
theorem c16 : chunk (verify 2 4 d32 d33) 16 = true := by decide +kernel
theorem c17 : chunk (verify 2 4 d32 d33) 17 = true := by decide +kernel
theorem c18 : chunk (verify 2 4 d32 d33) 18 = true := by decide +kernel
theorem c19 : chunk (verify 2 4 d32 d33) 19 = true := by decide +kernel
theorem c20 : chunk (verify 2 4 d32 d33) 20 = true := by decide +kernel
theorem c21 : chunk (verify 2 4 d32 d33) 21 = true := by decide +kernel
theorem c22 : chunk (verify 2 4 d32 d33) 22 = true := by decide +kernel
theorem c23 : chunk (verify 2 4 d32 d33) 23 = true := by decide +kernel
theorem c24 : chunk (verify 2 4 d32 d33) 24 = true := by decide +kernel
theorem c25 : chunk (verify 2 4 d32 d33) 25 = true := by decide +kernel
theorem c26 : chunk (verify 2 4 d32 d33) 26 = true := by decide +kernel
theorem c27 : chunk (verify 2 4 d32 d33) 27 = true := by decide +kernel
theorem c28 : chunk (verify 2 4 d32 d33) 28 = true := by decide +kernel
theorem c29 : chunk (verify 2 4 d32 d33) 29 = true := by decide +kernel
theorem c30 : chunk (verify 2 4 d32 d33) 30 = true := by decide +kernel
theorem c31 : chunk (verify 2 4 d32 d33) 31 = true := by decide +kernel
theorem c32 : chunk (verify 2 4 d32 d33) 32 = true := by decide +kernel
theorem c33 : chunk (verify 2 4 d32 d33) 33 = true := by decide +kernel
theorem c34 : chunk (verify 2 4 d32 d33) 34 = true := by decide +kernel
theorem c35 : chunk (verify 2 4 d32 d33) 35 = true := by decide +kernel
theorem valid : (List.range 1296).all (verify 2 4 d32 d33) = true := byChunks _ c0 c1 c2 c3 c4 c5 c6 c7 c8 c9 c10 c11 c12 c13 c14 c15 c16 c17 c18 c19 c20 c21 c22 c23 c24 c25 c26 c27 c28 c29 c30 c31 c32 c33 c34 c35
#print axioms valid
end Pack.Angle.Stage32
