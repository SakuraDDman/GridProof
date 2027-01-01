import MemoF16Spec
import MemoF16D1
import MemoF16D2
import ByChunks
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H16
open Pack
noncomputable def query1 (k : Nat) := (List.range 6).all fun d => (List.range 3).all fun c =>
  Pack.Fine.localOK P 1 d1 d2 k d c
theorem step1_0 : chunk query1 0 = true := by decide +kernel
theorem step1_1 : chunk query1 1 = true := by decide +kernel
theorem step1_2 : chunk query1 2 = true := by decide +kernel
theorem step1_3 : chunk query1 3 = true := by decide +kernel
theorem step1_4 : chunk query1 4 = true := by decide +kernel
theorem step1_5 : chunk query1 5 = true := by decide +kernel
theorem step1_6 : chunk query1 6 = true := by decide +kernel
theorem step1_7 : chunk query1 7 = true := by decide +kernel
theorem step1_8 : chunk query1 8 = true := by decide +kernel
theorem step1_9 : chunk query1 9 = true := by decide +kernel
theorem step1_10 : chunk query1 10 = true := by decide +kernel
theorem step1_11 : chunk query1 11 = true := by decide +kernel
theorem step1_12 : chunk query1 12 = true := by decide +kernel
theorem step1_13 : chunk query1 13 = true := by decide +kernel
theorem step1_14 : chunk query1 14 = true := by decide +kernel
theorem step1_15 : chunk query1 15 = true := by decide +kernel
theorem step1_16 : chunk query1 16 = true := by decide +kernel
theorem step1_17 : chunk query1 17 = true := by decide +kernel
theorem step1_18 : chunk query1 18 = true := by decide +kernel
theorem step1_19 : chunk query1 19 = true := by decide +kernel
theorem step1_20 : chunk query1 20 = true := by decide +kernel
theorem step1_21 : chunk query1 21 = true := by decide +kernel
theorem step1_22 : chunk query1 22 = true := by decide +kernel
theorem step1_23 : chunk query1 23 = true := by decide +kernel
theorem step1_24 : chunk query1 24 = true := by decide +kernel
theorem step1_25 : chunk query1 25 = true := by decide +kernel
theorem step1_26 : chunk query1 26 = true := by decide +kernel
theorem step1_27 : chunk query1 27 = true := by decide +kernel
theorem step1_28 : chunk query1 28 = true := by decide +kernel
theorem step1_29 : chunk query1 29 = true := by decide +kernel
theorem step1_30 : chunk query1 30 = true := by decide +kernel
theorem step1_31 : chunk query1 31 = true := by decide +kernel
theorem step1_32 : chunk query1 32 = true := by decide +kernel
theorem step1_33 : chunk query1 33 = true := by decide +kernel
theorem step1_34 : chunk query1 34 = true := by decide +kernel
theorem step1_35 : chunk query1 35 = true := by decide +kernel
theorem pass1 : Pack.Fine.check P 1 d1 d2 = true :=
  byChunks query1 step1_0 step1_1 step1_2 step1_3 step1_4 step1_5 step1_6 step1_7 step1_8 step1_9 step1_10 step1_11 step1_12 step1_13 step1_14 step1_15 step1_16 step1_17 step1_18 step1_19 step1_20 step1_21 step1_22 step1_23 step1_24 step1_25 step1_26 step1_27 step1_28 step1_29 step1_30 step1_31 step1_32 step1_33 step1_34 step1_35
#print axioms pass1
end RectangleAudit.Fine.H16
