import MemoFinePiece
import MemoF14End
import MemoF14Pass0
import MemoF14Pass1
import MemoF14Pass2
import MemoF14Pass3
import MemoF14Pass4
import MemoF14Pass5
import MemoF14Pass6
import MemoF14Pass7
import MemoF14Pass8
set_option Elab.async false
set_option maxRecDepth 30000
set_option maxHeartbeats 800000000
namespace RectangleAudit.Fine.H14
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section

def layers : Layers
  | 0 => d0
  | 1 => d1
  | 2 => d2
  | 3 => d3
  | 4 => d4
  | 5 => d5
  | 6 => d6
  | 7 => d7
  | 8 => d8
  | _ => d9
theorem certified : RectangleAudit.Fine.Chain P layers := by
  intro a ha
  rcases nine ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
  · exact pass0
  · exact pass1
  · exact pass2
  · exact pass3
  · exact pass4
  · exact pass5
  · exact pass6
  · exact pass7
  · exact pass8
theorem first : P.start + P.off + P.base ≤ Wide.val (layers 0) (enc origin) := by decide +kernel
def feeLine (k : Nat) :=
  below (Wide.plus (word d9 k) 0) (fill 7776 20000) &&
  below (Wide.plus (word d9 k) (P.base+P.fee)) (Wide.plus (word d0 k) 0 + marks k (tickets edges) * P.fee)
theorem feeLine0 : chunk feeLine 0 = true := by decide +kernel
theorem feeLine1 : chunk feeLine 1 = true := by decide +kernel
theorem feeLine2 : chunk feeLine 2 = true := by decide +kernel
theorem feeLine3 : chunk feeLine 3 = true := by decide +kernel
theorem feeLine4 : chunk feeLine 4 = true := by decide +kernel
theorem feeLine5 : chunk feeLine 5 = true := by decide +kernel
theorem feeLine6 : chunk feeLine 6 = true := by decide +kernel
theorem feeLine7 : chunk feeLine 7 = true := by decide +kernel
theorem feeLine8 : chunk feeLine 8 = true := by decide +kernel
theorem feeLine9 : chunk feeLine 9 = true := by decide +kernel
theorem feeLine10 : chunk feeLine 10 = true := by decide +kernel
theorem feeLine11 : chunk feeLine 11 = true := by decide +kernel
theorem feeLine12 : chunk feeLine 12 = true := by decide +kernel
theorem feeLine13 : chunk feeLine 13 = true := by decide +kernel
theorem feeLine14 : chunk feeLine 14 = true := by decide +kernel
theorem feeLine15 : chunk feeLine 15 = true := by decide +kernel
theorem feeLine16 : chunk feeLine 16 = true := by decide +kernel
theorem feeLine17 : chunk feeLine 17 = true := by decide +kernel
theorem feeLine18 : chunk feeLine 18 = true := by decide +kernel
theorem feeLine19 : chunk feeLine 19 = true := by decide +kernel
theorem feeLine20 : chunk feeLine 20 = true := by decide +kernel
theorem feeLine21 : chunk feeLine 21 = true := by decide +kernel
theorem feeLine22 : chunk feeLine 22 = true := by decide +kernel
theorem feeLine23 : chunk feeLine 23 = true := by decide +kernel
theorem feeLine24 : chunk feeLine 24 = true := by decide +kernel
theorem feeLine25 : chunk feeLine 25 = true := by decide +kernel
theorem feeLine26 : chunk feeLine 26 = true := by decide +kernel
theorem feeLine27 : chunk feeLine 27 = true := by decide +kernel
theorem feeLine28 : chunk feeLine 28 = true := by decide +kernel
theorem feeLine29 : chunk feeLine 29 = true := by decide +kernel
theorem feeLine30 : chunk feeLine 30 = true := by decide +kernel
theorem feeLine31 : chunk feeLine 31 = true := by decide +kernel
theorem feeLine32 : chunk feeLine 32 = true := by decide +kernel
theorem feeLine33 : chunk feeLine 33 = true := by decide +kernel
theorem feeLine34 : chunk feeLine 34 = true := by decide +kernel
theorem feeLine35 : chunk feeLine 35 = true := by decide +kernel
theorem fees : Pack.Fine.initial P (layers 0) (layers 9) (tickets edges) = true :=
  byChunks feeLine feeLine0 feeLine1 feeLine2 feeLine3 feeLine4 feeLine5 feeLine6 feeLine7 feeLine8 feeLine9 feeLine10 feeLine11 feeLine12 feeLine13 feeLine14 feeLine15 feeLine16 feeLine17 feeLine18 feeLine19 feeLine20 feeLine21 feeLine22 feeLine23 feeLine24 feeLine25 feeLine26 feeLine27 feeLine28 feeLine29 feeLine30 feeLine31 feeLine32 feeLine33 feeLine34 feeLine35
def testExit (p : Duo) := cheap P layers edges p.1
theorem exitCheck0 : ((edges.drop 0).take 12).all testExit = true := by decide +kernel
theorem exitCheck1 : ((edges.drop 12).take 12).all testExit = true := by decide +kernel
theorem exitCheck2 : ((edges.drop 24).take 12).all testExit = true := by decide +kernel
theorem exitCheck3 : ((edges.drop 36).take 12).all testExit = true := by decide +kernel
theorem exitCheck4 : ((edges.drop 48).take 12).all testExit = true := by decide +kernel
theorem exitCheck5 : ((edges.drop 60).take 12).all testExit = true := by decide +kernel
theorem exitCheck6 : ((edges.drop 72).take 12).all testExit = true := by decide +kernel
theorem exitCheck7 : ((edges.drop 84).take 12).all testExit = true := by decide +kernel
theorem exitCheck8 : ((edges.drop 96).take 12).all testExit = true := by decide +kernel
theorem exitCheck9 : ((edges.drop 108).take 12).all testExit = true := by decide +kernel
theorem exitCheck10 : ((edges.drop 120).take 12).all testExit = true := by decide +kernel
theorem exitCheck11 : ((edges.drop 132).take 12).all testExit = true := by decide +kernel
theorem exitCheckAll : edges.all testExit = true := by
  apply piece exitCheck0
  apply piece exitCheck1
  apply piece exitCheck2
  apply piece exitCheck3
  apply piece exitCheck4
  apply piece exitCheck5
  apply piece exitCheck6
  apply piece exitCheck7
  apply piece exitCheck8
  apply piece exitCheck9
  apply piece exitCheck10
  apply piece exitCheck11
  rfl

theorem valid : Validated P layers edges := ⟨certified,fees,exitCheckAll,first,boundary⟩
#print axioms valid
end
end RectangleAudit.Fine.H14
