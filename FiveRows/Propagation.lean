import Std

/-!
Ten-step propagation for weighted transfer graphs.

This is an implication from explicitly stated finite equalities and the
dynamic-programming equations for the finite-cost tail. It does not certify
the graph construction or evaluate the 842-state finite equalities.
A predecessor list may repeat a pair to encode edge multiplicity.
Terminal selection uses the same construction with a list of zero-cost edges.
-/
namespace StripPropagation

variable {S : Type}

abbrev Edges (S : Type) := List (S × Int)

/-- The minimum is attained. This interface is used only from width 30,
where all entries of the cost vector must be finite. -/
def Minimum (L : Edges S) (v : S → Int) (b : Int) : Prop :=
  (∀ e ∈ L, b ≤ v e.1 + e.2) ∧ ∃ e ∈ L, v e.1 + e.2 = b

/-- Sum the incoming counts on those edges that attain the target cost. -/
def select (v : S → Int) (b : Int) (f : S → Int) : Edges S → Int
  | [] => 0
  | e :: es => (if v e.1 + e.2 = b then f e.1 else 0) + select v b f es

theorem min_translate {L : Edges S} {v u : S → Int} {b c : Int}
    (hv : Minimum L v b) (hu : Minimum L u c) (h : ∀ i, u i = v i + 23) :
    c = b + 23 := by
  obtain ⟨i, hi, hbi⟩ := hv.2
  obtain ⟨j, hj, hcj⟩ := hu.2
  have hi' := hu.1 i hi
  have hj' := hv.1 j hj
  rw [h] at hi' hcj
  omega

theorem optimal_iff {v u : S → Int} {b c : Int}
    (h : ∀ i, u i = v i + 23) (hb : c = b + 23) (e : S × Int) :
    u e.1 + e.2 = c ↔ v e.1 + e.2 = b := by
  rw [h, hb]
  omega

theorem select_translate {v u : S → Int} {b c : Int}
    (h : ∀ i, u i = v i + 23) (hb : c = b + 23) (f : S → Int) (L : Edges S) :
    select u c f L = select v b f L := by
  induction L with
  | nil => rfl
  | cons e es ih => simp only [select, ih, optimal_iff h hb e]

theorem select_sub (v : S → Int) (b : Int) (f g : S → Int) (L : Edges S) :
    select v b (fun i => f i - g i) L = select v b f L - select v b g L := by
  induction L with
  | nil => rfl
  | cons e es ih =>
    simp only [select, ih]
    split <;> omega

theorem select_zero (v : S → Int) (b : Int) {f : S → Int}
    (h : ∀ i, f i = 0) (L : Edges S) : select v b f L = 0 := by
  induction L with
  | nil => rfl
  | cons e es ih => simp [select, h, ih]

def delta : Nat → (Nat → Int) → Nat → Int
  | 0, f, n => f n
  | r+1, f, n => delta r f (n+10) - delta r f n

/-- The fifth difference agrees with the signed sum used by the checker. -/
theorem delta_five (f : Nat → Int) (n : Nat) :
    delta 5 f n = -f n + 5 * f (n+10) - 10 * f (n+20) +
      10 * f (n+30) - 5 * f (n+40) + f (n+50) := by
  simp only [delta, Nat.add_assoc, Nat.reduceAdd]
  omega

def vecDelta (r : Nat) (F : Nat → S → Int) (n : Nat) (i : S) : Int :=
  delta r (fun m => F m i) n

/-- A single argument covers both transfers and terminal selectors. -/
theorem delta_select (L : Edges S) (V F : Nat → S → Int) (b a : Nat → Int)
    (shift : ∀ n, 30 ≤ n → ∀ i, V (n+10) i = V n i + 23)
    (bshift : ∀ n, 30 ≤ n → b (n+10) = b n + 23)
    (count : ∀ n, 30 ≤ n → a n = select (V n) (b n) (F n) L)
    (r n : Nat) (hn : 30 ≤ n) :
    delta r a n = select (V n) (b n) (vecDelta r F n) L := by
  induction r generalizing n with
  | zero => exact count n hn
  | succ r ih =>
    rw [delta, ih (n+10) (by omega), ih n hn,
      select_translate (shift n hn) (bshift n hn), ← select_sub]
    rfl

