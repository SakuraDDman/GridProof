import TransferChain

namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Band Pack
def extra (x gap : Nat) := if x = 3 then 0 else x-gap

def supplement (s t : State 9) (x n : Nat) :=
  if n = 0 then 0 else extra x (z s t)

def search (K : Nat) (M : Layers) (x limit : Nat) (ok : Digits → Bool) :
    Nat → Digits → Nat → Bool
  | 0, r, spent => if limit < price (M 9) r + spent then true else ok r
  | n+1, r, spent =>
    let a := 8-n
    if limit < price (M a) r + spent then true
    else (List.range 3).all fun c =>
      let g := need (r a) - c
      if (a = 8 ∨ need (r a) ≤ c) ∧ g ≤ x then
        search K M x limit ok n (update a r c) (spent + K * (fee a r c + extra x g * (if a=8 then 1 else 0)))
      else true

variable {K x limit n : Nat} {ok : Digits → Bool} {M : Layers} {s t : State 9}

theorem last_gap (s t : State 9) :
    need (mixed s t 8 8) - value t.last 8 = z s t := by
  rw [current,need_enc]
  rfl

theorem search_sound (hK : K ≤ 17) (ch : Chain K M) (h : adjacent s t)
    (hx : z s t ≤ x) (hn : n ≤ 9) (spent : Nat)
    (accept : search K M x limit ok n (mixed s t (9-n)) spent = true)
    (low : price (M 9) (enc t) + spent + K * (rest s t n + supplement s t x n) ≤ limit) :
    ok (enc t) = true := by
  induction n generalizing spent with
  | zero =>
    have le : price (M 9) (enc t) + spent ≤ limit := by omega
    simp only [search,Nat.sub_zero,at_nine h,if_neg (Nat.not_lt_of_ge le)] at accept
    exact accept
  | succ n ih =>
    let a := 8-n
    have ha : a < 9 := by unfold a; omega
    let r := mixed s t a
    let c := value t.last a
    let g := need (r a) - c
    have le : price (M a) r + spent ≤ limit := by
      rw [Nat.mul_add] at low
      have u := suffix hK ch h hn
      rw [show 9-(n+1) = a by unfold a; omega] at u
      dsimp only [r]
      omega
    have use : (a = 8 ∨ need (r a) ≤ c) ∧ g ≤ x := by
      have q := compatible h ha
      refine ⟨q,?_⟩
      have hl : a=8 → g=z s t := by
        intro e
        unfold g r c
        rw [e,last_gap]
      change a = 8 ∨ need (r a) ≤ c at q
      unfold g at *
      omega
    rw [show 9-(n+1) = a by unfold a; omega,search] at accept
    unfold r at le
    simp only [show 8-n = a by rfl,if_neg (Nat.not_lt_of_ge le)] at accept
    have pass := List.all_eq_true.mp accept c (List.mem_range.mpr (vlt _ _))
    try dsimp only at pass
    rw [if_pos use] at pass
    have movement : update a r c = mixed s t (9-n) := by
      unfold r c
      rw [push h ha,show a+1 = 9-n by unfold a; omega]
    rw [movement] at pass
    refine ih (by omega) _ pass ?_
    have add : extra x g * (if a=8 then 1 else 0) + supplement s t x n =
        supplement s t x (n+1) := by
      by_cases e : a=8
      · have eq : g=z s t := by unfold g r c; rw [e,last_gap]
        have nz : n=0 := by unfold a at e; omega
        simp [supplement,e,eq,nz]
      have nz : n ≠ 0 := by unfold a at e; omega
      simp [supplement,e,nz]
    rw [rest] at low
    change price (M 9) (enc t) + spent +
      K * (fee a r c + rest s t n + supplement s t x (n+1)) ≤ limit at low
    rw [← add] at low
    simp only [Nat.mul_add,r,c,g] at low ⊢
    omega

theorem covered (hK : K ≤ 17) (ch : Chain K M) (h : adjacent s t)
    (hx : z s t ≤ x)
    (accept : search K M x limit ok 9 (enc s) 0 = true)
    (low : price (M 9) (enc t) + K * (rest s t 9 + extra x (z s t)) ≤ limit) :
    ok (enc t) = true := by
  apply search_sound hK ch h hx (n:=9) le_rfl 0 (limit:=limit)
  · simpa only [Nat.sub_self,at_zero] using accept
  · simpa only [supplement, Nat.add_zero,if_neg (by decide : (9:Nat) ≠ 0)] using low

#print axioms search_sound
#print axioms covered
end RectangleAudit.Transfer

