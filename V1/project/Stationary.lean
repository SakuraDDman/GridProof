import Reduction

/- A single verified meeting edge suffices. A potential independent of the
remaining length thus suffices for both kinds of boundary. -/
namespace RectangleAudit.Stationary
open StripGeneral.Rectangle Ledger Finset Band Window CutData Classical
noncomputable section

structure OpenBand where
  V : State 9 → ℤ
  start : ∀ s, -4 ≤ Free.mass9 (repair s) - Free.mass9 s.last + D s + V s
  finish : ∀ s, V s ≤ Free.demand s - Free.mass9 s.last
  step : ∀ s t, adjacent s t → V s ≤ (z s t : ℤ) + D t + V t

def OpenBand.table (P : OpenBand) : Free.Table where
  V _ := P.V
  start _ := P.start
  finish := P.finish
  edge _ := P.step

def fine (s t : State 9) : ℕ := if (s,t) ∈ selected then 0 else 1

structure ClosedBand where
  V : State 9 → ℤ
  start : ∀ s, initial s → 91 ≤ 15 * D s + V s
  finish : ∀ s v, finalAt s v → V s ≤ 15 * (v : ℤ)
  step : ∀ s t, adjacent s t → V s + fine s t ≤ 15 * (D t + z s t) + V t

variable {n h w : ℕ}
def cost (x : Board (9+h+9) n) (b : Bool) (i : ℕ) :=
  fine (seq x b i) (seq x b (i+1))

theorem bound (P : ClosedBand) (x : Board (9+h+9) n) (hx : Legal x)
    (b : Bool) (hn : 2 ≤ n) :
    91 + (total n (cost x b) : ℤ) ≤
      15 * fullSide (cells x) n (offset h b) (row h b 8) (row h b 9) := by
  have ini : initial (seq x b 1) := by
    intro i
    change cap (vec x b 1) i - (vec x b 0 i).val = _
    simp [vec,col,blank,seq,stateOf,appendCol]
  have last (i : Fin 9) : (vec x b (n+1) i).val = 0 := by
    simp [vec,col,List.getD_eq_getElem?_getD,blank]
  have fin : finalAt (seq x b n) (inner x b n) := by
    refine ⟨?_,?_,?_⟩
    · unfold inner value
      split
      · exact Nat.le_of_lt_succ (Fin.isLt _)
      simp
    · intro i hi
      have a := deficit x hx b n (by omega) le_rfl i
      rw [last, if_neg (by omega : i.val ≠ 8)] at a
      omega
    · have a := deficit x hx b n (by omega) le_rfl 8
      simpa [last] using a
  let f := fun t => P.V (seq x b t)
  have first : 91 ≤ 15 * D (seq x b 1) + f 1 := P.start _ ini
  have final : f n ≤ 15 * (inner x b n : ℤ) := P.finish _ _ fin
  have localBound (t : ℕ) (ht : t ∈ positions n) :
      (cost x b t : ℤ) ≤
      15 * (D (seq x b (t+1)) + (inner x b t : ℤ)) + (f (t+1) - f t) := by
    obtain ⟨lo,hi⟩ := mem_Icc.mp ht
    obtain ⟨a,c⟩ := Free.next x hx b t lo (by omega)
    have d := P.step _ _ a
    unfold cost
    dsimp only [f]
    omega
  have hsum := sum_le_sum localBound
  have telescoped : ∑ t ∈ positions n, (f (t+1) - f t) = f n - f 1 := by
    rw [positions, sum_Icc_sub (by omega : 1 ≤ n-1), show n-1+1 = n by omega]
  rw [sum_add_distrib, telescoped, ← mul_sum, ← Nat.cast_sum] at hsum
  have eq : D (seq x b 1) +
      (∑ t ∈ positions n, (D (seq x b (t+1)) + (inner x b t : ℤ))) + inner x b n =
      fullSide (cells x) n (offset h b) (row h b 8) (row h b 9) := by
    unfold fullSide
    rw [align (fun t => D (seq x b t)) (fun t => (inner x b t : ℤ)) (by omega),
        swap (cells x) (offset h b) 0 9 n]
    simp only [D_col,inner_cell,box,line,Nat.zero_add,sum_add_distrib,
      sum_sub_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul]
    ring
  unfold total
  omega

theorem miss (p : ℕ → ℕ) (hn : 470 ≤ n) (h : total n p ≤ 403) :
    ∃ t, 16 ≤ t ∧ t ≤ n-15 ∧ p t = 0 := by
  by_contra! bad
  let R := Icc 16 (n-15)
  have sub : R ⊆ positions n := by
    intro i hi
    have := mem_Icc.mp hi
    exact mem_Icc.mpr ⟨by omega, by omega⟩
  have e : (∑ _i ∈ R, (1:ℕ)) ≤ total n p := by
    apply le_trans _ (sum_le_sum_of_subset_of_nonneg sub (f:=p) (by intros; omega))
    apply sum_le_sum
    intro i hi
    have z := mem_Icc.mp hi
    exact Nat.one_le_iff_ne_zero.mpr (bad i z.1 z.2)
  simp only [R,sum_const,smul_eq_mul,mul_one,Nat.card_Icc] at e
  omega

theorem locate (P : ClosedBand) (Q : OpenBand) (x : Cut.B h w) (hx : Legal x)
    (hl : 1 ≤ h) (hu : h ≤ 45) (hn : 470 ≤ 9+w+9)
    (hw : wt x < target (9+h+9) (9+w+9)) :
    ∃ l r, 6 ≤ l ∧ 6 ≤ r ∧ w=l+1+r ∧ center (cells x) h (9+l) = 0 ∧
      ∀ bot, (seq x bot (9+l+1),seq x bot (9+l+1+1)) ∈ selected := by
  obtain ⟨left,right⟩ := Free.bounds Q.table.toProof x hx hl hu
  have top := bound P x hx false (by omega)
  have bot := bound P x hx true (by omega)
  simp only [row,offset,if_true,Bool.false_eq_true,if_false] at top bot
  rw [show 9+h+8-8=8+h+1 by omega,show 9+h+8-9=8+h by omega] at bot
  have account := real_accounting x hx
  unfold Accounting at account
  unfold target at hw
  let p := fun t => cost x false t + cost x true t + column x t
  have few : total (9+w+9) p ≤ 403 := by
    simp only [total,p,sum_add_distrib]
    unfold total at top bot account
    omega
  obtain ⟨t,lo,hi,hp⟩ := miss p hn few
  dsimp only [p] at hp
  have z := column_zero x hx t (by omega) (by omega) (by omega)
  refine ⟨t-10,w-(t-10)-1,by omega,by omega,by omega,?_,?_⟩
  · unfold center line transpose
    apply sum_eq_zero
    intro i hi
    rw [show 9+(t-10)=t-1 by omega]
    exact z i (by have := mem_range.mp hi; omega)
  · intro b
    rw [show 9+(t-10)+1=t by omega]
    have e : cost x b t = 0 := by cases b <;> omega
    by_contra he
    simp [cost,fine,he] at e

#print axioms bound
#print axioms miss
#print axioms locate
end
end RectangleAudit.Stationary
