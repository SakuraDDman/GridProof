import Numeric
namespace Grid.Encoding
open Fast

/-- Given a candidate predecessor cost p, sum multiplicities only at p. -/
def ties (f : Nat → Value) (p : Int) (l : List Nat) : Int :=
  (l.map fun k => if (f k).1 = p then (f k).2 else 0).sum

/-- Keep the tail result intact until a tight edge is encountered. -/
theorem classify (f : Nat → Value) (p : Int) (l : List Nat)
    (lower : ∀ k ∈ l, (f k).2 ≠ 0 → p ≤ (f k).1)
    (pos : ∀ k ∈ l, 0 ≤ (f k).2) :
    (0 < ties f p l ∧ reduce f l = (p,ties f p l)) ∨
    (ties f p l = 0 ∧ ((reduce f l).2 = 0 ∨ p < (reduce f l).1)) := by
  induction l with
  | nil => exact Or.inr ⟨rfl,Or.inl rfl⟩
  | cons k l ih =>
    have a := lower k (by simp)
    have b := pos k (by simp)
    have t := ih (fun j h => lower j (List.mem_cons_of_mem _ h))
      (fun j h => pos j (List.mem_cons_of_mem _ h))
    have add : ties f p (k::l) = (if (f k).1 = p then (f k).2 else 0) + ties f p l := by
      simp [ties]
    rw [add,show reduce f (k::l) = merge (f k) (reduce f l) from rfl]
    rcases t with ⟨h,e⟩|⟨h,e⟩
    · left
      rw [e]
      unfold merge
      by_cases z : (f k).2 = 0
      · simp [z,h]
      have g := a z
      by_cases q : (f k).1 = p
      · simp [q,z,show (0:Int) < (f k).2 + ties f p l by omega,show ties f p l ≠ 0 by omega]
      · simp [q,z,h,show ¬ (f k).1 < p by omega,show ties f p l ≠ 0 by omega]
    · rw [h,Int.add_zero]
      unfold merge
      by_cases z : (f k).2 = 0
      · right
        simp [z,e]
      have g := a z
      by_cases q : (f k).1 = p
      · left
        have r : (reduce f l).2 = 0 ∨ (f k).1 < (reduce f l).1 := by omega
        simp only [if_neg z,if_pos r,if_pos q]
        exact ⟨by omega,Prod.ext q rfl⟩
      · right
        simp only [if_neg q,if_neg z,true_and]
        split
        · exact Or.inr (by omega)
        · split
          · exact Or.inr (by simp only; omega)
          · exact e

theorem tight_step (f : Nat → Value) (v : Nat) (w m : Int)
    (pos : ∀ k ∈ incoming v, 0 ≤ (f k).2)
    (bound : ∀ k ∈ incoming v, (f k).2 ≠ 0 → w - cost (colOf v) ≤ (f k).1)
    (count : ties f (w - cost (colOf v)) (incoming v) = m)
    (live : 0 < m) : step f v = (w,m) := by
  have h := classify f _ _ bound pos
  rw [count] at h
  rcases h with ⟨_,h⟩|⟨h,_⟩
  · rw [step,h,shift,if_neg (show m ≠ 0 by omega)]
    simp
  · omega
#print axioms tight_step
end Grid.Encoding

namespace Grid.Encoding
open Fast

theorem ties_filter (f : Nat → Value) (p : Int) (l : List Nat) :
    ties f p l = ((l.filter (fun k => decide ((f k).1 = p))).map (fun k => (f k).2)).sum := by
  unfold ties
  induction l with
  | nil => rfl
  | cons k l ih =>
    by_cases e : (f k).1 = p <;> simp [e,ih]

theorem unreachable (f : Nat → Value) (v : Nat)
    (h : ∀ k ∈ incoming v, (f k).2 = 0) : step f v = (0,0) := by
  have empty (l : List Nat) (a : ∀ k ∈ l, (f k).2 = 0) : reduce f l = (0,0) := by
    induction l with
    | nil => rfl
    | cons k l ih =>
      change merge (f k) (reduce f l) = (0,0)
      rw [merge,if_pos (a k (by simp))]
      exact ih (fun j m => a j (List.mem_cons_of_mem _ m))
  rw [step,empty _ h]
  rfl
#print axioms ties_filter
#print axioms unreachable
end Grid.Encoding
