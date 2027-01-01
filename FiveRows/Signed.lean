import Std
namespace Signed

-- Abstract integer linear transfer on a time-independent state space.
-- The sign of an edge may be negative.
structure Transfer (S : Type) where
  step : (S → Int) → S → Int
  sub : ∀ x y i, step (fun j => x j - y j) i = step x i - step y i
  init : step (fun _ => 0) = fun _ => 0
  F : Nat → S → Int
  recF : ∀ m, 1 ≤ m → F (m+1) = step (F m)

def d (x : Nat → Int) (n : Nat) := x (n+25)-x n
def third (x : Nat → Int) (n : Nat) := d (d (d x)) n

variable {S : Type}
def vec (G : Transfer S) (m : Nat) (i : S) := third (fun n => G.F n i) m

theorem move (G : Transfer S) (m : Nat) (hm : 1 ≤ m) :
    vec G (m+1) = G.step (vec G m) := by
  funext i
  have veq : vec G m = fun j =>
      ((G.F (m+75) j - G.F (m+50) j) - (G.F (m+50) j - G.F (m+25) j)) -
      ((G.F (m+50) j - G.F (m+25) j) - (G.F (m+25) j - G.F m j)) := by
    funext j
    simp only [vec, third, d, Nat.add_assoc, Nat.reduceAdd]
  rw [veq]
  simp only [vec, third, d, Nat.add_assoc, Nat.reduceAdd, G.sub]
  rw [G.recF m hm, show m+26 = (m+25)+1 by omega,
      show m+51 = (m+50)+1 by omega, show m+76 = (m+75)+1 by omega,
      G.recF (m+25) (by omega), G.recF (m+50) (by omega), G.recF (m+75) (by omega)]

theorem propagate (G : Transfer S)
    (h : ∀ i, -G.F 64 i + 3*G.F 89 i - 3*G.F 114 i + G.F 139 i = 0)
    (m : Nat) (hm : 64 ≤ m) : vec G m = fun _ => 0 := by
  induction hm with
  | refl =>
    funext i
    have hi := h i
    simp only [vec, third, d, Nat.reduceAdd]
    omega
  | @step m hm ih =>
    exact (move G m (Nat.le_trans (by decide : 1 ≤ 64) hm)).trans (by rw [ih, G.init])

def readout (G : Transfer S) (L : List (Nat × S)) (n : Nat) :=
  (L.map (fun e => G.F (n+e.1) e.2)).sum

theorem terminal (G : Transfer S)
    (h : ∀ i, -G.F 64 i + 3*G.F 89 i - 3*G.F 114 i + G.F 139 i = 0)
    (L : List (Nat × S)) (n : Nat) (hn : 64 ≤ n) :
    third (readout G L) n = 0 := by
  induction L with
  | nil => simp [readout, third, d]
  | cons e L ih =>
    have hi := congrFun (propagate G h (n+e.1) (by omega)) e.2
    simp only [vec, third, d, readout, List.map_cons, List.sum_cons,
      Nat.add_assoc, Nat.reduceAdd] at hi ih ⊢
    simp only [Nat.add_comm e.1] at hi
    omega

theorem zeroTail (f : Nat → Int) (rec3 : ∀ n, 64 ≤ n → third f n = 0)
    (base : ∀ n, 64 ≤ n → n ≤ 138 → f n = 0)
    (n : Nat) (hn : 64 ≤ n) : f n = 0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hb : n ≤ 138
    · exact base n hn hb
    have r := rec3 (n-75) (by omega)
    simp only [third,d,Nat.add_assoc,Nat.reduceAdd] at r
    rw [show n-75+75=n by omega, ih (n-75) (by omega) (by omega),
       ih (n-75+25) (by omega) (by omega), ih (n-75+50) (by omega) (by omega)] at r
    omega

-- Three positive Newton parameters suffice, by monotonicity.
theorem positiveTail (f : Nat → Int) (rec3 : ∀ n, 64 ≤ n → third f n = 0)
    (b : Nat) (hb : 64 ≤ b) (p : 0 < f b) (q : 0 ≤ d f b)
    (r : 0 ≤ d (d f) b) (t : Nat) :
    0 < f (b+25*t) ∧ 0 ≤ d f (b+25*t) ∧ 0 ≤ d (d f) (b+25*t) := by
  induction t with
  | zero => simpa using And.intro p (And.intro q r)
  | succ t ih =>
    have h := rec3 (b+25*t) (by omega)
    rw [Nat.mul_succ, ← Nat.add_assoc]
    simp only [third,d] at h ih ⊢
    omega

#print axioms terminal
#print axioms zeroTail
#print axioms positiveTail
end Signed
