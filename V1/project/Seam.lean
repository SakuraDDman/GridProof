import Diagonal
import ByChunks
namespace Pack.Seam
open Angle
def ok (u v : Nat) := decide (cell u = min (2-need u) (need v) ∧
    cell v = min (2-need v) (need u))
def verify (i : Nat) (A B : Layer) (k : Nat) : Bool :=
  if i%2=0 then
    (List.range 6).all fun u => (List.range 6).all fun v =>
      if ok u v then
        Pack.compare 7776 (stripe (stride i) (1296/stride i))
          (word A k >>> (16*(stride i*u))) 0 (word B k >>> (16*(stride i*v))) 0
      else true
  else
    (List.range 6).all fun v =>
      if ok (atOdd k i) v then
        Pack.compare 7776 (fill 7776 65535) (word A k) 0 (word B (moveOdd k i v)) 0
      else true
def complementary (A B : Layer) (k : Nat) :=
  decide (withOffset 7776 (word A k) 0 + withOffset 7776 (word B k) 0 = fill 7776 8772)
theorem complement {A B : Layer} {x : Digits} (hx : Valid x)
    (pass : (List.range 1296).all (complementary A B) = true) :
    price A x + price B x = 8772 := by
  obtain ⟨hk,hl⟩ := limits hx
  have z := of_decide_eq_true (List.all_eq_true.mp pass _ (List.mem_range.mpr hk))
  have e := congrArg (fun w => field w (lo x)) z

  rw [field_add,value_offset _ _ _ _ (by decide) hl,value_offset _ _ _ _ (by decide) hl,
      field_fill _ _ _ (by decide) hl] at e
  · exact e
  intro j hj
  rw [value_offset _ _ _ _ (by decide) (by omega),value_offset _ _ _ _ (by decide) (by omega)]
  have a (w : Nat) : small w j ≤ 8191 := Nat.and_le_right
  have := a (word A (hi x))
  have := a (word B (hi x))
  omega

theorem step {A B : Layer} {i v : Nat} {x : Digits}
    (pass : (List.range 1296).all (verify i A B) = true)
    (hx : Valid x) (hi' : i < 9) (hv : v < 6) (use : ok (x i) v = true) :
    price A x ≤ price B (replace x i v) := by
  obtain ⟨hk,hl⟩ := limits hx
  have b := List.all_eq_true.mp pass _ (List.mem_range.mpr hk)
  unfold verify at b
  by_cases e : i%2=0
  · rw [if_pos e] at b
    obtain ⟨_,_,t,k,q⟩ := even hx hi' e v
    obtain ⟨_,_,z,j,w,hj,hw,eq⟩ := align hx hi'
    rw [t] at z
    have b' := List.all_eq_true.mp b _ (List.mem_range.mpr (hx i hi'))
    have d := List.all_eq_true.mp b' _ (List.mem_range.mpr hv)
    rw [if_pos use] at d
    have sel : field (stripe (stride i) (1296/stride i)) (inactive i x) = 65535 := by
      rw [eq]; exact stripe_on _ _ _ _ hj hw
    have a := read_le (by decide) (by decide) (by omega : inactive i x < 7776) sel d
    simp only [small,field_down,Nat.add_zero] at a
    unfold price read small
    rw [k,q,z,Nat.add_comm (inactive i x),Nat.add_comm (inactive i x)]
    exact a
  rw [if_neg e] at b
  obtain ⟨_,_,t,k,q⟩ := odd hx hi' e v
  have d := List.all_eq_true.mp b _ (List.mem_range.mpr hv)
  rw [t,if_pos use] at d
  have a := read_le (by decide) (by decide) hl (field_fill _ 65535 _ (by decide) hl) d
  unfold price
  rw [k,q]
  exact a
#print axioms complement
#print axioms step
end Pack.Seam

