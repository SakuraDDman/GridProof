import TransferChain
import PassOrd0
import PassOrd1
import PassOrd2
import PassOrd3
import PassOrd4
import PassOrd5
import PassOrd6
import PassOrd7
import PassOrd8
import PassOrd9
namespace Pack.Ord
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
theorem certified : Chain 17 layers := by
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
theorem monotone {s t : State 9} (h : Band.adjacent s t) :
    potential layers s ≤ 17*(Band.D t + Band.z s t) + potential layers t :=
  bellman (by decide) certified pass9 h
#print axioms monotone
end Pack.Ord
