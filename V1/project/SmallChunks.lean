import SmallLink
namespace RectangleAudit.Half
open RectangleAudit.Small RectangleAudit.Matrix
def feeTest {m : Nat} (D : Graph m) (k : Nat) (H U : Rows) (a b : Nat) : Bool :=
  (List.range (b-a)).all fun j => feeRow m (a+j) (points D k) H U
def Paid {m : Nat} (D : Graph m) (k : Nat) (H U : Rows) (a b : Nat) : Prop :=
  ∀ i, a≤i → i<b → feeRow m i (points D k) H U
theorem payPart {m k a b : Nat} {D : Graph m} {H U : Rows}
    (h : feeTest D k H U a b) : Paid D k H U a b := by
  intro i l r
  have e := List.all_eq_true.mp h (i-a) (List.mem_range.mpr (by omega))
  rwa [Nat.add_sub_of_le l] at e
theorem payJoin {m k a b c : Nat} {D : Graph m} {H U : Rows}
    (h : Paid D k H U a b) (g : Paid D k H U b c) : Paid D k H U a c := by
  intro i l r
  by_cases e : i<b
  · exact h i l e
  exact g i (by omega) r
theorem payAll {m k b : Nat} {D : Graph m} {H U : Rows}
    (h : Paid D k H U 0 b) (e : count k 0 2 = b) : Charges D k H U := by
  intro i g
  rw [e] at g
  exact h i (Nat.zero_le _) g

def slice (l : List Line) (a b : Nat) := (l.drop a).take (b-a)
def chunk (top : Bool) (k : Nat) (A B : Rows) (l r : List Line) (left : Bool) (a b : Nat) :=
  if left then scan top k A B (slice l a b) r else scan top k A B l (slice r a b)

theorem split_slice (l : List Line) {a b c : Nat} (h : a≤b) (g : b≤c) :
    slice l a c = slice l a b ++ slice l b c := by
  unfold slice
  have e := List.take_append_drop (b-a) ((l.drop a).take (c-a))
  rw [List.take_take,Nat.min_eq_left (by omega),List.drop_take,List.drop_drop,
    show a+(b-a)=b by omega,show c-a-(b-a)=c-b by omega] at e
  exact e.symm

theorem chunkJoin {top left : Bool} {k a b c : Nat} {A B : Rows} {l r : List Line}
    (h : chunk top k A B l r left a b) (g : chunk top k A B l r left b c)
    (u : a≤b) (v : b≤c) : chunk top k A B l r left a c := by
  cases left
  · simp only [chunk,Bool.false_eq_true,if_false,scan,List.all_eq_true] at *
    intro x hx y hy
    rw [split_slice r u v] at hy
    exact (List.mem_append.mp hy).elim (h x hx y) (g x hx y)
  simp only [chunk,if_true,scan,List.all_eq_true] at *
  intro x hx
  rw [split_slice l u v] at hx
  exact (List.mem_append.mp hx).elim (h x) (g x)

theorem chunkFinish {top left : Bool} {k a t b : Nat} {A B : Rows}
    (h : chunk top k A B (all a 0 2) (all t 0 2) left 0 b)
    (e : (if left then (all a 0 2).length else (all t 0 2).length) ≤ b) :
    Verified top k a t A B := by
  apply scan_ok
  cases left <;> simp only [chunk,slice,Nat.sub_zero,List.drop_zero,Bool.false_eq_true,if_false,if_true] at *
  · rwa [List.take_of_length_le e] at h
  rwa [List.take_of_length_le e] at h
end RectangleAudit.Half
