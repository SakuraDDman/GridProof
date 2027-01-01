import Scores
namespace RectangleAudit.Entropy
open Finset Ledger StripGeneral.Rectangle Band Stationary CutData
noncomputable section
variable {h n k t j : Nat}
def pay (x : Rect h n) (t k : Nat) := ∑ i ∈ range k, flag x (t+i)
theorem pay_succ (x : Rect h n) (t k : Nat) :
    pay x t (k+1) = flag x t + pay x (t+1) k := by
  unfold pay
  rw [sum_range_succ',Nat.add_zero,add_comm]
  simp only [Nat.add_assoc,Nat.add_comm 1]

theorem allSame {x y : Rect h n} (p : Same x y n) : x=y := by
  funext i
  have q := p (i.val+1) i.isLt
  simpa [col,List.getD_eq_getElem?_getD,i.isLt] using q

theorem fiber {X Y : Type} [DecidableEq Y] (s : Finset X) (a : Finset Y)
    (f : X → Y) (c : Y → ℝ) (map : ∀ x ∈ s, f x ∈ a) (nn : ∀ i, 0 ≤ c i)
    (bound : ∀ i, ∀ x ∈ s, f x = i → ((s.filter fun y => f y=i).card:ℝ) ≤ c i) :
    (s.card:ℝ) ≤ ∑ i ∈ a, c i := by
  rw [card_eq_sum_card_fiberwise (s:=s) (t:=a) (f:=f) (fun x hx => map x hx),Nat.cast_sum]
  apply sum_le_sum
  intro i _
  by_cases z : (s.filter fun y => f y=i).Nonempty
  · obtain ⟨x,hx⟩ := z
    exact bound i x (mem_filter.mp hx).1 (mem_filter.mp hx).2
  rw [not_nonempty_iff_eq_empty.mp z,card_empty,Nat.cast_zero]
  exact nn i

def fee (h : Nat) := (Fintype.card (Col (9+h+9)):ℝ)*ceiling^2
def price (h : Nat) := fee h / Growth.rho
def ways (h k j : Nat) := (1+k*price h)^j * Growth.rho^k

theorem rho_pos : 0 < Growth.rho := by unfold Growth.rho; positivity
theorem fee_nn (h : Nat) : 0 ≤ fee h := by unfold fee; positivity
theorem price_nn (h : Nat) : 0 ≤ price h := div_nonneg (fee_nn h) rho_pos.le
theorem ways_pos (h k j : Nat) : 0 < ways h k j := by
  have := price_nn h
  have := rho_pos
  unfold ways; positivity

theorem recurrence (h k j : Nat) :
    Growth.rho * ways h k j + (if j=0 then 0 else fee h * ways h k (j-1)) ≤ ways h (k+1) j := by
  cases j with
  | zero => simp [ways,pow_succ',mul_comm]
  | succ j =>
    simp only [Nat.succ_ne_zero,if_false,Nat.add_sub_cancel,ways,Nat.cast_add,Nat.cast_one]
    have p := price_nn h
    have u := rho_pos
    have z : fee h = Growth.rho * price h := by
      unfold price
      rw [mul_div_cancel₀ _ u.ne']
    rw [z]
    have a : 1+(k:ℝ)*price h ≤ 1+((k:ℝ)+1)*price h := by linarith
    calc
      _ = (1+(k:ℝ)*price h)^j * (1+((k:ℝ)+1)*price h) * Growth.rho^(k+1) := by ring
      _ ≤ _ := by
        rw [pow_succ (1+((k:ℝ)+1)*price h)]
        gcongr
#print axioms recurrence
end
end RectangleAudit.Entropy
