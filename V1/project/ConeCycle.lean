import ConeRoot
namespace RectangleAudit.Cone
open Pruning.ReplayData Pruning.ReplayStep EarlyScan
noncomputable section
set_option maxHeartbeats 50000000
set_option maxRecDepth 20000
def sheet (j : Nat) := Early.layer 24 (5+j)
def format6 (s : Word) := s.take 5 ++ [s.headD 0]
def fits (j : Nat) (q : Key × Int) :=
  let s := q.1
  let w := s.2.2
  let l := arcEntry s.1 w
  let r := arcEntry s.2.1 w
  let y := advanceWord (b9 s.2.1) (b9 s.1) w
  decide (q.2 = -69 ∧ w.length=6 ∧ w=format6 w ∧
    b9 s.1 < 3 ∧ b9 s.2.1 < 3 ∧ b9 s.1 = (w[4]?.getD 0)%3 ∧
    2 ≤ l.1 ∧ 2 ≤ r.1 ∧
    ∃ p ∈ Meeting.phases, p.1=(j+4)%5 ∧ w ∈ p.2) &&
  l.2.all fun u => r.2.all fun v =>
    if u.2+v.2 ≤ 2 then decide (((u.1,v.1,y),(-69:Int)) ∈ sheet ((j+1)%5)) else true

theorem fits_all : (List.range 5).all (fun j => (sheet j).all (fits j)) = true := by decide +kernel
theorem fits_start : (safeEnds 4).all (fun q =>
    decide (q.price = -69 ∧ q.top.length=5 ∧
      ((q.a,q.b,format6 q.top),(-69:Int)) ∈ sheet 0)) = true := by decide +kernel
#print axioms fits_all
#print axioms fits_start
end
end RectangleAudit.Cone
