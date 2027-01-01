import Cheap
import OrdChain
import Guard

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Pack

def tagOf (r : Digits) : Nat :=
  (List.ofFn fun i : Fin 9 => cell (r i.val) * 3 + need (r i.val)).foldl
    (fun k d => 9*k+d) 0

theorem tagOf_enc (s : State 9) : tagOf (enc s) = CutData.tag s := by
  simp [tagOf,CutData.tag,value,req]

def known (r : Digits) := (Label.fetch (tagOf r)).isSome

noncomputable def ask (e : Label.Entry) (x : Nat) :=
  let b := ((EarlyScan.lookup e.id).info x).1
  if b < 0 then true
  else search 17 Ord.layers x (e.p + 323 + b + 1024).toNat known 9 (enc e.s) 0

noncomputable def ensure (e : Label.Entry) : Bool :=
  decide (potential Ord.layers e.s = e.p) && (List.range 3).all (ask e)

set_option maxHeartbeats 500000000
set_option maxRecDepth 40000

theorem checked : Label.dictionary.all ensure = true := by decide +kernel

#print axioms checked
#print axioms tagOf_enc
end RectangleAudit.Transfer

