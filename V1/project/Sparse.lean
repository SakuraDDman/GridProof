import VertNecessary
import Cheap
namespace RectangleAudit.Sparse
open StripGeneral.Rectangle Band Pack Transfer Cut
noncomputable section
structure Arc where
  x : Nat
  dst : Nat
  cost : Int
structure Node where
  s : State 9
  floor : Int
  b : Nat
  edges : List Arc
abbrev Graph := Nat → Node

def edgeTest (g : Graph) (n : Node) (x : Nat) (r : Digits) : Bool :=
  n.edges.any fun e =>
    let t := g e.dst
    decide (e.x = x ∧ e.dst < 326 ∧ CutData.tag t.s = tagOf r ∧
      t.floor ≤ n.floor + e.cost ∧ e.cost = 17*(D t.s + (x:Int)))

def safe (g : Graph) (i : Nat) :=
  let n := g i
  decide (n.b = (n.s.last 8).val) &&
    (List.range 3).all fun x =>
      search 17 Vert.layers x (1304 - n.floor).toNat (edgeTest g n x) 9 (enc n.s) 0

def Checked (g : Graph) := ∀ i < 326, safe g i = true

theorem advance {g : Graph} (ok : Checked g) {i x : Nat} (hi : i < 326) (hx : x < 3)
    {t : State 9} (h : adjacent (g i).s t) (hz : z (g i).s t ≤ x)
    (low : (g i).floor + 17*(D t + (x:Int)) + W t ≤ -43) :
    ∃ e ∈ (g i).edges, e.x = x ∧ e.dst < 326 ∧ (g e.dst).s = t ∧
      (g e.dst).floor ≤ (g i).floor + e.cost ∧ e.cost = 17*(D t + (x:Int)) := by
  have a := ok i hi
  simp only [safe,Bool.and_eq_true,List.all_eq_true] at a
  have pass := a.2 x (List.mem_range.mpr hx)
  have got := Transfer.covered (by decide : 17 ≤ 17) Vert.certified h hz pass (by
    have r := rest_full (g i).s t
    unfold W at low
    change price Vert.d9 (enc t) + _ ≤ _
    simp only [extra,if_neg (show x ≠ 3 by omega)]
    omega)
  simp only [edgeTest,List.any_eq_true,decide_eq_true_eq,tagOf_enc] at got
  obtain ⟨e,mem,ex,small,tag,b,c⟩ := got
  have eq := Label.tag_unique tag
  rw [eq] at c
  exact ⟨e,mem,ex,small,eq,b,c⟩

theorem digit {g : Graph} (ok : Checked g) {i : Nat} (hi : i<326) :
    (g i).b = ((g i).s.last 8).val := by
  have a := ok i hi
  simp only [safe,Bool.and_eq_true,decide_eq_true_eq] at a
  exact a.1
#print axioms advance
end
end RectangleAudit.Sparse

