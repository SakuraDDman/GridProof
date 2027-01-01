import Band13
import TransferChain
namespace Pack.Band13
theorem step {a c : Nat} {L R : Layer} {x : Digits} 
    (ha : a < 9) (ok : check a L R = true)
    (hx : Valid x) (hc : c < 3) (hc' : legal a x c) :
    val L x ≤ val R (update a x c) + pay a (x a) c := by
  obtain ⟨p,q,e,j,r,hj,hr,he⟩ := align hx ha
  obtain ⟨u,v⟩ := advance hx ha c
  have m : field (stripe (stride a) (1296/stride a)) (inactive a x) = 65535 := by
    rw [he]
    exact stripe_on _ _ _ _ hj hr
  have h : allowed a (hi x) (active a x) c := by
    unfold allowed
    rw [q]
    exact hc'
  have lo' : inactive a x < 7776 := Nat.lt_of_le_of_lt (Nat.sub_le _ _) (limits hx).2
  have d : active a x < 6 := hx _ (by omega)
  have le := one ha ok (limits hx).1 d hc h lo' m

  rw [q] at le
  unfold val
  rw [u,v,e]
  exact le


def initial (A B : Layer) (xs : List (Nat × Nat)) :=
  (List.range 1296).all fun k =>
    decide (word B k &&& fill 7776 16383 = word B k) &&
    below (plus (word B k) 4201) (plus (word A k) 0 + marks k xs)
theorem charged {L R : Layer} {xs : List (Nat × Nat)} {x : Digits} (hx : Valid x)
    (h : initial L R xs = true) :
    val R x + 4201 ≤ val L x + if (hi x,lo x) ∈ xs then 1 else 0 := by
  obtain ⟨b,c⟩ := limits hx
  have u := List.all_eq_true.mp h _ (List.mem_range.mpr b)
  simp only [Bool.and_eq_true,decide_eq_true_eq] at u
  have q (i : Nat) (hi' : i < 7776) :
      field (plus (word R (hi x)) 4201) i < 32768 := by
    rw [added (by decide) hi']
    have a := congrArg (fun z => field z i) u.1
    simp only [field_and,field_fill _ _ _ (by decide : 16383<65536) hi'] at a
    have r : field (word R (hi x)) i ≤ 16383 := a ▸ Nat.and_le_right
    have v : value (word R (hi x)) i ≤ field (word R (hi x)) i := Nat.and_le_left
    omega
  have le := below_sound c q u.2
  rw [field_add,added (by decide) c,added (by decide) c,field_marks,Nat.add_zero] at le
  · exact le
  intro j hj
  rw [added (by decide) (by omega),field_marks]
  have := bounded (word L (hi x)) j
  split <;> omega
end Pack.Band13
namespace RectangleAudit.Weighted13
open StripGeneral.Rectangle Band Pack Transfer
def Chain (M : Layers) := ∀ a, a<9 → Band13.check a (M a) (M (a+1)) = true
def rest (s t : State 9) : Nat → Nat
  | 0 => 0
  | n+1 =>
    let a := 8-n
    Band13.pay a (mixed s t a a) (value t.last a) + rest s t n
variable {n : Nat} {M : Layers} {s t : State 9}
theorem suffix (ch : Chain M) (h : adjacent s t) (hn : n ≤ 9) :
    Band13.val (M (9-n)) (mixed s t (9-n)) ≤ Band13.val (M 9) (enc t) + rest s t n := by
  induction n with
  | zero => simp [at_nine h,rest]
  | succ n ih =>
    have ha : 8-n < 9 := by omega
    have b := Band13.step ha (ch _ ha) (valid s t _) (vlt _ _) (compatible h ha)
    rw [push h ha,show 8-n+1 = 9-n by omega] at b
    have i := ih (by omega)
    rw [rest,show 9-(n+1) = 8-n by omega]
    omega
#print axioms Band13.charged
#print axioms suffix
end RectangleAudit.Weighted13

