import InitialPair
namespace RectangleAudit.Double
open StripGeneral.Rectangle Band Pack Transfer
noncomputable section
def toll (s t : State 9) := book t + 72*(z s t:Int) - Weighted.V s
theorem toll_nn {s t : State 9} (h : adjacent s t) : 0 ≤ toll s t := by
  have a := Weighted.step _ _ h
  unfold Stationary.fine at a
  unfold toll book
  split at a <;> omega

def checkExits (s : State 9) (budget : Nat) (ok : Digits → Bool) :=
  Weighted.search Wide.layers (Wide.val (Wide.layers 9) (enc s)+4476+budget) ok 9 (enc s) 0

theorem exit_found {s t : State 9} {budget : Nat} {ok : Digits → Bool}
    (h : adjacent s t) (pass : checkExits s budget ok = true)
    (cheap : toll s t ≤ (budget:Int)) : ok (enc t) = true := by
  have e := Weighted.rest_all s t
  unfold toll book Weighted.V at cheap
  apply Weighted.sound Wide.certified h (by decide : 9≤9) 0
    (limit:=Wide.val (Wide.layers 9) (enc s)+4476+budget)
  · rw [Nat.sub_self,at_zero]
    exact pass
  omega

theorem exit_pair {m : Nat} {p q : Duo} {budget : Nat}
    (h : hop m p q) (cheap : toll p.1 q.1 + toll p.2 q.2 ≤ (budget:Int))
    {f g : Digits → Bool} (u : checkExits p.1 budget f = true)
    (v : checkExits p.2 budget g = true) :
    f (enc q.1) = true ∧ g (enc q.2) = true := by
  have a := toll_nn h.2.1
  have b := toll_nn h.2.2.1
  exact ⟨exit_found h.2.1 u (by omega),exit_found h.2.2.1 v (by omega)⟩
#print axioms exit_pair
end
end RectangleAudit.Double
