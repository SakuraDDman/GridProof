import MemoFineBoard
namespace RectangleAudit.Fine
open StripGeneral.Rectangle Band Pack Transfer Double
noncomputable section
variable {m n : Nat} {P : Pack.Fine.Tariff} {M : Layers} {E : Picks}

def Enough (P : Pack.Fine.Tariff) (m : Nat) := ∀ i : Nat, i<5 →
  barrier m i < 2*(P.start:Int)+411*(P.fee:Int)

theorem forced (lo : 14 ≤ m) (x : Board m n) (hx : Legal x) (hn : 470 ≤ n)
    (v : Validated P M E) (sp : Split P m) (en : Enough P m) (bad : wt x < target m n) :
    ∃ r, 30 ≤ r ∧ r+30 ≤ n ∧ fits E (pairAt lo x r) (pairAt lo x (r+1)) := by
  by_contra! miss
  have ind (t : Nat) (l : 1 ≤ t) (r : t ≤ n) :
      2*(P.start:Int) + ((min t (n-29)-30 : Nat):Int)*(P.fee:Int) ≤ running lo x P M t := by
    induction t,l using Nat.le_induction with
    | base =>
      obtain ⟨_,a,b⟩ := firstPair lo x
      have u := start_bound v a
      have w := start_bound v b
      change (P.start:Int) ≤ hold P M (state lo x false 1) at u
      change (P.start:Int) ≤ hold P M (state lo x true 1) at w
      rw [show min 1 (n-29)-30=0 by omega]
      simp only [running,Nat.sub_self,frontCost,Finset.range_zero,Finset.sum_empty,
        Nat.cast_zero,zero_mul,zero_add,add_zero]
      omega
    | succ k hk ih =>
      have a := ih (by omega)
      have b := book_step lo x v sp hx k hk r
      by_cases zone : 30 ≤ k ∧ k+30 ≤ n
      · have z := miss k zone.1 zone.2
        change ¬ ((state lo x false k,state lo x false (k+1)) ∈ E ∧
          (state lo x true k,state lo x true (k+1)) ∈ E) at z
        rw [show min (k+1) (n-29)-30=(min k (n-29)-30)+1 by omega,
          Nat.cast_add,Nat.cast_one,add_mul,one_mul]
        unfold penalty at b
        split_ifs at b <;> first | omega | exact False.elim (z ⟨by assumption,by assumption⟩)
      rw [show min (k+1) (n-29)-30=min k (n-29)-30 by omega]
      unfold penalty at b
      split_ifs at b <;> omega
  have u := (ind n (by omega) le_rfl).trans (close_book lo x v sp hx (by omega))
  have l : (411:Int) ≤ ((min n (n-29)-30:Nat):Int) := by omega
  have k := mul_le_mul_of_nonneg_right l (Int.natCast_nonneg P.fee)
  have f := threshold x bad
  have z := en (n%5) (by omega)
  omega

theorem weight470 (lo : 14 ≤ m) (hi : m ≤ 17) (T : PrefixTable m) (done : Cuts E T)
    (v : Validated P M E) (sp : Split P m) (en : Enough P m)
    (hn : 470 ≤ n) : G m n = target m n := by
  apply le_antisymm (upper14 m n lo (by omega))
  obtain ⟨x,hx,eq⟩ := ((weight_iff (m:=m) (n:=n) _).mp rfl).2
  rw [← eq]
  by_contra! bad
  obtain ⟨r,l,h,u⟩ := forced lo x hx hn v sp en bad
  have a := price_bound lo hi x T hx r l (by omega)
  have b := price_bound lo hi (back x) T (back_legal x hx) (n-r) (by omega) (by omega)
  rw [opposite_pair lo x r (by omega)] at b
  have c := done _ _ (paired lo x r) (pair_move lo hi x hx r (by omega) (by omega))
    u (r%5) ((n-r)%5) (by omega) (by omega)
  rw [show (r%5+(n-r)%5)%5=n%5 by omega] at c
  have e := add_le_add a b
  rw [split_at x r (by omega)] at e
  exact (not_lt.mpr (threshold x bad)) (c.trans_le e)

#print axioms forced
#print axioms weight470
end
end RectangleAudit.Fine
