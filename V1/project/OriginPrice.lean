import DirectedRoot
namespace RectangleAudit.Double
open Finset StripGeneral.Rectangle Band Pack Transfer Weighted
noncomputable section
def origin : State 9 := ⟨blank _,fun _ => 0,fun _ => Nat.zero_le _⟩
theorem from_origin {s : State 9} (h : initial s) : adjacent origin s := by
  refine ⟨fun _ _ => Nat.zero_le _,?_⟩
  cases s with
  | mk a b v =>
    have e : b = cap a := funext h
    subst b
    rfl
set_option maxRecDepth 30000
set_option maxHeartbeats 4000000
theorem origin_price : 8954 ≤ Wide.val (Wide.layers 0) (enc origin) := by decide +kernel
theorem initial_book {s : State 9} (h : initial s) : 4478 ≤ book s := by
  have e := suffix Wide.certified (from_origin h) (by decide : 9 ≤ 9)
  rw [Nat.sub_self,at_zero] at e
  have p := origin_price
  have u := rest_all origin s
  rw [show z origin s = 0 by simp [z,origin]] at u
  unfold book Weighted.V
  omega
#print axioms initial_book
end
end RectangleAudit.Double

