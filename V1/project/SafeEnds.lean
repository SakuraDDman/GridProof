import ConeCheck
namespace RectangleAudit.Cone
open Sparse Diag Pruning
noncomputable section
set_option maxHeartbeats 900000000
set_option maxRecDepth 50000
def safeEnds (r : Nat) : Ends :=
  if r = 3 then (ends r).map fun x => {x with price := -69} else ends r
def safePair (out : Ends) (m : Nat) (v : View) (k b : Nat) (p : Int) :=
  if p > limit m then true else
  decide ((m%5=4 → v.cyc=true ∧ v.dirty=false) ∧ k ∈ queries ∧ b ∈ queries ∧
    limit m - p ≤ slack k ∧ limit m - p ≤ slack b) &&
    (options k).all fun u => (options b).all fun l =>
      let q := p + u.2 + l.2 + surcharge v
      if q > limit m then true else matchesEnd out v u.1 l.1 (p+u.2+l.2)

def safeFinish (j : Nat) (out : Ends) (r : Item) :=
  (List.range 3).all fun x =>
    let e := (costs r.i).stop x
    safePair out (j+19) (advance j r.v (3*(graph r.i).b+x)) r.k e.1 (r.p+e.2)


theorem safe0 : t0.all (safeFinish 40 (safeEnds 4)) = true := by decide +kernel
theorem safe1 : t1.all (safeFinish 41 (safeEnds 0)) = true := by decide +kernel
theorem safe2 : t2.all (safeFinish 42 (safeEnds 1)) = true := by decide +kernel
theorem safe3 : t3.all (safeFinish 43 (safeEnds 2)) = true := by decide +kernel
theorem safe4 : t4.all (safeFinish 44 (safeEnds 3)) = true := by decide +kernel
theorem safe (j : Nat) (l : 40 ≤ j) (u : j < 45) :
    (tables j).all (safeFinish j (safeEnds ((j+19)%5))) = true := by
  rcases (show j=40 ∨ j=41 ∨ j=42 ∨ j=43 ∨ j=44 by omega) with rfl|rfl|rfl|rfl|rfl
  · exact safe0
  · exact safe1
  · exact safe2
  · exact safe3
  · exact safe4
#print axioms safe
end
end RectangleAudit.Cone
