import SmallMove
open Pack RectangleAudit.Matrix StripGeneral.Rectangle
namespace RectangleAudit.Half
variable {m : Nat}
def topLine (s : State m) (k : Nat) := (rest s 0 k).reverse
def botLine (s : State m) (k : Nat) := rest s k 6
def up (s : State m) (k : Nat) := rank (topLine s k)
def lo (s : State m) (k : Nat) := rank (botLine s k)

theorem top_good (s : State m) (k : Nat) (hk : k≤m) : Good 0 2 (topLine s k) := by
  let t := appendCol (appendCol s (full m)) (repair s)
  have z : s = appendCol t s.last := unique_next _ _ (three_edges s s).2.2
  have g := built_good t s.last 0 k (value s.last (0+k))
  rw [built_correct t _ _ _ (by omega),← z] at g

  change Good _ 2 (topLine s k) at g
  generalize topLine s k = u at *
  cases u with
  | nil => trivial
  | cons x xs =>
    rw [Good] at g ⊢
    have b := g.1.2
    refine ⟨⟨g.1.1,by omega⟩,?_⟩
    cases xs with
    | nil => trivial
    | cons y ys =>
      have e := g.2.1.1
      refine ⟨⟨?_,g.2.1.2⟩,g.2.2⟩
      unfold cap at e ⊢
      split at e <;> split <;> omega

theorem top_len (s : State m) (k : Nat) : (topLine s k).length=k := by
  simp [topLine,rest_len]
theorem bot_len (s : State m) (k : Nat) : (botLine s k).length=6 := rest_len _ _ _
theorem bot_good (s : State m) (k : Nat) : Good 0 2 (botLine s k) :=
  rest_good _ _ _ _ (Nat.zero_le _)
theorem low (s : State m) (k : Nat) : lo s k < 6538 := by
  have e := bounded (Nat.le_refl 2) (bot_good s k)
  rw [bot_len,counts.2] at e
  exact e
theorem high (s : State m) (k : Nat) (hk : k≤m) : up s k < count k 0 2 := by
  have e := bounded (Nat.le_refl 2) (top_good s k hk)
  rw [top_len] at e
  exact e

theorem identify {s t : State m} {k : Nat} (h : k+6=m)
    (a : up s k=up t k) (b : lo s k=lo t k) : s=t := by
  have u := unique (Nat.le_refl 2) (top_good s k (by omega)) (top_good t k (by omega))
    ((top_len s k).trans (top_len t k).symm) a
  have v := unique (Nat.le_refl 2) (bot_good s k) (bot_good t k)
    ((bot_len s k).trans (bot_len t k).symm) b
  have r := congrArg List.reverse u
  simp only [topLine,List.reverse_reverse] at r
  unfold botLine at v
  apply same_line
  subst m
  rw [rest_cat,rest_cat,Nat.zero_add,r,v]

def cursor (top : Bool) (s : State m) (b : Col m) (i a n : Nat) :=
  position top (build s b i a 0) (rest s (i+a) (n-a))

theorem build_next (s : State m) (b : Col m) (i a : Nat) :
    push (prev b (i+a)) (value b (i+a)) (build s b i a 0) (down s (i+a)) =
      build s b i (a+1) 0 := by
  simp only [push,val_down,trim_build,build,Nat.sub_zero]

theorem build_head (s : State m) (b : Col m) (i a : Nat) (h : i=0 ∨ 0<a) :
    (first (build s b i a 0)).b = prev b (i+a) := by
  cases a with
  | zero => simp [show i=0 by omega,build,first,prev,empty]
  | succ a => simp [build,first,prev]

theorem one_step {top : Bool} {k i a n j : Nat} {s : State m} {b : Col m} {A B : Rows}
    (e : Edge s (appendCol s b)) (ha : a<n)
    (hi : if top then i=0 else 0<a)
    (hj : j < if top then 6538 else count k 0 2)
    (p : Verified top k a (n-a) A B) :
    small (A (cursor top s b i a n)) j ≤
      small (B (cursor top s b i (a+1) n)) j + 320*value b (i+a) := by
  have g := p _ _ (built_len s b i a 0) (rest_len s (i+a) (n-a))
    (built_good _ _ _ _ _) (rest_good _ _ _ _ (Nat.zero_le _))
  have separate : rest s (i+a) (n-a) =
      down s (i+a) :: rest s (i+(a+1)) (n-(a+1)) := by
    rw [show n-a=n-(a+1)+1 by omega,rest,Nat.add_assoc]
  rw [separate] at g
  have ordinary : (!top && (build s b i a 0).isEmpty) = false := by
    cases top
    · cases a with
      | zero => simp at hi
      | succ a => rfl
    rfl
  have q := plain g (val_le b (i+a)) (edge_cost s b e (i+a)) ordinary hj
  rw [build_head _ _ _ _ (by split at hi <;> omega),build_next] at q
  unfold cursor
  rw [separate]
  exact q
end RectangleAudit.Half

