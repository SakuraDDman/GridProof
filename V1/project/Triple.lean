import Front
namespace RectangleAudit.Cut
open StripGeneral.Rectangle Ledger Physical Pruning Pruning.ReplayData Band CutData Finset
noncomputable section
variable {h w : ℕ}
abbrev Triple (h : ℕ) := Board (9+h+9) 3

def triple (x : B h w) (rev : Bool) (k : ℕ) : Triple h :=
  fun i => col x (if i.val=0 then prior w rev k + 1 else
    if i.val=1 then index w rev k + 1 else index w rev (k+1) + 1)

def ok (f : Triple h) := Cross (f 0) (f 1) (f 2)

theorem cross3 (x : B h w) (hx : Legal x) (rev : Bool) (k : ℕ) (hk : k+1<w) :
    ok (triple x rev k) := by
  let t := index w rev k
  have a := Band.cross x hx (t+1) (by omega) (by unfold t index;split <;> omega)
  rw [Nat.add_sub_cancel] at a
  change Cross (col x (prior w rev k+1)) (col x (t+1)) (col x (index w rev (k+1)+1))
  cases rev
  · rw [show prior w false k+1=index w false k by simp [prior,index];omega,
        show index w false (k+1)+1=index w false k+1+1 by simp [index,Nat.add_assoc]]
    exact a
  · rw [show prior w true k+1=index w true k+1+1 by simp [prior,index];omega,
        show index w true (k+1)+1=index w true k by simp [index];omega]
    intro i
    have := a i
    unfold t at *
    omega

def pair (id : Ids) (f : Triple h) (j : ℕ) : Key :=
  (id (seq f false (j+1)), id (seq f true (j+1)), Physical.word (cells f) h (j-1) j)

def pots (rest : H) (f : Triple h) (j : ℕ) :=
  potential rest (seq f false (j+1)) + potential rest (seq f true (j+1))

def charge (rest : H) (f : Triple h) :=
  17*(d (cells f) h 2 + tenth (cells f) h 1 + center (cells f) h 1) +
    pots rest f 2 - pots rest f 1

theorem ordered (w k : ℕ) (rev : Bool) (hk : k+1<w) :
    prior w rev (k+1) = index w rev k := by
  cases rev <;> simp [prior,index] <;> omega

theorem mapped (x : B h w) (rev : Bool) (k : ℕ) (hk : k+1<w)
    (i : ℕ) (hi : i ≤ 1) :
    col (triple x rev k) (i+1) = col x (prior w rev (k+i)+1) ∧
    col (triple x rev k) (i+1+1) = col x (index w rev (k+i)+1) := by
  rw [inside _ i (by omega),inside _ (i+1) (by omega)]
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl
  · exact ⟨rfl,rfl⟩
  · rw [ordered _ _ _ hk]
    exact ⟨rfl,rfl⟩

theorem mapped_state (x : B h w) (rev bot : Bool) (k : ℕ) (hk : k+1<w)
    (i : ℕ) (hi : i ≤ 1) :
    seq (triple x rev k) bot (i+1+1) = atStep x rev bot (k+i) := by
  unfold seq atStep vec
  rw [Nat.add_sub_cancel]
  simp only [(mapped x rev k hk i hi).1,(mapped x rev k hk i hi).2]

theorem mapped_cell {a b : ℕ} (x : Board (9+h+9) a) (y : Board (9+h+9) b)
    (i j : ℕ) (eq : col x (i+1) = col y (j+1)) :
    ∀ r, cells x r i = cells y r j := by
  intro r
  simp only [col,List.getD_cons_succ] at eq
  simp only [cells,eq]

theorem mapped_key (id : Ids) (rest : H) (x : B h w) (rev : Bool) (k : ℕ) (hk : k+1<w)
    (i : ℕ) (hi : i ≤ 1) :
    pair id (triple x rev k) (i+1) = (track x rev id rest).key (k+i) := by
  obtain ⟨a,b⟩ := mapped x rev k hk i hi
  have e : pack (cells (triple x rev k)) i (i+1) =
      pack (cells x) (prior w rev (k+i)) (index w rev (k+i)) := by
    funext t
    simp only [pack,mapped_cell _ _ _ _ a,mapped_cell _ _ _ _ b]
  simp only [pair,Track.key,track,mapped_state _ _ _ _ hk i hi,Physical.word,Nat.add_sub_cancel,e]

theorem mapped_center (x : B h w) (rev : Bool) (k : ℕ) (hk : k+1<w) :
    center (cells (triple x rev k)) h 1 = center (cells x) h (index w rev k) := by
  obtain ⟨a,b⟩ := mapped x rev k hk 0 (by decide)
  have c := (mapped x rev k hk 1 (by decide)).2
  unfold center line transpose
  apply sum_congr rfl
  intro i _
  simp only [excess,show 1-1=0 by decide,show 1+1=2 by decide,
    mapped_cell (triple x rev k) x 0 _ a,mapped_cell (triple x rev k) x 1 _ b,
    mapped_cell (triple x rev k) x 2 _ c,Nat.add_zero]
  cases rev <;> simp only [index,prior,if_true,if_false,Bool.false_eq_true]
  · rw [show 9+k-1=8+k by omega,show 9+(k+1)=9+k+1 by omega]
  · rw [show 9+w-k=8+w-k+1 by omega,show 8+w-(k+1)=8+w-k-1 by omega]
    ring

theorem charge_eq (id : Ids) (rest : H) (x : B h w) (rev : Bool) (k : ℕ) (hk : k+1<w) :
    charge rest (triple x rev k) = (track x rev id rest).delta k := by
  have a := mapped_cell (triple x rev k) x 1 (index w rev k)
    (mapped x rev k hk 0 (by decide)).2
  have b := mapped_cell (triple x rev k) x 2 (index w rev (k+1))
    (mapped x rev k hk 1 (by decide)).2
  rw [charge,Track.delta,mapped_center _ _ _ hk]
  simp only [d,tenth,line,transpose,b,a,pots,track, mapped_state _ _ _ _ hk 0 (by decide),
    mapped_state _ _ _ _ hk 1 (by decide),Nat.add_zero]

#print axioms cross3
#print axioms mapped_key
#print axioms charge_eq
end
end RectangleAudit.Cut
