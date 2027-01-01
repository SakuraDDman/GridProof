import SmallFamily
namespace RectangleAudit.Small
variable {m : Nat}
def pell : Nat → Nat × Nat
  | 0 => (1,0)
  | n+1 => let p := pell n; (3*p.1+4*p.2, 2*p.1+3*p.2)

def act (row : List (Block m)) (x : Fin 4 → Nat) := (row.map (fun p => x p.2)).sum
theorem act_bound {x y f : Fin 4 → Nat} {a b : Nat}
    (h : ∀ i, x i*a + y i*b ≤ 24*f i) (row : List (Block m)) :
    act row x*a + act row y*b ≤ 24*act row f := by
  induction row with
  | nil => simp [act]
  | cons p ps ih =>
    have e := h p.2
    simp only [act,List.map_cons,List.sum_cons,Nat.add_mul] at *
    omega

def VectorOK (D : Routes m) (x y : Fin 4 → Nat) :=
  (∀ i, x i ≤ 24 ∧ act (D.row i) x = 3*x i + 2*y i ∧
      act (D.row i) y = 4*x i + 3*y i) ∧ 1 ≤ x 0

theorem many {D : Routes m} {x y : Fin 4 → Nat} (ok : VectorOK D x y)
    (r : Fin 5) (k : Nat) (i : Fin 4) :
    x i * (pell k).1 + y i * (pell k).2 ≤ 24*(paths D r k i).length := by
  induction k generalizing i with
  | zero => simpa [pell,paths] using (ok.1 i).1
  | succ k ih =>
    have e := act_bound (f:=fun j => (paths D r k j).length) ih (D.row i)
    rw [(ok.1 i).2.1,(ok.1 i).2.2] at e
    rw [paths,List.length_flatMap,pell]
    simp only [List.length_map]
    unfold act at e
    simp only [Nat.add_mul,Nat.mul_add,Nat.mul_assoc, Nat.mul_comm] at e ⊢
    omega

def M11.x : Fin 4 → Nat := fun i => [17,12,17,24].getD i.val 0
def M11.y : Fin 4 → Nat := fun i => [24,17,24,34].getD i.val 0
def M12.x : Fin 4 → Nat := fun i => [24,17,7,10].getD i.val 0
def M12.y : Fin 4 → Nat := fun i => [34,24,10,14].getD i.val 0
theorem M11.vec : VectorOK M11.routes M11.x M11.y := by unfold VectorOK; decide +kernel
theorem M12.vec : VectorOK M12.routes M12.x M12.y := by unfold VectorOK; decide +kernel

open StripGeneral.Rectangle
def Plenty (m n : Nat) := ∃ (k : Nat) (xs : List (Word m)),
  xs.Nodup ∧ n ≤ 5*k+33 ∧ (pell k).1 ≤ 24*xs.length ∧
  ∀ w ∈ xs, LegalFrom (blank m) w ∧ w.length = n ∧ total w ≤ 20

theorem plenty {D : Routes m} {x y : Fin 4 → Nat} (ok : VectorOK D x y)
    (rows : ∀ i, RowsOK D i) (ends : ∀ r, EndsOK D r) (n : Nat) (hn : 33 ≤ n) :
    Plenty m n := by
  obtain ⟨r,k,u,v,w⟩ := family_ok rows ends n hn
  refine ⟨k,_,u,v,?_,w⟩
  have a := many ok r k 0
  have b := Nat.mul_le_mul_right (pell k).1 ok.2
  rw [Nat.one_mul] at b
  rw [family,List.length_map]
  omega

theorem both (m n : Nat) (hm : m = 11 ∨ m = 12) (hn : 33 ≤ n) : Plenty m n := by
  rcases hm with rfl|rfl
  · exact plenty M11.vec M11.rows M11.ends n hn
  exact plenty M12.vec M12.rows M12.ends n hn

#print axioms both
end RectangleAudit.Small

