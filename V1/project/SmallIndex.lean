import Std
namespace RectangleAudit.Half
structure Cell where
  b : Nat
  d : Nat
deriving DecidableEq, Repr
abbrev Line := List Cell
def empty : Cell := ⟨0,0⟩
def cap (p : Nat) (x : Cell) := if x.d=0 then 2 else 2-p-x.b-x.d
def first (l : Line) := l.headD empty
def legal (p r : Nat) (x : Cell) : Prop := x.b ≤ r ∧ x.d ≤ 2-p-x.b
instance (p r : Nat) (x : Cell) : Decidable (legal p r x) := by unfold legal; infer_instance
def Good (p r : Nat) : Line → Prop
  | [] => True
  | x::xs => legal p r x ∧ Good x.b (cap p x) xs

def cells : Line := [⟨0,0⟩,⟨0,1⟩,⟨0,2⟩,⟨1,0⟩,⟨1,1⟩,⟨2,0⟩]
def opts (p r : Nat) := cells.filter fun x => decide (legal p r x)
def all : Nat → Nat → Nat → List Line
  | 0, _, _ => [[]]
  | n+1, p, r => (opts p r).flatMap fun x => (all n x.b (cap p x)).map (x::·)
def count : Nat → Nat → Nat → Nat
  | 0, _, _ => 1
  | n+1, p, r => ((opts p r).map fun x => count n x.b (cap p x)).sum

theorem limit {p : Nat} (x : Cell) : cap p x ≤ 2 := by unfold cap; split <;> omega
theorem available {p r : Nat} {x : Cell} (hr : r≤2) (h : legal p r x) : x ∈ opts p r := by
  refine List.mem_filter.mpr ⟨?_,decide_eq_true h⟩
  rcases x with ⟨b,d⟩
  simp [legal] at h
  simp [cells]
  omega

theorem listed {p r : Nat} {l : Line} (hr : r ≤ 2) (h : Good p r l) :
    l ∈ all l.length p r := by
  induction l generalizing p r with
  | nil => simp [all]
  | cons x xs ih =>
    rw [Good] at h
    rw [List.length_cons,all]
    exact List.mem_flatMap.mpr ⟨x,available hr h.1,List.mem_map.mpr ⟨xs,ih (limit (p:=p) x) h.2,rfl⟩⟩

def before (n p : Nat) (x : Cell) (l : Line) :=
  ((l.filter fun y => decide (3*y.b+y.d < 3*x.b+x.d)).map
    fun y => count n y.b (cap p y)).sum
def addr (p : Nat) : Line → Nat
  | [] => 0
  | x::xs => before xs.length p x (opts p 2) + addr x.b xs
def rank := addr 0


def key (x : Cell) := 3*x.b+x.d

theorem capped {p r : Nat} {x : Cell} (hr : r≤2) (h : legal p r x) (n : Nat) :
    before n p x (opts p 2) = before n p x (opts p r) := by
  have w : x.d ≤ 2 := Nat.le_trans h.2 (by omega)
  have xb := h.1
  unfold before opts
  rw [List.filter_filter,List.filter_filter]
  congr 2
  apply List.filter_congr
  intro y hy
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true,decide_eq_true_eq]
  simp only [legal]
  omega

theorem included (n p : Nat) (l : Line) :
    ∀ x ∈ l, before n p x l + count n x.b (cap p x) ≤
        (l.map fun y => count n y.b (cap p y)).sum := by
  intro x
  induction l with
  | nil => simp
  | cons y ys ih =>
    intro h
    rcases List.mem_cons.mp h with rfl|t
    · unfold before
      simp only [List.filter_cons,decide_eq_true_eq,if_neg (Nat.lt_irrefl _),
        List.map_cons,List.sum_cons]
      have le (z : Line) : before n p x z ≤ (z.map fun a => count n a.b (cap p a)).sum := by
        induction z with
        | nil => simp [before]
        | cons a as e =>
          unfold before at *
          simp only [List.filter_cons,List.map_cons,List.sum_cons]
          split <;> (try simp only [List.map_cons,List.sum_cons]) <;> omega
      rw [Nat.add_comm]
      exact Nat.add_le_add_left (le ys) _
    have k := ih t
    unfold before at *
    simp only [List.filter_cons,List.map_cons,List.sum_cons]
    split <;> (try simp only [List.map_cons,List.sum_cons]) <;> omega

theorem bounded {p r : Nat} {l : Line} (hr : r≤2) (h : Good p r l) :
    addr p l < count l.length p r := by
  induction l generalizing p r with
  | nil => simp [addr,count]
  | cons x xs ih =>
    rw [Good] at h
    rw [addr,List.length_cons,count,capped hr h.1]
    exact Nat.lt_of_lt_of_le (Nat.add_lt_add_left (ih (limit (p:=p) x) h.2) _)
      (included _ _ _ _ (available hr h.1))

theorem counts : count 5 0 2 = 1595 ∧ count 6 0 2 = 6538 := by decide +kernel
#print axioms bounded
end RectangleAudit.Half



