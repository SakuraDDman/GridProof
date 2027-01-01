import Front
import Corner
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Band CutData Finset
noncomputable section
variable {h m n : ℕ}
set_option maxHeartbeats 1500000

theorem legal_of_at (l : List (Col m)) (a : Col m)
    (test : ∀ j : ℕ, j < l.length →
      Cross ((a::l).getD j (blank m)) (l.getD j (blank m)) (l.getD (j+1) (blank m))) :
    LegalFrom a l := by
  induction l generalizing a with
  | nil => trivial
  | cons b bs ih =>
    rw [LegalFrom]
    constructor
    · have t := test 0 (by simp)
      cases bs <;> exact t
    · apply ih
      intro j hj
      simpa only [List.getD_cons_succ] using test (j+1) (by simpa using hj)

theorem legal_of_cells (b : Board m n)
    (test : ∀ i j : ℕ, i < m → j < n →
      2 ≤ Corner.cell b (i+1) (j+1) + Corner.cell b i (j+1) + Corner.cell b (i+2) (j+1)
          + Corner.cell b (i+1) j + Corner.cell b (i+1) (j+2)) :
    Legal b := by
  apply legal_of_at
  intro j hj i
  have t := test i.val j i.isLt (by simpa using hj)
  have a (k : ℕ) : (blank m :: List.ofFn b).getD k (blank m) = Corner.col (List.ofFn b) k := by
    cases k <;> simp [Corner.col,List.getD_eq_getElem?_getD]
  rw [a]
  apply t.trans
  apply le_of_eq
  obtain ⟨i,hi⟩ := i
  cases i <;> simp [Corner.cell,Corner.col,value,hi,List.getD_eq_getElem?_getD] <;> ac_rfl

def extend (f : Front h) : Board (9+h+9) 11 :=
  fun j => if hj : j.val < 10 then f ⟨j.val,hj⟩ else full _

theorem extend_col (f : Front h) (k : ℕ) (hk : k ≤ 10) :
    col (extend f) k = col f k := by
  cases k with
  | zero => rfl
  | succ k =>
    rw [inside _ k (by omega),inside _ k (by omega)]
    simp [extend,show k < 10 by omega]

theorem extend_legal (f : Front h) (hf : viable f) : Legal (extend f) := by
  have last : col (extend f) 11 = full _ := by rw [inside _ 10 (by decide)];rfl
  apply legal_of_at
  intro j hj
  change Cross (col (extend f) j) (col (extend f) (j+1)) (col (extend f) (j+2))
  simp only [List.length_ofFn] at hj
  by_cases low : j < 9
  · rw [extend_col _ j (by omega),extend_col _ (j+1) (by omega),extend_col _ (j+2) (by omega)]
    exact hf ⟨j,low⟩
  intro i
  rcases (show j=9 ∨ j=10 by omega) with rfl|rfl
  · rw [last]
    change 2 ≤ _ + 2 + _ + _
    omega
  · rw [last]
    change 2 ≤ _ + 2 + _ + _ + _
    omega

-- Orient each corner with the horizontal seed at the bottom of the square.
def turn (bot : Bool) (i : ℕ) := if bot then 9+h+9+1-i else i

def oriented (f : Front h) (bot : Bool) : Board 11 (9+h+9) :=
  fun j i => extend f i ⟨row h bot j.val,by unfold row;split <;> omega⟩

theorem cell_in (b : Board m n) (i j : ℕ) (hi : i<m) (hj : j<n) :
    Corner.cell b (i+1) (j+1) = (b ⟨j,hj⟩ ⟨i,hi⟩).val := by
  simp [Corner.cell,Corner.col,value,hi,hj]

theorem cell_out (b : Board m n) (i j : ℕ)
    (ho : i=0 ∨ j=0 ∨ m < i ∨ n < j) : Corner.cell b i j = 0 := by
  cases i with
  | zero => rfl
  | succ i =>
    cases j with
    | zero => simp [Corner.cell,Corner.col,value,blank]
    | succ j =>
      by_cases hi : i < m
      · have hj : ¬j<n := by omega
        simp [Corner.cell,Corner.col,value,blank,hi,hj]
      · simp [Corner.cell,value,hi]

theorem oriented_cell (f : Front h) (bot : Bool) (i j : ℕ) :
    Corner.cell (oriented f bot) i j =
      Corner.cell (extend f) (turn (h:=h) bot j) i := by
  by_cases ho : i=0 ∨ j=0 ∨ 11 < i ∨ 9+h+9 < j
  · rw [cell_out _ _ _ ho,cell_out]
    unfold turn
    split <;> omega
  obtain ⟨i,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : i ≠ 0)
  obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  rw [show turn (h:=h) bot (j+1) = row h bot j + 1 by
       cases bot <;> simp [turn,row]; omega]
  rw [cell_in _ _ _ (by omega) (by omega),cell_in _ _ _
    (by unfold row;split <;> omega) (by omega)]
  rfl

