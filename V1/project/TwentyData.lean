import NarrowStep
namespace RectangleAudit.Twenty
open Pruning Pruning.ReplayData Cut Sparse Diag Pack
noncomputable section
set_option maxHeartbeats 600000000
set_option maxRecDepth 50000
def extra (k : Nat) := k = 5934837 ∨ k = 2661141
def budget (k : Nat) := if k=5934837 ∨ k=2661141 then (9:Int) else slack k
def opts (k : Nat) : List (Nat × Int) := if k=5934837 then [(316845,0),(87383,0)] else
  if k=2661141 then [(358224,0),(180290,0)] else options k
def endTest (k : Nat) : EndTest := fun r p =>
  (opts k).any fun u => u.1 == endpoint r && decide (u.2 ≤ p-rate k)
def valid20 (M : Run) (k : Nat) :=
  scan M route (rate k + budget k) (endTest k) 99 (query k) 0
theorem first : valid20 tables 5934837 = true := by decide +kernel
theorem second : valid20 tables 2661141 = true := by decide +kernel
def qs := 5934837 :: 2661141 :: queries

def start : Table Key := [
  ((154083,180290,[2,0]),-52),
  ((154083,316845,[1,3]),-52),
  ((154083,358224,[2,0]),-52),
  ((154083,87383,[1,3]),-52),
  ((180290,154083,[0,2]),-52),
  ((180290,288681,[0,2]),-52),
  ((288681,180290,[2,0]),-52),
  ((288681,316845,[1,3]),-52),
  ((288681,358224,[2,0]),-52),
  ((288681,87383,[1,3]),-52),
  ((316845,154083,[3,1]),-52),
  ((316845,288681,[3,1]),-52),
  ((358224,154083,[0,2]),-52),
  ((358224,288681,[0,2]),-52),
  ((87383,154083,[3,1]),-52),
  ((87383,288681,[3,1]),-52)]
def at20 (a k b : Nat) (p : Int) :=
  if p > -43 then true else
  decide (k ∈ qs ∧ b ∈ qs ∧ -43 - p ≤ budget k ∧ -43 - p ≤ budget b) &&
    (opts k).all fun u => (opts b).all fun l =>
      if p + u.2 + l.2 > -43 then true else
        start.any fun q => decide (q.1=(u.1,l.1,[a%9,a/9%9]) ∧ q.2 ≤ p+u.2+l.2)
def finish20 (r : Sparse.Row) :=
  (List.range 3).all fun x =>
    let e := (costs r.i).stop x
    at20 (r.a+9^1*(3*(graph r.i).b+x)) r.k e.1 (r.p+e.2)
theorem first20 : f1.all finish20 = true := by decide +kernel
theorem gone : start.all (EarlyScan.testRow (-43) []) = true := by decide +kernel
#print axioms first
#print axioms second
#print axioms first20
#print axioms gone
end
end RectangleAudit.Twenty
