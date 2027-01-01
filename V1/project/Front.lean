import Cut
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band CutData Finset
noncomputable section
variable {h w : ℕ}
abbrev Front (h : ℕ) := Board (9+h+9) 10
def source (w : ℕ) (rev : Bool) (k : ℕ) := if rev then 9+w+9-k else k+1
def front (x : B h w) (rev : Bool) : Front h :=
  fun i => col x (source w rev i.val)

def viable (f : Front h) :=
  ∀ k : Fin 9, Cross (col f k.val) (col f (k.val+1)) (col f (k.val+2))

theorem inside (x : Board (9+h+9) w) (k : ℕ) (hk : k<w) :
    col x (k+1) = x ⟨k,hk⟩ := by
  simp [col,List.getD_eq_getElem?_getD,hk]

theorem front_col (x : B h w) (rev : Bool) (k : ℕ) (hk : k<10) :
    col (front x rev) (k+1) = col x (source w rev k) := by
  rw [inside _ k hk]; rfl

theorem viable_front (x : B h w) (hx : Legal x) (rev : Bool) : viable (front x rev) := by
  intro k
  rw [front_col _ _ k.val (by omega),front_col _ _ (k.val+1) (by omega)]
  have a := Band.cross x hx (source w rev k.val) (by unfold source; split <;> omega)
    (by unfold source; split <;> omega)
  have p : col (front x rev) k.val =
      col x (if rev then source w rev k.val+1 else source w rev k.val-1) := by
    cases e : k.val with
    | zero =>
      cases rev
      · rfl
      · funext i
        simp [source,col,List.getD_eq_getElem?_getD,blank]
    | succ j =>
      rw [front_col _ _ j (by omega)]
      congr 1
      cases rev <;> simp [source]; omega
  rw [p]
  cases rev
  · exact a
  · rw [show source w true (k.val+1) = source w true k.val - 1 by simp [source];omega]
    intro i
    have := a i
    simp only [if_true]
    omega

theorem front_cell (x : B h w) (rev : Bool) (i j : ℕ) (hj : j<10) :
    cells (front x rev) i j = cells x i (source w rev j-1) := by
  have r : ∀ {n : ℕ} (y : Board (9+h+9) n) (a : ℕ),
      cells y i a = (value (col y (a+1)) i : ℤ) := by
    intro n y a; simp only [cells,col,List.getD_cons_succ]
  rw [r,r,front_col _ _ _ hj, Nat.sub_add_cancel (by unfold source; split <;> omega)]

def startCol (w : ℕ) (rev : Bool) := if rev then 9+w else 0
theorem front_mass (x : B h w) (rev : Bool) (i : ℕ) :
    line (cells (front x rev) i) 0 9 = line (cells x i) (startCol w rev) 9 := by
  unfold line
  cases rev
  · apply sum_congr rfl
    intro j hj
    rw [front_cell _ _ _ _ (by have := mem_range.mp hj; omega)]
    simp [source,startCol]
  · rw [← sum_range_reflect (fun j => cells x i (startCol w true+j))]
    apply sum_congr rfl
    intro j hj
    have := mem_range.mp hj
    rw [front_cell _ _ _ _ (by omega)]
    congr 1
    simp only [source,startCol,if_true]
    omega

theorem front_box (x : B h w) (rev : Bool) (i l : ℕ) :
    box (cells (front x rev)) i 0 l 9 = box (cells x) i (startCol w rev) l 9 := by
  unfold box
  simp only [front_mass]

theorem front_d (x : B h w) (rev : Bool) :
    d (cells (front x rev)) h 9 = d (cells x) h (index w rev 0) := by
  have e : source w rev 9-1 = index w rev 0 := by
    cases rev <;> simp [source,index]
  simp only [d,line,transpose,front_cell x rev _ 9 (by decide),e]

theorem front_edge (x : B h w) (rev : Bool) :
    edge (cells (front x rev)) h 0 8 9 =
      edge (cells x) h (startCol w rev) (prior w rev 0) (index w rev 0) := by
  have e : source w rev 9-1 = index w rev 0 := by
    cases rev <;> simp [source,index]
  have a : source w rev 8-1 = prior w rev 0 := by
    cases rev <;> simp [source,prior]
  simp only [edge,corner,front_box]
  simp only [line,transpose,front_cell x rev _ 9 (by decide),
    front_cell x rev _ 8 (by decide),e,a]

theorem front_state (x : B h w) (rev bot : Bool) :
    seq (front x rev) bot 10 = atStep x rev bot 0 := by
  have a : source w rev 8 = prior w rev 0+1 := by
    cases rev <;> simp [source,prior]
  have b : source w rev 9 = index w rev 0+1 := by
    cases rev <;> simp [source,index]
    omega
  unfold seq atStep vec
  simp only [show 10-1=8+1 by decide,show 10=9+1 by decide,
    front_col x rev 8 (by decide),front_col x rev 9 (by decide),a,b]


def seedKey (id : Ids) (f : Front h) : Key :=
  (id (seq f false 10),id (seq f true 10),Physical.word (cells f) h 8 9)
def seedCost (rest : H) (f : Front h) : ℤ :=
  17*(edge (cells f) h 0 8 9 + d (cells f) h 9) +
    (potential rest (seq f false 10) + potential rest (seq f true 10))

theorem key0 (x : B h w) (rev : Bool) (id : Ids) (rest : H) :
    seedKey id (front x rev) = (track x rev id rest).key 0 := by
  have e : source w rev 9-1 = index w rev 0 := by
    cases rev <;> simp [source,index]
  have a : source w rev 8-1 = prior w rev 0 := by
    cases rev <;> simp [source,prior]
  have eq : pack (cells (front x rev)) 8 9 = pack (cells x) (prior w rev 0) (index w rev 0) := by
    funext i
    simp only [pack,
    front_cell x rev _ 9 (by decide),front_cell x rev _ 8 (by decide),e,a]

  simp only [seedKey,front_state,Track.key,track,Physical.word,eq]
theorem cost0 (x : B h w) (rev : Bool) (id : Ids) (rest : H) (hw : 1 ≤ w) :
    seedCost rest (front x rev) = (track x rev id rest).cost 0 := by
  rw [seedCost,front_edge,front_d,front_state,front_state]
  cases rev <;> simp [track,Track.cost,leftCost,rightCost,startCol,index,prior,line]
  rw [show 8+w=9+(w-1) by omega, show 9+(w-1)+1=9+w by omega]

def SeedCheck (sys : System Key) (id : Ids) (rest : H) (h : ℕ) :=
  ∀ f : Front h, viable f → seedCost rest f ≤ limit (9+h+9) →
    Has sys.init (seedKey id f) (seedCost rest f)

theorem initial_coverage {sys : System Key} {id : Ids} {rest : H}
    (check : SeedCheck sys id rest h) (x : B h w) (hx : Legal x) (rev : Bool) (hw : 1 ≤ w)
    (small : (track x rev id rest).cost 0 ≤ limit (9+h+9)) :
    Has sys.init ((track x rev id rest).key 0) ((track x rev id rest).cost 0) := by
  rw [← key0, ← cost0 _ _ _ _ hw]
  apply check _ (viable_front x hx rev)
  rwa [cost0 x rev id rest hw]

#print axioms viable_front
#print axioms key0
#print axioms cost0
#print axioms initial_coverage
end
end RectangleAudit.Cut

