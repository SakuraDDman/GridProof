import TransferChain
import PassClosed0
import PassClosed1
import PassClosed2
import PassClosed3
import PassClosed4
import PassClosed5
import PassClosed6
import PassClosed7
import PassClosed8
namespace Pack.Closed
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
theorem certified : Chain 15 layers := by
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
end Pack.Closed
