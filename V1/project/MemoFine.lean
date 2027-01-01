import WideSearch
namespace Pack.Fine
open Wide
structure Tariff where
  w : Nat → Nat
  inner : Nat
  base : Nat
  fee : Nat
  off : Nat
  start : Nat
  hw : ∀ i, i < 9 → w i ≤ 1500
  hi : inner ≤ 300
  hc : base+fee ≤ 7000
  hf : fee ≤ 100
variable (P : Tariff)
def pay (i u c : Nat) := P.w i * c + if i=8 then P.inner*(need u - c) else 0
def localOK (a : Nat) (L R : Layer) (k d c : Nat) : Bool :=
  if allowed a k d c then
    let s := stride a
    test (stripe s (1296/s)) (word L k >>> (16*(s*d)))
      (word R (nextK a k d c) >>> (16*(s*nextD a k d c))) (pay P a (here a k d) c)
  else true
def check (a : Nat) (L R : Layer) :=
  (List.range 1296).all fun k =>
    (List.range 6).all fun d => (List.range 3).all fun c => localOK P a L R k d c
theorem one {a k d c i : Nat} {L R : Layer} (ha' : a < 9)
    (ok : check P a L R = true)
    (hk : k < 1296) (hd : d < 6) (hc : c < 3) (ha : allowed a k d c)
    (hi : i < 7776)
    (hmask : field (stripe (stride a) (1296/stride a)) i = 65535) :
    value (word L k) (i+stride a*d) ≤ value (word R (nextK a k d c)) (i+stride a*nextD a k d c) +
      pay P a (here a k d) c := by
  have chk := List.all_eq_true.mp ok k (List.mem_range.mpr hk)
  have chk' := List.all_eq_true.mp chk d (List.mem_range.mpr hd)
  have pass := List.all_eq_true.mp chk' c (List.mem_range.mpr hc)
  simp only [localOK,if_pos ha] at pass
  have bound : pay P a (here a k d) c < 32768 := by
    have b : here a k d < 6 := by
      unfold here high
      split
      · assumption
      · exact Nat.mod_lt _ (by decide)
    have z := P.hw a ha'
    have u := Nat.mul_le_mul z (Nat.le_of_lt hc)
    have y : P.inner * (need (here a k d) - c) ≤ 300 * 6 :=
      Nat.mul_le_mul P.hi (by unfold need; omega)
    unfold pay
    split <;> omega
  have z := Wide.compare bound hi hmask pass
  simp only [value,field_down] at z
  unfold value
  rw [Nat.add_comm i (stride a*d),Nat.add_comm i (stride a*nextD a k d c)]
  exact z
theorem step {a c : Nat} {L R : Layer} {x : Digits} 
    (ha : a < 9) (ok : check P a L R = true)
    (hx : Valid x) (hc : c < 3) (hc' : legal a x c) :
    val L x ≤ val R (update a x c) + pay P a (x a) c := by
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
  have le := one P ha ok (limits hx).1 d hc h lo' m

  rw [q] at le
  unfold val
  rw [u,v,e]
  exact le



theorem marked (k i : Nat) (xs : List (Nat × Nat)) (n : Nat) (hn : n ≤ 100) :
    field (marks k xs * n) i = if (k,i) ∈ xs then n else 0 := by
  induction n generalizing i with
  | zero => simp [field,nth]
  | succ n ih =>
    rw [Nat.mul_succ,field_add,ih i (by omega),field_marks]
    · split <;> omega
    intro j _
    rw [ih j (by omega),field_marks]
    split <;> omega

def initial (A B : Layer) (xs : List (Nat × Nat)) :=
  (List.range 1296).all fun k =>
    below (plus (word B k) 0) (fill 7776 20000) &&
    below (plus (word B k) (P.base+P.fee)) (plus (word A k) 0 + marks k xs * P.fee)
theorem charged {L R : Layer} {xs : List (Nat × Nat)} {x : Digits} (hx : Valid x)
    (h : initial P L R xs = true) :
    val R x + (P.base+P.fee) ≤ val L x + if (hi x,lo x) ∈ xs then P.fee else 0 := by
  obtain ⟨b,c⟩ := limits hx
  have u := List.all_eq_true.mp h _ (List.mem_range.mpr b)
  simp only [Bool.and_eq_true] at u
  have hc := P.hc
  have sm (i : Nat) (h : i < 7776) : field (plus (word R (hi x)) 0) i < 32768 := by
    rw [added (by decide) h,Nat.add_zero]
    exact Nat.lt_succ_of_le (bounded _ _)
  have q (i : Nat) (h : i < 7776) :
      field (plus (word R (hi x)) (P.base+P.fee)) i < 32768 := by
    have a := below_sound h sm u.1
    rw [added (by decide) h,field_fill _ _ _ (by decide) h] at a
    rw [added (by omega) h]
    omega
  have le := below_sound c q u.2
  rw [field_add,added (by omega) c,added (by decide) c,marked _ _ _ _ P.hf,Nat.add_zero] at le
  · exact le
  intro j hj
  rw [added (by decide) (by omega),marked _ _ _ _ P.hf]
  have := bounded (word L (hi x)) j
  have := P.hf
  split <;> omega
end Pack.Fine
namespace RectangleAudit.Fine
open StripGeneral.Rectangle Band Pack Transfer
variable (P : Pack.Fine.Tariff)
def Chain (M : Layers) := ∀ a, a<9 → Pack.Fine.check P a (M a) (M (a+1)) = true
def rest (s t : State 9) : Nat → Nat
  | 0 => 0
  | n+1 =>
    let a := 8-n
    Pack.Fine.pay P a (mixed s t a a) (value t.last a) + rest s t n
variable {n : Nat} {M : Layers} {s t : State 9}
theorem suffix (ch : Chain P M) (h : adjacent s t) (hn : n ≤ 9) :
    Wide.val (M (9-n)) (mixed s t (9-n)) ≤ Wide.val (M 9) (enc t) + rest P s t n := by
  induction n with
  | zero => simp [at_nine h,rest]
  | succ n ih =>
    have ha : 8-n < 9 := by omega
    have b := Pack.Fine.step P ha (ch _ ha) (valid s t _) (vlt _ _) (compatible h ha)
    rw [push h ha,show 8-n+1 = 9-n by omega] at b
    have i := ih (by omega)
    rw [rest,show 9-(n+1) = 8-n by omega]
    omega
def search (M : Layers) (limit : Nat) (ok : Digits → Bool) :
    Nat → Digits → Nat → Bool
  | 0, r, spent => if limit < Wide.val (M 9) r + spent then true else ok r
  | n+1, r, spent =>
    let a := 8-n
    if limit < Wide.val (M a) r + spent then true
    else (List.range 3).all fun c =>
      if a = 8 ∨ need (r a) ≤ c then
        search M limit ok n (update a r c) (spent + Pack.Fine.pay P a (r a) c)
      else true
variable {n limit : Nat} {M : Layers} {s t : State 9} {ok : Digits → Bool}

theorem sound (ch : Chain P M) (h : adjacent s t) (hn : n≤9) (spent : Nat)
    (accept : search P M limit ok n (mixed s t (9-n)) spent = true)
    (low : Wide.val (M 9) (enc t) + spent + rest P s t n ≤ limit) :
    ok (enc t) = true := by
  induction n generalizing spent with
  | zero =>
    have le : Wide.val (M 9) (enc t) + spent ≤ limit := by omega
    simp only [search,Nat.sub_zero,at_nine h,if_neg (Nat.not_lt_of_ge le)] at accept
    exact accept
  | succ n ih =>
    have ha : 8-n < 9 := by omega
    have e := suffix P ch h hn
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
end RectangleAudit.Fine

