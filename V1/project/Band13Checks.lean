import Band13Search
import Band13Pass0
import Band13Pass1
import Band13Pass2
import Band13Pass3
import Band13Pass4
import Band13Pass5
import Band13Pass6
import Band13Pass7
import Band13Pass8
namespace Pack.Band13
open RectangleAudit RectangleAudit.Transfer StripGeneral.Rectangle
noncomputable def layers : Layers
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
theorem certified : RectangleAudit.Weighted13.Chain layers := by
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
#print axioms certified
end Pack.Band13

namespace RectangleAudit.Weighted13
open StripGeneral.Rectangle Band Pack Transfer
noncomputable section
set_option maxHeartbeats 200000000
set_option maxRecDepth 30000
def exits (s : State 9) : Bool :=
  search Band13.layers (Band13.val (Band13.layers 9) (enc s)+4200)
    (authorized s) 9 (enc s) 0
theorem exceptions : Band13.initial (Band13.layers 0) (Band13.layers 9) sources = true := by decide +kernel
theorem covered_exits : CutData.selected.all (fun p => exits p.1) = true := by decide +kernel

#print axioms exceptions
#print axioms covered_exits
end
end RectangleAudit.Weighted13

