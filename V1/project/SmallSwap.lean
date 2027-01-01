import SmallTranspose
open Pack
namespace RectangleAudit.Matrix
def segment (n s t : Nat) (A B : Rows) : Prop :=
  ∀ i j, i<n → j<n → field (A (weave s i j)) (weave s j i) =
    field (B (weave t i j)) (weave t j i)
theorem join {n s t u : Nat} {A B C : Rows}
    (a : segment n s t A B) (b : segment n t u B C) : segment n s u A C :=
  fun i j h k => (a i j h k).trans (b i j h k)
theorem transposed {n : Nat} {A B : Rows} (p : segment n 1 n A B)
    (i j : Nat) (hi : i<n) (hj : j<n) : small (A i) j = small (B j) i := by
  have e := p i j hi hj
  simp only [weave,Nat.mod_one,Nat.sub_zero,Nat.add_zero,Nat.mod_eq_of_lt hi,
    Nat.mod_eq_of_lt hj,Nat.sub_self,Nat.zero_add] at e
  rw [small,small,e]

def rangePass (s q : Nat) (A B : Rows) (start len : Nat) : Bool :=
  (List.range len).all fun r => let a := start+r
    if a%(2*s)<s then pair s q A B a else true

theorem check {s q : Nat} {A B : Rows} (hs : 0<s)
    (h : rangePass s q A B 0 (2*s*q)) : segment (2*s*q) s (2*s) A B := by
  refine exchange hs ?_
  intro a ha low
  have u := List.all_eq_true.mp h a (List.mem_range.mpr ha)
  simpa only [Nat.zero_add,if_pos low] using u

def interval (s q : Nat) (A B : Rows) (lo hi : Nat) : Prop :=
  ∀ a, lo≤a → a<hi → a%(2*s)<s → pair s q A B a

theorem part {s q lo hi : Nat} {A B : Rows}
    (h : rangePass s q A B lo (hi-lo)) : interval s q A B lo hi := by
  intro a l r low
  have u := List.all_eq_true.mp h (a-lo) (List.mem_range.mpr (by omega))
  simpa only [Nat.add_sub_of_le l,if_pos low] using u
theorem link {s q lo mid hi : Nat} {A B : Rows}
    (l : interval s q A B lo mid) (r : interval s q A B mid hi) : interval s q A B lo hi := by
  intro a h k
  by_cases z : a<mid
  · exact l a h z
  exact r a (by omega) k

theorem finish {s q : Nat} {A B : Rows} (hs : 0<s)
    (h : interval s q A B 0 (2*s*q)) : segment (2*s*q) s (2*s) A B :=
  exchange hs (fun a => h a (Nat.zero_le _))

#print axioms transposed
#print axioms finish
end RectangleAudit.Matrix
