import Transition
namespace Pack
abbrev Digits := Nat → Nat
def Valid (x : Digits) := ∀ i, i < 9 → x i < 6
def lo (x : Digits) := x 0 + 6*x 2 + 36*x 4 + 216*x 6 + 1296*x 8
def hi (x : Digits) := x 1 + 6*x 3 + 36*x 5 + 216*x 7
def price (L : Layer) (x : Digits) := read L (hi x) (lo x)

def old (a : Nat) (x : Digits) := if a = 0 then 0 else x (a-1)
def update (a : Nat) (x : Digits) (c i : Nat) :=
  if i+1 = a then base (cell (x i)) + (need (x i) - c)
  else if i = a then base c + (2 - (c + cell (old a x) + cell (x a)))
  else x i
def legal (a : Nat) (x : Digits) (c : Nat) := a = 8 ∨ need (x a) ≤ c
def fee (a : Nat) (x : Digits) (c : Nat) :=
  if a = 8 then 4*c + (need (x a) - c) else 5*c
theorem valid_digits {x : Digits} (hx : Valid x) :
    x 0 < 6 ∧ x 1 < 6 ∧ x 2 < 6 ∧ x 3 < 6 ∧ x 4 < 6 ∧
    x 5 < 6 ∧ x 6 < 6 ∧ x 7 < 6 ∧ x 8 < 6 :=
  ⟨hx _ (by decide),hx _ (by decide),hx _ (by decide),hx _ (by decide),hx _ (by decide),
    hx _ (by decide),hx _ (by decide),hx _ (by decide),hx _ (by decide)⟩

theorem limits {x : Digits} (hx : Valid x) : hi x < 1296 ∧ lo x < 7776 := by
  have := valid_digits hx
  unfold hi lo
  omega

theorem update_valid {a c : Nat} {x : Digits} (hx : Valid x) (hc : c < 3) :
    Valid (update a x c) := by
  intro i hi
  have := hx i hi
  unfold update
  split
  · unfold need
    have hb : base (cell (x i)) ≤ 5 := by unfold base; split <;> (try split) <;> omega
    omega
  split
  · unfold base
    split <;> try split
    all_goals omega
  assumption

def active (a : Nat) (x : Digits) := x (a/2*2)
def inactive (a : Nat) (x : Digits) := lo x - stride a * active a x

theorem nine {a : Nat} (h : a < 9) : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 := by omega

set_option maxHeartbeats 4000000

theorem align {a : Nat} {x : Digits} (hx : Valid x) (ha : a < 9) :
    prev a (hi x) (active a x) = old a x ∧ here a (hi x) (active a x) = x a ∧
    lo x = inactive a x + stride a * active a x ∧
    ∃ j r, j < 1296/stride a ∧ r < stride a ∧ inactive a x = 6*stride a*j + r := by
  have h := valid_digits hx
  suffices prev a (hi x) (active a x) = old a x ∧ here a (hi x) (active a x) = x a ∧
      lo x = inactive a x + stride a * active a x ∧
      inactive a x / (6 * stride a) < 1296 / stride a ∧
      inactive a x % (6 * stride a) < stride a by
    exact ⟨this.1,this.2.1,this.2.2.1,_,_,this.2.2.2.1,this.2.2.2.2,
      (Nat.div_add_mod _ _).symm⟩
  rcases nine ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [prev,here,high,highPlace,old,active,inactive,lo,hi,stride] <;> omega



theorem advance {a : Nat} {x : Digits} (hx : Valid x) (ha : a < 9) (c : Nat) :
    hi (update a x c) = nextK a (hi x) (active a x) c ∧
    lo (update a x c) = inactive a x + stride a * nextD a (hi x) (active a x) c := by
  have h := valid_digits hx
  obtain ⟨p,q,_⟩ := align hx ha
  unfold nextK nextD fixed fresh
  rw [p,q]
  rcases nine ha with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [update,high,highPlace,old,active,inactive,lo,hi,stride] <;> omega

theorem step {K a c : Nat} {L R : Layer} {x : Digits} (hK : K ≤ 17)
    (ha : a < 9) (ok : check K a L R = true)
    (hx : Valid x) (hc : c < 3) (hc' : legal a x c) :
    price L x ≤ price R (update a x c) + K * fee a x c := by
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
  have le := one hK ok (limits hx).1 d hc h lo' m
  unfold pay at le
  rw [q] at le
  unfold price fee
  rw [u,v,e]
  exact le

theorem cycle {K : Nat} {L R : Layer} {x : Digits} (hK : K ≤ 17)
    (ok : checkCycle K L R = true) (hx : Valid x) :
    price R x + 19*K ≤ price L x :=
  cycle_le hK ok (limits hx).1 (limits hx).2

#print axioms step
#print axioms cycle
end Pack
