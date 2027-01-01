import Marks
import Stencils
namespace Pack.Angle
def permitted (m l u r v : Nat) : Bool :=
  let b := cell u
  let g := need u
  let t := cell v
  let e := need v
  match m with
  | 0 => decide (b=t ∧ g+e=2-(b+l+r))
  | 1 => decide (g≤t ∧ e=2-(t+b+l))
  | 2 => decide (g≤t+r ∧ e=2-(t+b+l))
  | 3 => decide (g≤t+l ∧ e=2-(t+b+r))
  | _ => decide (g≤t+l ∧ e≤b)
def weight (m i v : Nat) :=
  if m=0 then (if i=8 then 68 else 85)*cell v
  else if m=4 then 0 else 85*cell v

def replace (x : Digits) (i v j : Nat) := if j=i then v else x j
def right (x : Digits) (i : Nat) := if i=8 then 0 else x (i+1)
def legal (m i : Nat) (x : Digits) (v : Nat) :=
  permitted m (cell (old i x)) (x i) (cell (right x i)) v = true

def leftHi (k i : Nat) := if i=0 then 0 else high i k
def rightHi (k i : Nat) := if i=8 then 0 else k / stride i % 6
def atOdd (k i : Nat) := k / stride i % 6
def moveOdd (k i v : Nat) := k - stride i * atOdd k i + stride i * v

def oddMask (m i u v : Nat) :=
  stamp (stride i) 36 fun t =>
    if permitted m (cell (t%6)) u (cell (t/6)) v then 65535 else 0

def verify (m i : Nat) (A B : Layer) (k : Nat) : Bool :=
  if i%2=0 then
    (List.range 6).all fun u => (List.range 6).all fun v =>
      if permitted m (cell (leftHi k i)) u (cell (rightHi k i)) v then
        Pack.compare 7776 (stripe (stride i) (1296/stride i))
          (word A k >>> (16*(stride i*u))) 0 (word B k >>> (16*(stride i*v))) (weight m i v)
      else true
  else
    (List.range 6).all fun v =>
      Pack.compare 7776 (oddMask m i (atOdd k i) v)
        (word A k) 0 (word B (moveOdd k i v)) (weight m i v)

theorem cost_bound (m i v : Nat) : weight m i v < 8192 := by
  have h : cell v ≤ 2 := by unfold cell; split <;> (try split) <;> omega
  unfold weight
  split <;> split <;> omega

set_option maxHeartbeats 4000000
theorem even {x : Digits} {i : Nat} (h : Valid x) (hi' : i < 9) (e : i%2=0) (v : Nat) :
    leftHi (hi x) i = old i x ∧ rightHi (hi x) i = right x i ∧
    active i x = x i ∧ hi (replace x i v) = hi x ∧
    lo (replace x i v) = inactive i x + stride i * v := by
  have := valid_digits h
  rcases nine hi' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> try omega
  all_goals simp [leftHi,rightHi,right,old,high,highPlace,hi,lo,replace,inactive,active,stride] <;> omega

theorem odd {x : Digits} {i : Nat} (h : Valid x) (hi' : i < 9) (e : i%2≠0) (v : Nat) :
    lo x / stride i % 36 % 6 = old i x ∧ lo x / stride i % 36 / 6 = right x i ∧
    atOdd (hi x) i = x i ∧ hi (replace x i v) = moveOdd (hi x) i v ∧
    lo (replace x i v) = lo x := by
  have := valid_digits h
  rcases nine hi' with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> try omega
  all_goals simp [right,old,moveOdd,atOdd,hi,lo,replace,stride] <;> omega

theorem sound {A B : Layer} {m i v : Nat} {x : Digits}
    (ok : (List.range 1296).all (verify m i A B) = true)
    (hx : Valid x) (hi' : i < 9) (hv : v < 6) (use : legal m i x v) :
    price A x ≤ price B (replace x i v) + weight m i v := by
  obtain ⟨hk,hl⟩ := limits hx
  have b := List.all_eq_true.mp ok _ (List.mem_range.mpr hk)
  unfold verify at b
  unfold legal at use
  by_cases e : i%2=0
  · rw [if_pos e] at b
    obtain ⟨l,r,t,k,q⟩ := even hx hi' e v
    obtain ⟨_,_,z,j,w,hj,hw,eq⟩ := align hx hi'
    rw [t] at z
    have b' := List.all_eq_true.mp b _ (List.mem_range.mpr (hx i hi'))
    have d := List.all_eq_true.mp b' _ (List.mem_range.mpr hv)
    simp only [l,r,use,if_true] at d
    have sel : field (stripe (stride i) (1296/stride i)) (inactive i x) = 65535 := by
      rw [eq]; exact stripe_on _ _ _ _ hj hw
    have a := read_le (by decide) (cost_bound m i v) (by omega : inactive i x < 7776) sel d
    simp only [small,field_down,Nat.add_zero] at a
    unfold price read small
    rw [k,q,z,Nat.add_comm (inactive i x),Nat.add_comm (inactive i x)]
    exact a
  rw [if_neg e] at b
  obtain ⟨l,r,t,k,q⟩ := odd hx hi' e v
  have d := List.all_eq_true.mp b _ (List.mem_range.mpr hv)
  have sel : field (oddMask m i (atOdd (hi x) i) v) (lo x) = 65535 := by
    have div := divides i hi'
    rw [if_neg e] at div
    unfold oddMask
    rw [stamp_at _ div hl,l,r,t,use,if_pos rfl]
    intro j hj
    split <;> decide
  have a := read_le (by decide) (cost_bound m i v) hl sel d
  unfold price
  rw [k,q]
  exact a
#print axioms sound
end Pack.Angle
