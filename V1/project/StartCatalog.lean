import OriginPrice
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Pack Transfer
noncomputable section
inductive Catalog where
  | nil
  | node (key word : Nat) (left right : Catalog)
def Catalog.lookup (key : Nat) : Catalog → Option Nat
  | .nil => none
  | .node k w a b => if key = k then some w else if key<k then a.lookup key else b.lookup key
def seedState (w : Nat) := stateOf (blank 9) (CutData.word w)
def accepts (d : Catalog) (v : Digits) :=
  let k := tagOf v
  match d.lookup k with
  | none => false
  | some w => CutData.tag (seedState w) == k
def checkStarts (d : Catalog) (c : Nat) :=
  Weighted.search Wide.layers (c+4476) (accepts d) 9 (enc origin) 0

theorem start_found {d : Catalog} {c : Nat} (pass : checkStarts d c = true)
    {s : State 9} (h : initial s) (u : book s ≤ (c:Int)) :
    ∃ w, d.lookup (CutData.tag s) = some w ∧ seedState w = s := by
  have e := Weighted.rest_all origin s
  rw [show z origin s = 0 by simp [z,origin]] at e
  unfold book Weighted.V at u
  have a := Weighted.sound Wide.certified (from_origin h) (by decide : 9≤9) 0
    (by rw [Nat.sub_self,at_zero]; exact pass :
      Weighted.search Wide.layers (c+4476) (accepts d) 9 (mixed origin s (9-9)) 0 = true)
    (by omega)
  simp only [accepts,tagOf_enc] at a
  split at a
  · exact Bool.noConfusion a
  next w hw =>
    exact ⟨w,hw,Label.tag_unique (beq_iff_eq.mp a)⟩
#print axioms start_found
end
end RectangleAudit.Double

