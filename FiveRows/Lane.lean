import Std

/- Draft. Single-lane arithmetic, independent of the packed table.
   Cross-lane extraction and mask multiplication require separate proofs. -/
namespace Grid.Lane

def diff (a p : Nat) := 512 + a - p
def guard (d : Nat) := d / 512 % 2
def hit (d : Nat) := 1 - guard (d - 1)

theorem noBorrow (a p : Nat) (ha : a ≤ 511) (hp : p ≤ 510) :
    2 ≤ diff a p ∧ diff a p < 1024 ∧ diff a p + p = 512 + a := by
  unfold diff
  omega

theorem lower (a p : Nat) (ha : a ≤ 511) (hp : p ≤ 510) :
    guard (diff a p) = 1 ↔ p ≤ a := by
  unfold guard diff
  omega

theorem equality (a p : Nat) (ha : a ≤ 511) (hp : p ≤ 510) (ok : p ≤ a) :
    hit (diff a p) = 1 ↔ a = p := by
  unfold hit guard diff
  omega

theorem dead (a : Nat) (h : a < 510 ∨ a = 511) :
    guard (diff a 510) = 1 ↔ a = 511 := by
  rw [lower a 510 (by omega) (by decide)]
  omega

theorem countBound (s d : Nat) (hs : s ≤ d * 2097151) (hd : d ≤ 1595) :
    s < 4294967296 := by omega

#print axioms noBorrow
#print axioms lower
#print axioms equality
#print axioms dead
#print axioms countBound
end Grid.Lane
