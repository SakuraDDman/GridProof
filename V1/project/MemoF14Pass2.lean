import MemoF14Spec
import MemoF14D2
import MemoF14D3
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H14
open Pack
noncomputable def query2 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 2 d2 d3 k d c
theorem step2_0 : chunk query2 0 = true := by decide +kernel
theorem step2_1 : chunk query2 1 = true := by decide +kernel
theorem step2_2 : chunk query2 2 = true := by decide +kernel
theorem step2_3 : chunk query2 3 = true := by decide +kernel
theorem step2_4 : chunk query2 4 = true := by decide +kernel
theorem step2_5 : chunk query2 5 = true := by decide +kernel
theorem step2_6 : chunk query2 6 = true := by decide +kernel
theorem step2_7 : chunk query2 7 = true := by decide +kernel
theorem step2_8 : chunk query2 8 = true := by decide +kernel
theorem step2_9 : chunk query2 9 = true := by decide +kernel
theorem step2_10 : chunk query2 10 = true := by decide +kernel
theorem step2_11 : chunk query2 11 = true := by decide +kernel
theorem step2_12 : chunk query2 12 = true := by decide +kernel
theorem step2_13 : chunk query2 13 = true := by decide +kernel
theorem step2_14 : chunk query2 14 = true := by decide +kernel
theorem step2_15 : chunk query2 15 = true := by decide +kernel
theorem step2_16 : chunk query2 16 = true := by decide +kernel
theorem step2_17 : chunk query2 17 = true := by decide +kernel
theorem step2_18 : chunk query2 18 = true := by decide +kernel
theorem step2_19 : chunk query2 19 = true := by decide +kernel
theorem step2_20 : chunk query2 20 = true := by decide +kernel
theorem step2_21 : chunk query2 21 = true := by decide +kernel
theorem step2_22 : chunk query2 22 = true := by decide +kernel
theorem step2_23 : chunk query2 23 = true := by decide +kernel
theorem step2_24 : chunk query2 24 = true := by decide +kernel
theorem step2_25 : chunk query2 25 = true := by decide +kernel
theorem step2_26 : chunk query2 26 = true := by decide +kernel
theorem step2_27 : chunk query2 27 = true := by decide +kernel
theorem step2_28 : chunk query2 28 = true := by decide +kernel
theorem step2_29 : chunk query2 29 = true := by decide +kernel
theorem step2_30 : chunk query2 30 = true := by decide +kernel
theorem step2_31 : chunk query2 31 = true := by decide +kernel
theorem step2_32 : chunk query2 32 = true := by decide +kernel
theorem step2_33 : chunk query2 33 = true := by decide +kernel
theorem step2_34 : chunk query2 34 = true := by decide +kernel
theorem step2_35 : chunk query2 35 = true := by decide +kernel
theorem pass2 : Pack.Fine.check P 2 d2 d3 = true :=
  byChunks query2 step2_0 step2_1 step2_2 step2_3 step2_4 step2_5 step2_6 step2_7 step2_8 step2_9 step2_10 step2_11 step2_12 step2_13 step2_14 step2_15 step2_16 step2_17 step2_18 step2_19 step2_20 step2_21 step2_22 step2_23 step2_24 step2_25 step2_26 step2_27 step2_28 step2_29 step2_30 step2_31 step2_32 step2_33 step2_34 step2_35
#print axioms pass2
end RectangleAudit.Fine.H14
