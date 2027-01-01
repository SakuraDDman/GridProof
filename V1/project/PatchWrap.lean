import CleanVertical
import TorusCatalog
namespace RectangleAudit.Rigidity
open Ledger Torus
set_option maxHeartbeats 2500000
def phase (i : Nat) : F := ⟨i%5,by omega⟩
def sample (x : Plane) (a : Nat) : Pattern := fun i j => x (8+i.val) (a+2+j.val)

theorem reduce5 (f : Nat → Int) (n : Nat)
    (step : ∀ k, k+5 ≤ n → f k = f (k+5)) : f (n%5) = f n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases a : n<5
    · rw [Nat.mod_eq_of_lt a]
    have q := ih (n-5) (by omega) (fun k hk => step k (by omega))
    rw [show n%5=(n-5)%5 by omega,q,step _ (by omega),show n-5+5=n by omega]

variable {x : Plane} {m a : Nat}
theorem represent (p : Patch x m a) (i j : Nat) (hi : 8+i+8 < m) (hj : j ≤ 8) :
    sample x a (phase i) (phase j) = x (8+i) (a+2+j) := by
  change x (8+i%5) (a+2+j%5) = _
  have v := reduce5 (fun k => x (8+k) (a+2+j%5)) i (by
    intro k hk
    exact vertical (i:=8+k) p (by omega) (by omega) _ (by omega) (by omega))
  have u := reduce5 (fun k => x (8+i) (a+2+k)) j (by
    intro k hk
    exact horizontal (i:=8+i) p.nn p.s p.ha p.b (by omega) hi _ (by omega) (by omega))
  exact v.trans u

def Wrap (f : Pattern) := ∀ i j, f i j + f (i+4) j + f (i+1) j +
    f i (j+4) + f i (j+1) = 2

theorem patch_wrap (p : Patch x m a) : Wrap (sample x a) := by
  intro i j
  have prev : ∀ r : Fin 5, phase ((r+4 : F).val) = r+4 ∧
      phase ((r+4 : F).val+1) = r ∧ phase ((r+4 : F).val+2) = r+1 := by decide +kernel
  let u := (i+4 : F).val
  let v := (j+4 : F).val
  have hu : u<5 := (i+4 : F).isLt
  have hv : v<5 := (j+4 : F).isLt
  have := p.tall
  have e := p.s (8+(u+1)) (a+2+(v+1)) (by omega) (by omega) (by omega) (by omega)
  unfold excess at e
  rw [show 8+(u+1)-1=8+u by omega,show a+2+(v+1)-1=a+2+v by omega,
      show 8+(u+1)+1=8+(u+2) by omega,show a+2+(v+1)+1=a+2+(v+2) by omega] at e
  have g (k l : Nat) (hk : k≤6) (hl : l≤6) := represent p k l (by omega) (by omega)
  rw [← g (u+1) (v+1) (by omega) (by omega),← g u (v+1) (by omega) (by omega),
      ← g (u+2) (v+1) (by omega) (by omega),← g (u+1) v (by omega) (by omega),
      ← g (u+1) (v+2) (by omega) (by omega)] at e
  unfold u v at e
  rw [(prev i).1,(prev i).2.1,(prev i).2.2,(prev j).1,(prev j).2.1,(prev j).2.2] at e
  omega
#print axioms represent
#print axioms patch_wrap
end RectangleAudit.Rigidity

