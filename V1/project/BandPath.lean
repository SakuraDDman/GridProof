import Window
import Projection
import WindowLedger
namespace RectangleAudit.Band
open Finset StripGeneral.Rectangle Ledger Window
noncomputable section

def D (s : State 9) : ℤ := 5*(∑ i : Fin 9, ((s.last i).val : ℤ)) - (s.last 8).val - 19
def z (s t : State 9) : ℕ := s.need 8 - (t.last 8).val

def initial (s : State 9) := ∀ i, s.need i = cap s.last i
def finalAt (s : State 9) (v : ℕ) :=
  v ≤ 2 ∧ (∀ i : Fin 9, i.val < 8 → s.need i = 0) ∧ s.need 8 ≤ v
def adjacent (s t : State 9) :=
  (∀ i : Fin 9, i.val < 8 → s.need i ≤ (t.last i).val) ∧ t = appendCol s t.last

structure Proof where
  core : State 9 → Prop
  good : State 9 → State 9 → Prop
  enters : ∀ s t, good s t → core t
  V : ℕ → State 9 → ℤ
  startBound : ∀ s, initial s → 112 ≤ 17 * D s + V 40 s
  endBound : ∀ s v, finalAt s v → V 0 s ≤ 17 * (v : ℤ)
  step : ∀ s t, adjacent s t → ∀ k : ℕ, k ≤ 40 →
    V (min 40 (k+1)) s ≤ 17 * (D t + z s t) -
      (tariff (good s t) (core s) : ℤ) + V k t

def Proof.certificate (P : Proof) : Certificate (State 9) :=
  ⟨D,initial,finalAt,adjacent,P.core,P.good,P.enters,z,P.V,
   P.startBound,P.endBound,P.step⟩

variable {h n : ℕ}

def row (h : ℕ) (bottom : Bool) (i : ℕ) :=
  if bottom then 9+h+8-i else i

def idx (h : ℕ) (bottom : Bool) (i : Fin 9) : Fin (9+h+9) :=
  ⟨row h bottom i.val, by unfold row; split <;> omega⟩

def col (x : Board (9+h+9) n) (t : ℕ) : Col (9+h+9) :=
  (blank _ :: List.ofFn x).getD t (blank _)

def vec (x : Board (9+h+9) n) (bottom : Bool) (t : ℕ) : Col 9 :=
  fun i => col x t (idx h bottom i)

def seq (x : Board (9+h+9) n) (bottom : Bool) (t : ℕ) : State 9 :=
  stateOf (vec x bottom (t-1)) (vec x bottom t)

def inner (x : Board (9+h+9) n) (bottom : Bool) (t : ℕ) : ℕ :=
  value (col x t) (row h bottom 9)

theorem cross (x : Board (9+h+9) n) (hx : Legal x) (t : ℕ)
    (lo : 1 ≤ t) (hi : t ≤ n) : Cross (col x (t-1)) (col x t) (col x (t+1)) := by
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : t ≠ 0)
  simpa only [col, Nat.succ_sub_one, List.getD_cons_succ] using
    crossAt (List.ofFn x) (blank _) hx j (by simpa using hi)

theorem val_idx (b : Col (9+h+9)) (bottom : Bool) (i : Fin 9) :
    value b (row h bottom i.val) = (b (idx h bottom i)).val := by
  have hi : row h bottom i.val < 9+h+9 := (idx h bottom i).isLt
  simp [value,hi,idx]

theorem neighbor (b : Col (9+h+9)) (bot : Bool) (i : Fin 9) :
    let k := (idx h bot i).val
    let v : Col 9 := fun r => b (idx h bot r)
    (if k = 0 then 0 else value b (k-1)) + value b (k+1) =
      (if i.val = 0 then 0 else value v (i.val-1)) + value v (i.val+1) +
      (if i.val = 8 then value b (row h bot 9) else 0) := by
  dsimp only
  have lift (j : ℕ) (hj : j < 9) :
      value (fun r : Fin 9 => b (idx h bot r)) j = value b (row h bot j) := by
    rw [val_idx b bot ⟨j,hj⟩]
    simp [value,hj]
  rw [lift (i.val-1) (by omega)]
  change (if row h bot i.val = 0 then 0 else value b (row h bot i.val-1)) +
    value b (row h bot i.val+1) = _
  by_cases hi : i.val = 8
  · rw [hi]
    have zero : value (fun r : Fin 9 => b (idx h bot r)) 9 = 0 := by simp [value]
    cases bot <;> simp [row,zero]
    omega
  rw [lift (i.val+1) (by omega), if_neg hi]
  simp only [Nat.add_zero]
  cases bot
  · simp [row]
  · simp only [row, if_true]
    rw [if_neg (by omega : 9+h+8-i.val ≠ 0),
      show 9+h+8-i.val-1=9+h+8-(i.val+1) by omega]
    by_cases hz : i.val = 0
    · rw [hz]
      simp [value]
    · rw [if_neg hz, show 9+h+8-i.val+1=9+h+8-(i.val-1) by omega]
      omega

