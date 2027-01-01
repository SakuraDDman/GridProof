import MemoF15Spec
import MemoF15D6
import MemoF15D7
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H15
open Pack
noncomputable def query6 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 6 d6 d7 k d c
theorem step6_0 : chunk query6 0 = true := by decide +kernel
theorem step6_1 : chunk query6 1 = true := by decide +kernel
theorem step6_2 : chunk query6 2 = true := by decide +kernel
theorem step6_3 : chunk query6 3 = true := by decide +kernel
theorem step6_4 : chunk query6 4 = true := by decide +kernel
theorem step6_5 : chunk query6 5 = true := by decide +kernel
theorem step6_6 : chunk query6 6 = true := by decide +kernel
theorem step6_7 : chunk query6 7 = true := by decide +kernel
theorem step6_8 : chunk query6 8 = true := by decide +kernel
theorem step6_9 : chunk query6 9 = true := by decide +kernel
theorem step6_10 : chunk query6 10 = true := by decide +kernel
theorem step6_11 : chunk query6 11 = true := by decide +kernel
theorem step6_12 : chunk query6 12 = true := by decide +kernel
theorem step6_13 : chunk query6 13 = true := by decide +kernel
theorem step6_14 : chunk query6 14 = true := by decide +kernel
theorem step6_15 : chunk query6 15 = true := by decide +kernel
theorem step6_16 : chunk query6 16 = true := by decide +kernel
theorem step6_17 : chunk query6 17 = true := by decide +kernel
theorem step6_18 : chunk query6 18 = true := by decide +kernel
theorem step6_19 : chunk query6 19 = true := by decide +kernel
theorem step6_20 : chunk query6 20 = true := by decide +kernel
theorem step6_21 : chunk query6 21 = true := by decide +kernel
theorem step6_22 : chunk query6 22 = true := by decide +kernel
theorem step6_23 : chunk query6 23 = true := by decide +kernel
theorem step6_24 : chunk query6 24 = true := by decide +kernel
theorem step6_25 : chunk query6 25 = true := by decide +kernel
theorem step6_26 : chunk query6 26 = true := by decide +kernel
theorem step6_27 : chunk query6 27 = true := by decide +kernel
theorem step6_28 : chunk query6 28 = true := by decide +kernel
theorem step6_29 : chunk query6 29 = true := by decide +kernel
theorem step6_30 : chunk query6 30 = true := by decide +kernel
theorem step6_31 : chunk query6 31 = true := by decide +kernel
theorem step6_32 : chunk query6 32 = true := by decide +kernel
theorem step6_33 : chunk query6 33 = true := by decide +kernel
theorem step6_34 : chunk query6 34 = true := by decide +kernel
theorem step6_35 : chunk query6 35 = true := by decide +kernel
theorem pass6 : Pack.Fine.check P 6 d6 d7 = true :=
  byChunks query6 step6_0 step6_1 step6_2 step6_3 step6_4 step6_5 step6_6 step6_7 step6_8 step6_9 step6_10 step6_11 step6_12 step6_13 step6_14 step6_15 step6_16 step6_17 step6_18 step6_19 step6_20 step6_21 step6_22 step6_23 step6_24 step6_25 step6_26 step6_27 step6_28 step6_29 step6_30 step6_31 step6_32 step6_33 step6_34 step6_35
#print axioms pass6
end RectangleAudit.Fine.H15