/-- Tail recurrence, graph data, and the two scalar readouts. -/
structure Tail (S : Type) where
  incoming : S → Edges S
  terminal : Edges S
  V : Nat → S → Int
  F : Nat → S → Int
  W : Nat → Int
  A : Nat → Int
  stepMin : ∀ n, 30 ≤ n → ∀ i, Minimum (incoming i) (V n) (V (n+1) i)
  stepCount : ∀ n, 30 ≤ n → ∀ i,
    F (n+1) i = select (V n) (V (n+1) i) (F n) (incoming i)
  endMin : ∀ n, 30 ≤ n → Minimum terminal (V n) (W n)
  endCount : ∀ n, 30 ≤ n → A n = select (V n) (W n) (F n) terminal

namespace Tail
variable (G : Tail S)

def CostCheck : Prop := ∀ i, G.V 40 i = G.V 30 i + 23

theorem cost_shift (h : G.CostCheck) (n : Nat) (hn : 30 ≤ n) :
    ∀ i, G.V (n+10) i = G.V n i + 23 := by
  induction hn with
  | refl => exact h
  | @step n hn ih =>

    intro i
    rw [show n.succ + 10 = n + 10 + 1 by omega]
    exact min_translate (G.stepMin n hn i) (G.stepMin (n+10) (Nat.le_trans hn (Nat.le_add_right n 10)) i) ih

theorem weight_shift (h : G.CostCheck) (n : Nat) (hn : 30 ≤ n) :
    G.W (n+10) = G.W n + 23 :=
  min_translate (G.endMin n hn) (G.endMin (n+10) (by omega)) (G.cost_shift h n hn)

/-- The ten finite checks for terminal weights suffice for their full tail. -/
theorem weight_formula (h : G.CostCheck)
    (window : ∀ n, 30 ≤ n → n < 40 → G.W n = (23 * (n : Int) + 26) / 10)
    (n : Nat) (hn : 30 ≤ n) : G.W n = (23 * (n : Int) + 26) / 10 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hs : n < 40
    · exact window n hn hs
    · have hw := G.weight_shift h (n-10) (by omega)
      have hw' := ih (n-10) (by omega) (by omega)
      rw [show n - 10 + 10 = n by omega, hw'] at hw
      omega

theorem step_delta (h : G.CostCheck) (r n : Nat) (hn : 30 ≤ n) (i : S) :
    vecDelta r G.F (n+1) i =
      select (G.V n) (G.V (n+1) i) (vecDelta r G.F n) (G.incoming i) := by
  have hd := delta_select (G.incoming i) G.V G.F
      (fun m => G.V (m+1) i) (fun m => G.F (m+1) i)
      (G.cost_shift h)
      (by
        intro m hm
        change G.V (m+10+1) i = _
        rw [show m+10+1 = m+1+10 by omega]
        exact G.cost_shift h (m+1) (by omega) i)
      (fun m hm => G.stepCount m hm i) r n hn
  rw [← hd]
  clear hd
  induction r generalizing n with
  | zero => rfl
  | succ r ih =>
    unfold vecDelta at *
    rw [delta, delta, show n+1+10 = n+10+1 by omega, ih (n+10) (by omega), ih n hn]

theorem vanish_from (h : G.CostCheck) (r N : Nat) (hN : 30 ≤ N)
    (start : ∀ i, vecDelta r G.F N i = 0) (n : Nat) (hn : N ≤ n) :
    ∀ i, vecDelta r G.F n i = 0 := by
  induction hn with
  | refl => exact start
  | @step n hn ih =>

    intro i
    rw [G.step_delta h r n (Nat.le_trans hN hn) i]
    exact select_zero _ _ ih _

theorem count_vanish (h : G.CostCheck) (r N : Nat) (hN : 30 ≤ N)
    (start : ∀ i, vecDelta r G.F N i = 0) (n : Nat) (hn : N ≤ n) :
    delta r G.A n = 0 := by
  rw [delta_select G.terminal G.V G.F G.W G.A (G.cost_shift h)
    (G.weight_shift h) G.endCount r n (by omega)]
  exact select_zero _ _ (G.vanish_from h r N hN start n hn) _

theorem five_row_propagation (h : G.CostCheck)
    (vector68 : ∀ i, vecDelta 5 G.F 68 i = 0)
    (early : ∀ n, 49 ≤ n → n < 68 → delta 5 G.A n = 0) :
    ∀ n, 49 ≤ n → delta 5 G.A n = 0 := by
  intro n hn
  by_cases hs : n < 68
  · exact early n hn hs
  · exact G.count_vanish h 5 68 (by decide) vector68 n (by omega)

end Tail
#print axioms Tail.five_row_propagation
end StripPropagation