theorem deficit (x : Board (9+h+9) n) (hx : Legal x) (bot : Bool) (t : ℕ)
    (lo : 1 ≤ t) (hi : t ≤ n) (i : Fin 9) :
    (seq x bot t).need i ≤ (vec x bot (t+1) i).val +
      if i.val = 8 then inner x bot t else 0 := by
  have a := cross x hx t lo hi (idx h bot i)
  rw [Nat.add_assoc (_+_+_), neighbor (col x t) bot i] at a
  change cap (vec x bot t) i - (vec x bot (t-1) i).val ≤ _
  unfold cap vec inner
  omega

theorem path (P : Proof) (x : Board (9+h+9) n) (hx : Legal x) (bot : Bool)
    (hn : 1 ≤ n) : Path P.certificate (seq x bot) (inner x bot) n := by
  have last (i : Fin 9) : (vec x bot (n+1) i).val = 0 := by
    simp [vec,col,List.getD_eq_getElem?_getD,blank]
  constructor
  · intro i
    change cap (vec x bot 1) i - (vec x bot 0 i).val = _
    simp [vec,col,blank,seq,stateOf,appendCol]
  · refine ⟨?_,?_,?_⟩
    · unfold inner value
      split
      · exact Nat.le_of_lt_succ (Fin.isLt _)
      simp
    · intro i hi
      have a := deficit x hx bot n hn le_rfl i
      rw [last, if_neg (by omega : i.val ≠ 8)] at a
      omega
    · have a := deficit x hx bot n hn le_rfl 8
      simpa [last] using a
  · intro t ht
    obtain ⟨lo,hi⟩ := mem_Icc.mp ht
    refine ⟨?_,?_⟩
    · intro i hi'
      have a := deficit x hx bot t lo (by omega) i
      rw [if_neg (by omega : i.val ≠ 8)] at a
      exact a
    · simp [seq,stateOf,appendCol]
  · intro t ht
    obtain ⟨lo,hi⟩ := mem_Icc.mp ht
    have a := deficit x hx bot t lo (by omega) 8
    change (seq x bot t).need 8 - (vec x bot (t+1) 8).val ≤ inner x bot t
    simp at a
    omega

def offset (h : ℕ) (bot : Bool) := if bot then 9+h else 0

theorem vec_cell (x : Board (9+h+9) n) (bot : Bool) (j : ℕ) (i : Fin 9) :
    ((vec x bot (j+1) i).val : ℤ) = cells x (row h bot i.val) j := by
  unfold vec
  rw [← val_idx]
  simp only [cells,col,List.getD_cons_succ]

theorem inner_cell (x : Board (9+h+9) n) (bot : Bool) (j : ℕ) :
    (inner x bot (j+1) : ℤ) = cells x (row h bot 9) j := by
  simp only [inner,cells,col,List.getD_cons_succ]

theorem mass_col (x : Board (9+h+9) n) (bot : Bool) (j : ℕ) :
    (∑ i : Fin 9, ((vec x bot (j+1) i).val : ℤ)) =
      line (transpose (cells x) j) (offset h bot) 9 := by
  simp only [vec_cell,line,transpose]
  rw [← Fin.sum_univ_eq_sum_range (fun k => cells x (offset h bot+k) j)]
  cases bot
  · simp [offset,row]
  · rw [Fin.sum_univ_eq_sum_range (fun k => cells x (row h true k) j),
      Fin.sum_univ_eq_sum_range (fun k => cells x (offset h true+k) j),
      ← sum_range_reflect (fun k => cells x (offset h true+k) j)]
    apply sum_congr rfl
    intro i hi
    have := mem_range.mp hi
    congr 1
    simp only [row,offset,if_true]
    omega

theorem D_col (x : Board (9+h+9) n) (bot : Bool) (j : ℕ) :
    D (seq x bot (j+1)) = 5 * line (transpose (cells x) j) (offset h bot) 9 -
      cells x (row h bot 8) j - 19 := by
  unfold D
  change 5 * (∑ i : Fin 9, ((vec x bot (j+1) i).val : ℤ)) -
    (vec x bot (j+1) 8).val - 19 = _
  rw [mass_col,vec_cell]
  rfl

theorem D_pair (x : Board (9+h+9) n) (j : ℕ) :
    D (seq x false (j+1)) + D (seq x true (j+1)) = Ledger.d (cells x) h j := by
  rw [D_col,D_col]
  simp only [offset,row,Bool.false_eq_true,if_false,if_true,d]
  rw [show 9+h+8-8 = 8+h+1 by omega]
  ring

theorem inner_pair (x : Board (9+h+9) n) (j : ℕ) :
    (inner x false (j+1) : ℤ) + (inner x true (j+1) : ℤ) = tenth (cells x) h j := by
  rw [inner_cell,inner_cell]
  simp only [row,Bool.false_eq_true,if_false,if_true,tenth]
  rw [show 9+h+8-9 = 8+h by omega]

