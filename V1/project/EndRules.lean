import Stencils
namespace Pack
def repairFee : Rule := fun i u d v =>
  let cap := 2 - (cell d + cell u + cell v)
  if need d ≤ cap then cap - need d + (if i=8 then 3 else 4)*cell d else 1040
def openExit : Rule := fun _ _ d _ => cell d + (2 - need d)
def initialFee : Rule := fun i u d v =>
  if need d = 2 - (cell d + cell u + cell v)
    then (if i=8 then 60 else 75)*cell d else 1400
def closedExit : Rule := fun i _ d _ =>
  if i=8 then 30-15*need d else if need d=0 then 720 else 0

def chunk (p : Nat → Bool) (i : Nat) :=
  (List.range 36).all fun j => p (36*i+j)
theorem merge {p : Nat → Bool} (all : ∀ i < 36, chunk p i = true) :
    (List.range 1296).all p = true := by
  apply List.all_eq_true.mpr
  intro k hk
  have u := List.mem_range.mp hk
  have a := List.all_eq_true.mp (all (k/36) (by omega)) (k%36)
    (List.mem_range.mpr (by omega))
  rw [Nat.div_add_mod] at a
  exact a
#print axioms merge
end Pack
