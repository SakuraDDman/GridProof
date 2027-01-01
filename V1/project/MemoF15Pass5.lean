import MemoF15Spec
import MemoF15D5
import MemoF15D6
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H15
open Pack
noncomputable def query5 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 5 d5 d6 k d c
theorem step5_0 : chunk query5 0 = true := by decide +kernel
theorem step5_1 : chunk query5 1 = true := by decide +kernel
theorem step5_2 : chunk query5 2 = true := by decide +kernel
theorem step5_3 : chunk query5 3 = true := by decide +kernel
theorem step5_4 : chunk query5 4 = true := by decide +kernel
theorem step5_5 : chunk query5 5 = true := by decide +kernel
theorem step5_6 : chunk query5 6 = true := by decide +kernel
theorem step5_7 : chunk query5 7 = true := by decide +kernel
theorem step5_8 : chunk query5 8 = true := by decide +kernel
theorem step5_9 : chunk query5 9 = true := by decide +kernel
theorem step5_10 : chunk query5 10 = true := by decide +kernel
theorem step5_11 : chunk query5 11 = true := by decide +kernel
theorem step5_12 : chunk query5 12 = true := by decide +kernel
theorem step5_13 : chunk query5 13 = true := by decide +kernel
theorem step5_14 : chunk query5 14 = true := by decide +kernel
theorem step5_15 : chunk query5 15 = true := by decide +kernel
theorem step5_16 : chunk query5 16 = true := by decide +kernel
theorem step5_17 : chunk query5 17 = true := by decide +kernel
theorem step5_18 : chunk query5 18 = true := by decide +kernel
theorem step5_19 : chunk query5 19 = true := by decide +kernel
theorem step5_20 : chunk query5 20 = true := by decide +kernel
theorem step5_21 : chunk query5 21 = true := by decide +kernel
theorem step5_22 : chunk query5 22 = true := by decide +kernel
theorem step5_23 : chunk query5 23 = true := by decide +kernel
theorem step5_24 : chunk query5 24 = true := by decide +kernel
theorem step5_25 : chunk query5 25 = true := by decide +kernel
theorem step5_26 : chunk query5 26 = true := by decide +kernel
theorem step5_27 : chunk query5 27 = true := by decide +kernel
theorem step5_28 : chunk query5 28 = true := by decide +kernel
theorem step5_29 : chunk query5 29 = true := by decide +kernel
theorem step5_30 : chunk query5 30 = true := by decide +kernel
theorem step5_31 : chunk query5 31 = true := by decide +kernel
theorem step5_32 : chunk query5 32 = true := by decide +kernel
theorem step5_33 : chunk query5 33 = true := by decide +kernel
theorem step5_34 : chunk query5 34 = true := by decide +kernel
theorem step5_35 : chunk query5 35 = true := by decide +kernel
theorem pass5 : Pack.Fine.check P 5 d5 d6 = true :=
  byChunks query5 step5_0 step5_1 step5_2 step5_3 step5_4 step5_5 step5_6 step5_7 step5_8 step5_9 step5_10 step5_11 step5_12 step5_13 step5_14 step5_15 step5_16 step5_17 step5_18 step5_19 step5_20 step5_21 step5_22 step5_23 step5_24 step5_25 step5_26 step5_27 step5_28 step5_29 step5_30 step5_31 step5_32 step5_33 step5_34 step5_35
#print axioms pass5
end RectangleAudit.Fine.H15