theorem oriented_legal (f : Front h) (hf : viable f) (bot : Bool) : Legal (oriented f bot) := by
  apply legal_of_cells
  intro i j hi hj
  simp only [oriented_cell]
  cases bot
  · simp only [turn,Bool.false_eq_true,if_false]
    have := Corner.cross _ (extend_legal f hf) j i hj hi
    omega
  · simp only [turn,if_true]
    have t := Corner.cross _ (extend_legal f hf) (9+h+8-j) i (by omega) hi
    rw [show 9+h+9+1-(j+1)=9+h+8-j+1 by omega,
        show 9+h+9+1-j=9+h+8-j+2 by omega,
        show 9+h+9+1-(j+2)=9+h+8-j by omega]
    omega


theorem oriented_vec (f : Front h) (bot : Bool) (j : ℕ) (hj : j < 10) :
    Corner.vertical (oriented f bot) (j+1) = vec f bot (j+1) := by
  funext i
  apply Fin.ext
  change Corner.cell (oriented f bot) (j+1) (i.val+1) = _
  rw [cell_in _ _ _ (by omega) (by omega)]
  unfold vec
  rw [inside _ j hj]
  simp only [oriented,extend,dif_pos hj,idx]

theorem lastSeed_eq (f : Front h) (bot : Bool) :
    Corner.lastSeed (oriented f bot) = seq f bot 10 := by
  unfold Corner.lastSeed
  rw [oriented_vec _ _ 8 (by decide),oriented_vec _ _ 9 (by decide)]
  rfl

theorem oriented_mass (f : Front h) (bot : Bool) :
    Corner.total (oriented f bot) = 85 * box (cells f) (offset h bot) 0 9 9 := by
  unfold Corner.total Corner.square Corner.pay
  rw [sum_product,swap,box,line,mul_sum]
  apply sum_congr rfl
  intro j hj
  have lt := mem_range.mp hj
  rw [← mul_sum,Nat.zero_add,← mass_col]
  congr 1
  rw [← Fin.sum_univ_eq_sum_range (fun i => (Corner.cell (oriented f bot) (j+1) (i+1):ℤ)),
      ← oriented_vec _ _ _ (by omega)]
  rfl

theorem state_weight (s : State 9) :
    (weight s.last : ℤ) = ∑ i : Fin 9, ((s.last i).val : ℤ) := by
  have conv (g : ℕ → ℕ) (l : ℕ) : ((List.range l).map g).sum = ∑ i ∈ range l, g i := by
    induction l with
    | zero => simp
    | succ l ih => simp [List.range_succ, ih, sum_range_succ]
  rw [weight,conv,Finset.sum_range,Nat.cast_sum]
  apply sum_congr rfl
  intro i _
  simp [value,i.isLt]

theorem seedPrice_eq (rest : H) (s : State 9) :
    Corner.seedPrice (potential rest) s = 17*D s + potential rest s := by
  rw [Corner.seedPrice,state_weight]
  rfl

def cornerCost (rest : H) (f : Front h) (bot : Bool) :=
  Corner.total (oriented f bot) + Corner.seedPrice (potential rest) (Corner.lastSeed (oriented f bot)) - 3060

theorem cornerCost_eq (rest : H) (f : Front h) (bot : Bool) :
    cornerCost rest f bot =
      17 * (corner (cells f) (offset h bot) 0 + D (seq f bot 10)) + potential rest (seq f bot 10) := by
  rw [cornerCost,oriented_mass,lastSeed_eq,seedPrice_eq,corner]
  ring

def verticalCost (f : Front h) : ℤ :=
  ∑ y ∈ range h, 17 * (5 * line (cells f (9+y)) 0 9 - cells f (9+y) 8 - 19 + cells f (9+y) 9)

theorem verticalCost_eq (f : Front h) :
    verticalCost f = 17 * (5 * box (cells f) 9 0 h 9 - line (transpose (cells f) 8) 9 h
      + line (transpose (cells f) 9) 9 h - 19*h) := by
  simp only [verticalCost,box,line,transpose,← mul_sum,sum_add_distrib,sum_sub_distrib,
    sum_const,card_range,nsmul_eq_mul]
  ring

theorem seedCost_split (rest : H) (f : Front h) :
    seedCost rest f = cornerCost rest f false + verticalCost f + cornerCost rest f true := by
  rw [cornerCost_eq,cornerCost_eq,verticalCost_eq,seedCost,edge,← D_pair]
  simp only [offset,Bool.false_eq_true,if_false,if_true]
  ring

-- Physical row y is zero-based. vX is the value in the tenth column.
def vState (f : Front h) (y : ℕ) :=
  stateOf (Corner.band (oriented f false) y) (Corner.band (oriented f false) (y+1))

def vX (f : Front h) (y : ℕ) := Corner.cell (oriented f false) 10 (y+1)

