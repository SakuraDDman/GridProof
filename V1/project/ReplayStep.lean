import ReplayStepBand
namespace RectangleAudit.Pruning.ReplayStep
open Meeting ReplayData
set_option maxRecDepth 20000

def inner (id : ℕ) := (lookup id).col.getLastD 0

def left (ys : Row) (d : ℕ) := (ys.headD d)%3

def cross (a b : ℕ) (xs : Row) (d : ℕ) :=
  a + b/3 + b%3 + left xs d

def advanceWord (d : ℕ) : ℕ → Row → Row
  | _, [] => []
  | a, b::xs => (3*(b%3)+(2-cross a b xs d)) :: advanceWord d (b%3) xs

def forward (s : Key) := advanceWord (inner s.2.1) (inner s.1) s.2.2

def rowCheck (u : Key × ℤ) (t : Table Key) : Bool :=
  let s := u.1
  decide (u.2 = -69 ∧ s.1 ∈ keys ∧ s.2.1 ∈ keys ∧
    (lookup s.1).x = left s.2.2 0 ∧
    (lookup s.2.1).x = (s.2.2.getLastD 0)%3) &&
  (lookup s.1).next.all fun l => (lookup s.2.1).next.all fun r =>
    decide (((l,r,forward s),u.2) ∈ t)

def check (m : ℕ) : Bool :=
  (List.range 5).all fun i =>
    (terminal m i).all fun u => rowCheck u (terminal m (i+1))

set_option maxHeartbeats 40000000 in
theorem checked : ((List.range 8).all fun j => check (24+5*j)) = true := by
  decide +kernel
#print axioms checked
end RectangleAudit.Pruning.ReplayStep
