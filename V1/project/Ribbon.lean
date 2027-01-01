import PumpAll
namespace RectangleAudit.Ribbon
open Ledger Pump
def rot (m n : Nat) (x : Plane) : Plane := fun i j => x (m-1-i) (n-1-j)
def pattern (c : Int) (r : Nat) : Int × Int × Int :=
  match r with
  | 0 => (1,0,0)
  | 1 => (0,1,0)
  | 2 => (c,1,0)
  | 3 => (1-c,0,1)
  | _ => (1,0,1)
def phase (s j : Nat) := (j+15-s)%5
def Stripe (x : Plane) (n s : Nat) (c : Int) :=
  ∀ j, 4 ≤ j → j+4<n → (x 0 j,x 1 j,x 2 j) = pattern c (phase s j)
structure Ready (m n : Nat) (x : Plane) (s t : Nat) : Prop where
  seed : Seed m n x
  sl : 6 ≤ s
  su : s ≤ 10
  tl : 6 ≤ t
  tu : t ≤ 10
  top : Stripe x n s 1
  bottom : Stripe (rot m n x) n t 0

variable {x : Plane} {m n s t : Nat}
theorem wider (p : Ready m n x s t) : Ready m (n+5) (extend x) s t := by
  have h := p.seed.hn
  have l := p.su
  have r := p.tu
  refine ⟨grow p.seed,p.sl,p.su,p.tl,p.tu,?_,?_⟩
  · intro j a b
    have e := p.top (idx j) (by unfold idx; split <;> omega) (by unfold idx; split <;> omega)
    rw [show phase s (idx j)=phase s j by unfold phase idx; split <;> omega] at e
    exact e
  intro j a b
  let k := if n+5-1-j<10 then j-5 else j
  have e := p.bottom k (by unfold k; split <;> omega) (by unfold k; split <;> omega)
  rw [show phase t k=phase t j by unfold phase k; split <;> omega] at e
  unfold rot extend
  rw [show idx (n+5-1-j)=n-1-k by unfold idx k; split <;> omega]
  exact e

def up (x : Plane) : Plane := transpose (extend (transpose x))
theorem taller (p : Ready m n x s t) : Ready (m+5) n (up x) s t := by
  have h := p.seed.hm
  refine ⟨flip (grow (flip p.seed)),p.sl,p.su,p.tl,p.tu,p.top,?_⟩
  intro j a b
  unfold rot up transpose extend
  rw [show idx (m+5-1-0)=m-1-0 by unfold idx; split <;> omega,
      show idx (m+5-1-1)=m-1-1 by unfold idx; split <;> omega,
      show idx (m+5-1-2)=m-1-2 by unfold idx; split <;> omega]
  exact p.bottom j a b

def stripeTest (x : Plane) (n s : Nat) (c : Int) :=
  (List.range n).all fun j => decide (4 ≤ j → j+4<n →
    (x 0 j,x 1 j,x 2 j) = pattern c (phase s j))
theorem test_sound {c : Int} (u : stripeTest x n s c = true) : Stripe x n s c := by
  simp only [stripeTest,List.all_eq_true,decide_eq_true_eq,List.mem_range] at u
  exact fun j a b => u j (by omega) a b

def audit (m n s t : Nat) :=
  decide (6 ≤ s ∧ s ≤ 10 ∧ 6 ≤ t ∧ t ≤ 10) &&
  stripeTest (base m n) n s 1 && stripeTest (rot m n (base m n)) n t 0
theorem checked (e : Seed m n (base m n)) (u : audit m n s t = true) :
    Ready m n (base m n) s t := by
  simp only [audit,Bool.and_eq_true,decide_eq_true_eq] at u
  obtain ⟨⟨⟨a,b,c,d⟩,f⟩,g⟩ := u
  exact ⟨e,a,b,c,d,test_sound f,test_sound g⟩
#print axioms wider
#print axioms taller
end RectangleAudit.Ribbon
