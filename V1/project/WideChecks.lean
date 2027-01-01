import WideSearch
import WidePass0
import WidePass1
import WidePass2
import WidePass3
import WidePass4
import WidePass5
import WidePass6
import WidePass7
import WidePass8
namespace Pack.Wide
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
theorem certified : RectangleAudit.Weighted.Chain layers := by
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
end Pack.Wide

namespace RectangleAudit.Weighted
open StripGeneral.Rectangle Band Pack Transfer
noncomputable section
set_option maxHeartbeats 200000000
set_option maxRecDepth 30000
def exits (s : State 9) : Bool :=
  search Wide.layers (Wide.val (Wide.layers 9) (enc s)+4476)
    (authorized s) 9 (enc s) 0
theorem exceptions : Wide.initial (Wide.layers 0) (Wide.layers 9) sources = true := by decide +kernel
theorem covered_exits : CutData.selected.all (fun p => exits p.1) = true := by decide +kernel

#print axioms exceptions
#print axioms covered_exits
end
end RectangleAudit.Weighted
