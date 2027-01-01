import BandPath
namespace RectangleAudit.Free
open Finset StripGeneral.Rectangle Ledger Band
noncomputable section
variable {m n h w : ℕ}

def flip (x : Board m n) : Board n m := fun i j => x j i

theorem char (l : List (Col m)) (a : Col m) (hl :
    ∀ j < l.length, Cross ((a::l).getD j (blank m)) (l.getD j (blank m))
      (l.getD (j+1) (blank m))) : LegalFrom a l := by
  induction l generalizing a with
  | nil => trivial
  | cons b bs ih =>
    rw [LegalFrom]
    constructor
    · have e := hl 0 (by simp)
      cases bs <;> simpa [List.getD_eq_getElem?_getD] using e
    · apply ih
      intro j hj
      simpa only [List.getD_cons_succ] using hl (j+1) (by simpa using hj)

def atCell (x : Board m n) (i j : ℕ) := value ((List.ofFn x).getD j (blank m)) i

theorem flip_cell (x : Board m n) (i j : ℕ) :
    atCell (flip x) i j = atCell x j i := by
  by_cases a : i < n <;> by_cases b : j < m <;>
    simp [atCell,flip,value,List.getD_eq_getElem?_getD,a,b,blank]

theorem prev (x : Board m n) (i : Fin m) (j : ℕ) :
    (((blank m :: List.ofFn x).getD j (blank m)) i).val =
      if j=0 then 0 else atCell x i.val (j-1) := by
  cases j with
  | zero => simp [List.getD_eq_getElem?_getD,blank]
  | succ j => simp [atCell,value,i.isLt]

theorem flip_legal (x : Board m n) (hx : Legal x) : Legal (flip x) := by
  apply char
  intro j hj i
  rw [List.length_ofFn] at hj
  have e := crossAt (List.ofFn x) (blank _) hx i.val (by simp) ⟨j,hj⟩
  have cv {a b : ℕ} (y : Board a b) (r : Fin a) (k : ℕ) :
      (((List.ofFn y).getD k (blank a)) r).val = atCell y r.val k := by
    simp [atCell,value,r.isLt]
  rw [prev x,cv x,cv x] at e
  rw [prev (flip x),cv (flip x),cv (flip x)]
  have unfoldC {a b : ℕ} (y : Board a b) (k l : ℕ) :
      value ((List.ofFn y).getD k (blank a)) l = atCell y l k := rfl
  rw [unfoldC x,unfoldC x] at e
  rw [unfoldC (flip x),unfoldC (flip x)]
  simp only [flip_cell] at e ⊢
  omega

theorem swap_cells (x : Board m n) : cells (flip x) = transpose (cells x) := by
  funext i j
  exact congrArg (fun k : ℕ => (k : ℤ)) (flip_cell x i j)

def mass9 (b : Col 9) : ℤ := ∑ i : Fin 9, ((b i).val : ℤ)

structure Proof where
  V : ℕ → State 9 → ℤ
  start : ∀ k : ℕ, k < 45 → ∀ a b : Col 9,
    -4 ≤ mass9 a - mass9 b + D (stateOf a b) + V k (stateOf a b)
  finish : ∀ s t, adjacent s t →
    V 0 s ≤ (z s t : ℤ) + mass9 t.last - mass9 s.last
  edge : ∀ k : ℕ, k < 44 → ∀ s t, adjacent s t →
    V (k+1) s ≤ (z s t : ℤ) + D t + V k t

variable (P : Proof) (y : Board (9+w+9) n) (hy : Legal y) (bot : Bool)

include hy in
theorem next (t : ℕ) (lo : 1 ≤ t) (hi : t ≤ n) :
    adjacent (seq y bot t) (seq y bot (t+1)) ∧
      z (seq y bot t) (seq y bot (t+1)) ≤ inner y bot t := by
  refine ⟨⟨?_,?_⟩,?_⟩
  · intro i hi'
    have a := deficit y hy bot t lo hi i
    rw [if_neg (by omega : i.val ≠ 8)] at a
    exact a
  · simp [seq,stateOf,appendCol]
  · have a := deficit y hy bot t lo hi 8
    simp at a
    change (seq y bot t).need 8 - (vec y bot (t+1) 8).val ≤ inner y bot t
    omega

