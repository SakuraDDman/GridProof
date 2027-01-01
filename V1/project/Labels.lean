import Ordinary
import EarlyScanCore
namespace RectangleAudit.Label
open StripGeneral.Rectangle CutData
def sym (s : State 9) (i : Fin 9) := (s.last i).val * 3 + s.need i

def codes (s : State 9) := List.ofFn (sym s)
theorem small (s : State 9) (i : Fin 9) : sym s i < 9 := by
  have := s.valid i
  have := cap_le s.last i
  unfold sym
  omega

def num (a : List ℕ) := a.foldl (fun k d => 9*k+d) 0

theorem append_digit (a : List ℕ) (i : ℕ) : num (a ++ [i]) = 9*num a + i := by
  simp [num]

theorem digits_unique (a b : List ℕ) (hl : a.length=b.length)
    (ha : ∀ i ∈ a, i < 9) (hb : ∀ i ∈ b, i < 9) (e : num a = num b) : a=b := by
  induction a using List.reverseRecOn generalizing b with
  | nil => exact (List.length_eq_zero_iff.mp hl.symm).symm
  | append_singleton a i ih =>
    induction b using List.reverseRecOn with
    | nil => simp at hl
    | append_singleton b j _ =>
      rw [append_digit,append_digit] at e
      have := ha i (by simp)
      have := hb j (by simp)
      have u := ih b (by simpa using hl) (fun k h => ha k (by simp [h]))
        (fun k h => hb k (by simp [h])) (by omega)
      rw [u,show i=j by omega]

theorem tag_unique {s t : State 9} (e : tag s = tag t) : s=t := by
  have bound (u : State 9) : ∀ i ∈ codes u, i < 9 := by
    intro i hi
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp hi
    exact small u j
  have he := digits_unique (codes s) (codes t) (by simp [codes]) (bound s) (bound t) e
  have all : sym s = sym t := List.ofFn_injective he
  have eq (i : Fin 9) : s.last i = t.last i ∧ s.need i = t.need i := by
    have a := congrFun all i
    unfold sym at a
    have := s.valid i
    have := t.valid i
    have := cap_le s.last i
    have := cap_le t.last i
    exact ⟨Fin.ext (by omega), by omega⟩
  have l := funext (fun i => (eq i).1)
  have r := funext (fun i => (eq i).2)
  cases s; cases t
  simp only at l r
  subst_vars
  rfl
#print axioms tag_unique
end RectangleAudit.Label

