import PatchWrap
namespace RectangleAudit.Rigidity
open Ledger Torus
def row (u v : F) := 3*(u+v)
def col (u v : F) := 4*(u-v)
def diag (f : Pattern) : Pattern := fun u v => f (row u v) (col u v)
def plus (i j : F) := i+2*j
def minus (i j : F) := i-2*j

theorem recover_diag (f : Pattern) (i j : F) :
    diag f (plus i j) (minus i j) = f i j := by
  have e : ∀ a b : Fin 5, row (plus a b) (minus a b) = a ∧
      col (plus a b) (minus a b) = b := by decide +kernel
  rw [diag,(e i j).1,(e i j).2]

theorem balanced {f : Pattern} (h : Wrap f) : Balanced (diag f) := by
  have e : ∀ u v : Fin 5,
      row (u+1) (v+1) = row u v + 1 ∧ col (u+1) (v+1) = col u v ∧
      row (u+4) (v+4) = row u v + 4 ∧ col (u+4) (v+4) = col u v ∧
      row (u+2) (v+3) = row u v ∧ col (u+2) (v+3) = col u v + 1 ∧
      row (u+3) (v+2) = row u v ∧ col (u+3) (v+2) = col u v + 4 := by decide +kernel
  intro u v
  obtain ⟨a,b,c,d,g,k,l,m⟩ := e u v
  unfold diag
  rw [a,b,c,d,g,k,l,m]
  have := h (row u v) (col u v)
  omega

theorem patch_catalog {x : Plane} {m a : Nat} (p : Patch x m a) :
    ∃ f : Pattern, image f ∈ catalog ∧
      ∀ i j : Nat, 8+i+8 < m → j ≤ 8 →
      x (8+i) (a+2+j) = f (plus (phase i) (phase j)) (minus (phase i) (phase j)) := by
  refine ⟨diag (sample x a),(exact_catalog _).mpr ⟨balanced (patch_wrap p),?_⟩,?_⟩
  · intro i j; exact p.nn _ _
  intro i j hi hj
  rw [recover_diag,represent p i j hi hj]

theorem board_lines {m n a : Nat} (b : Board m n) (s : Strip (cells b) m a)
    (ha : 1 ≤ a) (bound : Borders (cells b) m a) (hm : 27 ≤ m) :
    ∃ l r : Line, ∀ i j : Nat, 8+i+8 < m → j ≤ 8 →
      cells b (8+i) (a+2+j) =
        diagram l r (plus (phase i) (phase j)) (minus (phase i) (phase j)) := by
  obtain ⟨f,mem,g⟩ := patch_catalog ⟨fun i j => (digit b i j).1,s,ha,bound,hm⟩
  obtain ⟨e,t⟩ := (exact_catalog f).mp mem
  obtain ⟨l,r,eq⟩ := classify e t
  rw [eq] at g
  exact ⟨l,r,g⟩
#print axioms patch_catalog
#print axioms board_lines
end RectangleAudit.Rigidity