theorem vCell (f : Front h) (i y : ℕ) (hi : i < 10) :
    (Corner.cell (oriented f false) (i+1) (y+1) : ℤ) = cells f y i := by
  rw [oriented_cell]
  simp only [turn,Bool.false_eq_true,if_false,Corner.cell,Corner.col,
    cells,List.getD_eq_getElem?_getD,List.getElem?_ofFn]
  simp [hi,extend,show i<11 by omega]

theorem vD (f : Front h) (y : ℕ) :
    D (vState f y) = 5*line (cells f y) 0 9 - cells f y 8 - 19 := by
  have hv (i : Fin 9) : ((vState f y).last i).val = Corner.cell (oriented f false) (i.val+1) (y+1) := rfl
  simp only [D,hv,line,Nat.zero_add]
  rw [← Fin.sum_univ_eq_sum_range (cells f y)]
  have hs : (∑ i : Fin 9, (Corner.cell (oriented f false) (i.val+1) (y+1) : ℤ)) =
      ∑ i : Fin 9, cells f y i.val := by
    apply sum_congr rfl
    intro i _
    exact vCell f i.val y (by omega)
  rw [hs,vCell _ _ _ (by decide)]
  rfl

theorem vertical_payment (f : Front h) :
    verticalCost f = ∑ k ∈ range h, 17*(D (vState f (9+k)) + (vX f (9+k):ℤ)) := by
  apply sum_congr rfl
  intro k _
  rw [vD,vX,vCell _ 9 _ (by decide)]

theorem vDeficit (f : Front h) (hf : viable f) (y : ℕ) (hy : y < 9+h+9) (i : Fin 9) :
    (vState f y).need i ≤ ((vState f (y+1)).last i).val + if i.val=8 then vX f y else 0 := by
  let b := oriented f false
  have t := Corner.cross b (oriented_legal f hf false) i.val y (by omega) hy
  have up : (if i.val=0 then 0 else value (Corner.band b (y+1)) (i.val-1)) =
      Corner.cell b i.val (y+1) := by
    by_cases hz : i.val=0
    · rw [hz]
      rfl
    · rw [if_neg hz,value,dif_pos (by omega)]
      change Corner.cell b (i.val-1+1) (y+1) = _
      rw [Nat.sub_add_cancel (by omega)]
  have down : value (Corner.band b (y+1)) (i.val+1) +
      (if i.val=8 then vX f y else 0) = Corner.cell b (i.val+2) (y+1) := by
    by_cases hz : i.val=8
    · rw [hz]
      simp [value,vX,b]
    · rw [if_neg hz,value,dif_pos (by omega), Nat.add_zero]
      rfl
  change cap (Corner.band b (y+1)) i - Corner.cell b (i.val+1) y ≤
    Corner.cell b (i.val+1) (y+2) + _
  rw [cap,up]
  change 2 - (Corner.cell b (i.val+1) (y+1) + _ + _) - _ ≤ _
  omega

theorem vAdj (f : Front h) (hf : viable f) (y : ℕ) (hy : y < 9+h+9) :
    adjacent (vState f y) (vState f (y+1)) ∧ z (vState f y) (vState f (y+1)) ≤ vX f y := by
  refine ⟨⟨?_,rfl⟩,?_⟩
  · intro i hi
    simpa [show i.val ≠ 8 by omega] using vDeficit f hf y hy i
  · have a := vDeficit f hf y hy 8
    rw [if_pos (by decide)] at a
    unfold z
    omega

theorem lower_interface (f : Front h) :
    Corner.band (oriented f true) 9 = (vState f (9+h)).last ∧
    Corner.band (oriented f true) 10 = (vState f (8+h)).last := by
  constructor <;> funext i <;> apply Fin.ext
  · change Corner.cell (oriented f true) (i.val+1) 9 = Corner.cell (oriented f false) (i.val+1) (9+h+1)
    rw [oriented_cell,oriented_cell]
    simp [turn,show 9+h+9+1-9=9+h+1 by omega]
  · change Corner.cell (oriented f true) (i.val+1) 10 = Corner.cell (oriented f false) (i.val+1) (8+h+1)
    rw [oriented_cell,oriented_cell]
    simp [turn,show 9+h+9+1-10=8+h+1 by omega]

theorem lower_query (f : Front h) (hf : viable f) (i : Fin 9) :
    (vState f (8+h)).need i - (if i.val = 8 then vX f (8+h) else 0) ≤
    (Corner.band (oriented f true) 9 i).val := by
  rw [(lower_interface f).1]
  have t := vDeficit f hf (8+h) (by omega) i
  rw [show 8+h+1=9+h by omega] at t
  omega

#print axioms oriented_legal
#print axioms seedCost_split
#print axioms vertical_payment
#print axioms vAdj
#print axioms lower_query
end
end RectangleAudit.Cut