include hy in
theorem tail (k t : ℕ) (lo : 1 ≤ t) (hi : t+k ≤ n) (hk : k < 45) :
    D (seq y bot t) + P.V k (seq y bot t) ≤
    (∑ j ∈ range (k+1), (D (seq y bot (t+j)) + (inner y bot (t+j) : ℤ))) +
    mass9 (vec y bot (t+k+1)) - mass9 (vec y bot (t+k)) := by
  induction k generalizing t with
  | zero =>
    obtain ⟨a,b⟩ := next y hy bot t lo hi
    have e := P.finish _ _ a
    change _ ≤ _ + mass9 (vec y bot (t+1)) - mass9 (vec y bot t) at e
    simp
    omega
  | succ k ih =>
    obtain ⟨a,b⟩ := next y hy bot t lo (by omega)
    have e := P.edge k (by omega) _ _ a
    have r := ih (t+1) (by omega) (by omega) (by omega)
    rw [sum_range_succ']
    have sh (j : ℕ) : t+(j+1) = (t+1)+j := by omega
    rw [Nat.add_zero, sh k]
    have ee : (∑ j ∈ range (k+1), (D (seq y bot (t+(j+1))) + (inner y bot (t+(j+1)) : ℤ))) =
        ∑ j ∈ range (k+1), (D (seq y bot (t+1+j)) + (inner y bot (t+1+j) : ℤ)) := by
      apply sum_congr rfl
      intro j _
      rw [sh j]
    rw [ee]
    simp only [Nat.add_zero]
    omega

theorem vec_line (x : Board (9+h+9) (9+w+9)) (b : Bool) (j : ℕ) :
    mass9 (vec (flip x) b (j+1)) = line (cells x j) (offset w b) 9 := by
  unfold mass9
  rw [mass_col,swap_cells]
  rfl

include P in
theorem side_bound (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (lo : 1 ≤ h) (hi : h ≤ 45) (b : Bool) :
    -4 ≤ freeSide (cells x) h (offset w b) (row w b 8) (row w b 9) := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : h ≠ 0)
  have e := tail P (flip x) (flip_legal x hx) b k 10 (by omega) (by omega) (by omega)
  have a := P.start k (by omega) (vec (flip x) b 9) (vec (flip x) b 10)
  change -4 ≤ mass9 (vec (flip x) b (8+1)) - mass9 (vec (flip x) b (9+1)) +
      D (seq (flip x) b 10) + P.V k (seq (flip x) b 10) at a
  rw [vec_line,vec_line] at a
  have s : ∀ j : ℕ, 10 + j = 9 + j + 1 := by intro j; omega
  have u : ∀ j : ℕ,
      D (seq (flip x) b (10+j)) + (inner (flip x) b (10+j) : ℤ) =
      5 * line (cells x (9+j)) (offset w b) 9 -
      cells x (9+j) (row w b 8) - 19 + cells x (9+j) (row w b 9) := by
    intro j
    rw [s,D_col,inner_cell,swap_cells]
    rfl
  simp only [u,sum_add_distrib,sum_sub_distrib,← mul_sum,sum_const,card_range,nsmul_eq_mul] at e
  rw [vec_line,show 10+k = 8+(k+1)+1 by omega, vec_line] at e
  unfold freeSide box
  simp only [line,transpose] at a e ⊢
  push_cast at e ⊢
  simp only [Nat.succ_eq_add_one] at e ⊢
  omega

include P in
theorem bounds (x : Board (9+h+9) (9+w+9)) (hx : Legal x)
    (lo : 1 ≤ h) (hi : h ≤ 45) :
    -4 ≤ freeSide (cells x) h 0 8 9 ∧
    -4 ≤ freeSide (cells x) h (9+w) (8+w+1) (8+w) := by
  refine ⟨side_bound P x hx lo hi false,?_⟩
  have e := side_bound P x hx lo hi true
  simp only [row,offset,if_true] at e
  rw [show 9+w+8-8=8+w+1 by omega,show 9+w+8-9=8+w by omega] at e
  exact e

#print axioms flip_legal
#print axioms tail
#print axioms bounds

/-- A finite check can work on states alone at both ends. The two extra
boundary costs are exactly the corrections used in UniformGap4. -/
def demand (s : State 9) : ℤ := ∑ i : Fin 9, (s.need i : ℤ)

structure Table where
  V : Fin 45 → State 9 → ℤ
  start : ∀ k s, -4 ≤ mass9 (repair s) - mass9 s.last + D s + V k s
  finish : ∀ s, V 0 s ≤ demand s - mass9 s.last
  edge : ∀ k : Fin 44, ∀ s t, adjacent s t →
    V k.succ s ≤ (z s t : ℤ) + D t + V k.castSucc t

theorem repair_le (a b : Col 9) : mass9 (repair (stateOf a b)) ≤ mass9 a := by
  apply sum_le_sum
  intro i _
  change ((cap b i - (cap b i - (a i).val) : ℕ) : ℤ) ≤ ((a i).val : ℤ)
  omega

theorem demand_le {s t : State 9} (a : adjacent s t) :
    demand s ≤ (z s t : ℤ) + mass9 t.last := by
  have le : demand s ≤ ∑ i : Fin 9,
      ((if i = 8 then (z s t : ℤ) else 0) + ((t.last i).val : ℤ)) := by
    apply sum_le_sum
    intro i _
    by_cases e : i = 8
    · subst i
      simp only [if_true,z]
      omega
    rw [if_neg e]
    have := a.1 i (by omega)
    omega
  simpa [sum_add_distrib,mass9] using le

def Table.toProof (T : Table) : Proof where
  V k := T.V ⟨k % 45, Nat.mod_lt k (by decide)⟩
  start k hk a b := by
    have e := T.start ⟨k % 45, Nat.mod_lt k (by decide)⟩ (stateOf a b)
    change -4 ≤ mass9 (repair (stateOf a b)) - mass9 b + _ + _ at e
    have := repair_le a b
    omega
  finish s t a := by
    have e := T.finish s
    have := demand_le a
    change T.V 0 s ≤ _
    omega
  edge k hk s t a := by
    have ix (i : ℕ) (hi : i < 45) :
        (⟨i % 45, Nat.mod_lt i (by decide)⟩ : Fin 45) = ⟨i,hi⟩ :=
      Fin.ext (Nat.mod_eq_of_lt hi)
    rw [ix (k+1) (by omega), ix k (by omega)]
    exact T.edge ⟨k,hk⟩ s t a

theorem finite_states : Finite (State 9) := by
  apply Finite.of_injective (fun s : State 9 => (s.last,repair s))
  intro s t eq
  obtain ⟨b,g,hg⟩ := s
  obtain ⟨c,r,hr⟩ := t
  simp only [Prod.mk.injEq] at eq
  obtain ⟨rfl,e⟩ := eq
  have er : g = r := by
    funext i
    have a := congrArg Fin.val (congrFun e i)
    change cap b i - g i = cap b i - r i at a
    have := hg i
    have := hr i
    omega
  subst r
  rfl

#print axioms Table.toProof
#print axioms finite_states

end
end RectangleAudit.Free