theorem align (f g : ℕ → ℤ) (hn : 1 ≤ n) :
    f 1 + (∑ t ∈ positions n, (f (t+1) + g t)) + g n =
      ∑ j ∈ range n, (f (j+1) + g (j+1)) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  have eq : positions (k+1) = Ico 1 (k+1) := by
    ext i
    simp only [positions,mem_Icc,mem_Ico]
    omega
  rw [eq,sum_Ico_eq_sum_range,Nat.add_sub_cancel, sum_add_distrib,
    sum_add_distrib, sum_range_succ', sum_range_succ (fun j => g (j+1))]
  simp only [Nat.add_comm 1,Nat.zero_add]
  ring

theorem full_eq (P : Proof) (x : Board (9+h+9) n) (bot : Bool) (hn : 1 ≤ n) :
    discrepancy P.certificate (seq x bot) (inner x bot) n =
      fullSide (cells x) n (offset h bot) (row h bot 8) (row h bot 9) := by
  unfold discrepancy fullSide
  rw [align (fun t => P.certificate.D (seq x bot t)) (fun t => (inner x bot t : ℤ)) hn,
      swap (cells x) (offset h bot) 0 9 n]
  simp only [Proof.certificate,D_col,inner_cell,box,line,Nat.zero_add,sum_add_distrib,
    sum_sub_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul]
  ring

def side (P : Proof) (x : Board (9+h+9) n) (bot : Bool) :=
  along P.certificate (seq x bot) (inner x bot)

theorem bound (P : Proof) (x : Board (9+h+9) n) (hx : Legal x)
    (bot : Bool) (hn : 41 ≤ n) :
    FullBound n (side P x bot)
      (fullSide (cells x) n (offset h bot) (row h bot 8) (row h bot 9)) := by
  rw [← full_eq P x bot (by omega)]
  exact telescope (path P x hx bot (by omega)) hn

variable {w : ℕ}

theorem locate (P : Proof) (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (hn : 470 ≤ 9+w+9) (hw : wt x < target (9+h+9) (9+w+9))
    (hl : -4 ≤ freeSide (cells x) h 0 8 9)
    (hr : -4 ≤ freeSide (cells x) h (9+w) (8+w+1) (8+w)) :
    ∃ l r, 6 ≤ l ∧ 6 ≤ r ∧ w=l+1+r ∧
      Clean (side P x false) (side P x true) (column x) (l+4) ∧
      center (cells x) h (9+l) = 0 := by
  apply Ledger.locate x hx hn hw _ _ _ _ hl hr
  · exact bound P x hx false (by omega)
  · have e := bound P x hx true (by omega)
    simp only [row,offset,if_true] at e
    rw [show 9+h+8-8=8+h+1 by omega,show 9+h+8-9=8+h by omega] at e
    exact e

theorem clean_segment (P : Proof) (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    {l r : ℕ} (len : w=l+1+r) (hr : 6 ≤ r)
    (clean : Clean (side P x false) (side P x true) (column x) (l+4))
    (bot : Bool) (t : ℕ) (lo : l+4 ≤ t) (hi : t ≤ l+4+12) :
    P.good (seq x bot t) (seq x bot (t+1)) ∧
    inner x bot t = z (seq x bot t) (seq x bot (t+1)) ∧
    adjacent (seq x bot t) (seq x bot (t+1)) := by
  have p := path P x hx bot (by omega)
  have ht : t ∈ positions (9+w+9) := mem_Icc.mpr ⟨by omega,by omega⟩
  have lower : z (seq x bot t) (seq x bot (t+1)) ≤ inner x bot t := p.paid t ht
  obtain ⟨a,b,c,d,_⟩ := clean t lo hi
  refine ⟨?_,?_,p.edge t ht⟩
  · cases bot
    · exact a
    · exact b
  · apply le_antisymm _ lower
    apply Nat.le_of_sub_eq_zero
    cases bot
    · exact c
    · exact d

theorem locate_good (P : Proof) (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (hn : 470 ≤ 9+w+9) (hw : wt x < target (9+h+9) (9+w+9))
    (hl : -4 ≤ freeSide (cells x) h 0 8 9)
    (hr : -4 ≤ freeSide (cells x) h (9+w) (8+w+1) (8+w)) :
    ∃ l r, 6 ≤ l ∧ 6 ≤ r ∧ w=l+1+r ∧ center (cells x) h (9+l) = 0 ∧
      ∀ bot, P.good (seq x bot (9+l+1)) (seq x bot (9+l+1+1)) := by
  obtain ⟨l,r,il,jl,len,clean,zero⟩ := locate P x hx hn hw hl hr
  exact ⟨l,r,il,jl,len,zero,fun bot =>
    (clean_segment P x hx len jl clean bot (9+l+1) (by omega) (by omega)).1⟩

#print axioms path
#print axioms D_pair
#print axioms inner_pair
#print axioms full_eq
#print axioms bound
#print axioms locate
#print axioms clean_segment
#print axioms locate_good

end
end RectangleAudit.Band
