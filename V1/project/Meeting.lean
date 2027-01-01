import Closure
namespace Meeting
abbrev Row := List Nat
def phases : List (Nat × List Row) := [
 (0,[[0,3,1,0,4,0],[0,4,0,1,3,0],[1,0,3,3,1,1],[1,1,3,3,0,1]]),
 (1,[[1,0,4,0,3,1],[1,3,0,4,0,1],[3,1,1,0,3,3],[3,3,0,1,1,3]]),
 (2,[[0,1,1,3,3,0],[0,3,3,1,1,0],[4,0,1,3,0,4],[4,0,3,1,0,4]]),
 (3,[[1,1,0,3,3,1],[1,3,3,0,1,1],[3,0,4,0,1,3],[3,1,0,4,0,3]]),
 (4,[[0,1,3,0,4,0],[0,4,0,3,1,0],[3,0,1,1,3,3],[3,3,1,1,0,3]])]
def match6 (a b : Row) : Bool :=
  (a.map (· % 3) == b.map (· % 3)) &&
  [1,2,3,4].all fun k =>
    a[k-1]!%3 + a[k]!%3 + a[k+1]!%3 + a[k]!/3 + b[k]!/3 == 2
set_option maxHeartbeats 8000000 in
theorem table : (phases.all fun p => phases.all fun q =>
  p.2.all fun a => q.2.all fun b =>
    (!(match6 a b)) || ((31+p.1+q.1)%5 == 4)) = true := by decide +kernel

theorem residue (p q : Nat × List Row) (a b : Row)
    (hp : p ∈ phases) (hq : q ∈ phases) (ha : a ∈ p.2) (hb : b ∈ q.2)
    (e : match6 a b = true) : (31+p.1+q.1)%5 = 4 := by
  have t := List.all_eq_true.mp (List.all_eq_true.mp (List.all_eq_true.mp
    (List.all_eq_true.mp table p hp) q hq) a ha) b hb
  simpa [e] using t
#print axioms residue
end Meeting
