import WindowsCert
import Tight
namespace Grid.Encoding
open Fast

def optimalSources (n k : Nat) : List Nat :=
  (incoming k).filter (fun u => decide ((cert n u).1 = (cert (n+1) k).1 - cost (colOf k)))

def localCheck (n k : Nat) : Prop :=
  let y := cert (n+1) k
  if y.2 = 0 then y.1 = 0 ∧ ∀ u ∈ incoming k, (cert n u).2 = 0
  else (∀ u ∈ incoming k, (cert n u).2 ≠ 0 → y.1 - cost (colOf k) ≤ (cert n u).1) ∧
    ((optimalSources n k).map (fun u => (cert n u).2)).sum = y.2

theorem nonnegative (n k : Nat) : 0 ≤ (cert n k).2 := Int.natCast_nonneg _

theorem local_sound (n k : Nat) (h : localCheck n k) :
    cert (n+1) k = step (cert n) k := by
  unfold localCheck at h
  dsimp only at h
  split at h
  next e =>
    rw [unreachable _ _ h.2]
    exact Prod.ext h.1 e
  next e =>
    have pos := nonnegative (n+1) k
    symm
    apply tight_step _ _ (cert (n+1) k).1 (cert (n+1) k).2
    · exact fun u _ => nonnegative _ _
    · exact h.1
    · rw [ties_filter]
      exact h.2
    · omega

theorem reduced_formula
    (checks : ∀ n, 1 ≤ n → n < 118 → ∀ k ∈ keys, 243 ≤ k → localCheck n k) :
    (∀ n, 49 ≤ n → IsCount n (StripNewton.byWidth n)) ∧ IsCount 48 154570 :=
  remaining_nonzero fun n a b k hk h => local_sound n k (checks n a b k hk h)
#print axioms reduced_formula
end Grid.Encoding

