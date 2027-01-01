import WideStep
import ClosedDone
namespace RectangleAudit.Weighted
open StripGeneral.Rectangle Band Pack Transfer
def search (M : Layers) (limit : Nat) (ok : Digits → Bool) :
    Nat → Digits → Nat → Bool
  | 0, r, spent => if limit < Wide.val (M 9) r + spent then true else ok r
  | n+1, r, spent =>
    let a := 8-n
    if limit < Wide.val (M a) r + spent then true
    else (List.range 3).all fun c =>
      if a = 8 ∨ need (r a) ≤ c then
        search M limit ok n (update a r c) (spent + Wide.pay a (r a) c)
      else true
variable {n limit : Nat} {M : Layers} {s t : State 9} {ok : Digits → Bool}

theorem sound (ch : Chain M) (h : adjacent s t) (hn : n≤9) (spent : Nat)
    (accept : search M limit ok n (mixed s t (9-n)) spent = true)
    (low : Wide.val (M 9) (enc t) + spent + rest s t n ≤ limit) :
    ok (enc t) = true := by
  induction n generalizing spent with
  | zero =>
    have le : Wide.val (M 9) (enc t) + spent ≤ limit := by omega
    simp only [search,Nat.sub_zero,at_nine h,if_neg (Nat.not_lt_of_ge le)] at accept
    exact accept
  | succ n ih =>
    have ha : 8-n < 9 := by omega
    have e := suffix ch h hn
    have cheap : ¬ limit < Wide.val (M (8-n)) (mixed s t (8-n)) + spent := by
      rw [show 9-(n+1)=8-n by omega] at e
      omega
    rw [show 9-(n+1)=8-n by omega,search] at accept

    rw [if_neg cheap] at accept
    have q := List.all_eq_true.mp accept _ (List.mem_range.mpr (vlt t.last (8-n)))
    have l := compatible h ha
    unfold legal at l
    rw [if_pos l,push h ha,show 8-n+1=9-n by omega] at q
    refine ih (by omega) _ q ?_
    rw [rest] at low
    omega
#print axioms sound
end RectangleAudit.Weighted

