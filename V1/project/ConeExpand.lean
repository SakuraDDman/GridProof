import ConeCycle
namespace RectangleAudit.Cone
open Pruning.ReplayStep
noncomputable section
def expand (w : Word) : Nat → Word
  | 0 => w
  | n+1 => w.take 5 ++ expand w n
def gen (v : Word) : Nat → Word
  | 0 => []
  | j+1 => gen v j ++ [v.getD (j%5) 0]

theorem gen5 (v : Word) (hv : v.length=5) : gen v 5 = v := by
  match v with
  | [a,b,c,d,e] => rfl
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | _::_::_::_::_::_::_ =>
    simp at hv

theorem cycle_gen (s : Word) (c : (view s).cyc=true) (h : 5 ≤ s.length) :
    s = gen (s.take 5) s.length := by
  induction s using List.reverseRecOn with
  | nil => simp at h
  | append_singleton l d ih =>
    by_cases b : 5 ≤ l.length
    · rw [update] at c
      simp only [advance,Bool.and_eq_true,(ends_view l).1,decide_eq_false (by omega : ¬l.length<5),
        Bool.false_or,beq_iff_eq] at c
      rw [List.take_append_of_le_length b,List.length_append,List.length_singleton,gen,c.2,← ih c.1 b]
    · have e : (l++[d]).length=5 := by simp at h ⊢; omega
      rw [e,List.take_of_length_le e.le,gen5 _ e]

theorem gen_period (v : Word) (hv : v.length=5) (k : Nat) :
    gen v (5+k) = v ++ gen v k := by
  induction k with
  | zero => rw [Nat.add_zero,gen5 v hv,gen,List.append_nil]
  | succ k ih =>
    rw [← Nat.add_assoc,gen,ih,gen,List.append_assoc,show (5+k)%5=k%5 by omega]

theorem cycle_expand (s : Word) (c : (view s).cyc=true) (n : Nat) (len : s.length=6+5*n) :
    s = expand (format6 (view s).top) n := by
  let v := s.take 5
  have hv : v.length=5 := by simp [v]; omega
  have e : ∀ k, gen v (6+5*k) = expand (format6 v) k := by
    intro k
    induction k with
    | zero =>
      change gen v (5+1) = format6 v
      rw [gen,gen5 v hv,format6,List.take_of_length_le hv.le]
      cases v <;> rfl
    | succ k ih =>
      rw [show 6+5*(k+1)=5+(6+5*k) by omega,gen_period _ hv,ih,expand]
      have q : (format6 v).take 5=v := by
        rw [format6,List.take_of_length_le hv.le,List.take_append_of_le_length hv.ge,
          List.take_of_length_le hv.le]
      rw [q]
  rw [(ends_view s).1]
  exact (cycle_gen s c (by omega)).trans (by rw [len]; exact e n)
theorem expansion (w : Word) (len : w.length=6) (rep : w=format6 w) (n : Nat) :
    (expand w n).take 6=w ∧ left (expand w n) 0 = left w 0 ∧
    (expand w n).getLastD 0 % 3 = left w 0 ∧
    ∀ a d, a=(w[4]?.getD 0)%3 →
    advanceWord d a (expand w n) = expand (advanceWord d a w) n := by
  match w with
  | [x,b,c,y,z,t] =>
    have et : t=x := by simpa [format6] using rep
    subst t
    induction n with
    | zero =>
      refine ⟨rfl,rfl,by simp [expand,left],fun _ _ _ => rfl⟩
    | succ n ih =>
      refine ⟨?_,rfl,?_,?_⟩
      · cases n <;> rfl
      · rw [expand]
        have ne : expand [x,b,c,y,z,x] n ≠ [] := by cases n <;> simp [expand]
        have eq := ih.2.2.1
        cases hx : expand [x,b,c,y,z,x] n with
        | nil => contradiction
        | cons u us => rw [hx] at eq; simpa using eq
      · intro a d ha
        subst a
        rw [expand,expand,← ih.2.2.2 _ d rfl]
        cases n <;> rfl
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | [_,_,_,_,_] | _::_::_::_::_::_::_::_ =>
    simp at len
#print axioms cycle_expand
#print axioms expansion
end
end RectangleAudit.Cone

