import MemoFineProof
namespace RectangleAudit.Fine
open StripGeneral.Rectangle Band Pack Transfer Double Finset
noncomputable section
set_option maxHeartbeats 2000000
variable {m n : Nat} {P : Pack.Fine.Tariff} {M : Layers} {E : Picks}
def cost (P : Pack.Fine.Tariff) (f : Nat → Int) :=
  (∑ i : Fin 9, (P.w i.val : Int) * f i.val) - P.base + (P.inner:Int)*f 9
def Split (P : Pack.Fine.Tariff) (m : Nat) := ∀ f : Nat → Int,
  cost P f + cost P (fun i => f (m-1-i)) =
    300*(5*(∑ i ∈ range m, f i)-2*(m:Int)-2)
def hold (P : Pack.Fine.Tariff) (M : Layers) (s : State 9) := D P s + V P M s
def fits (E : Picks) (p q : Duo) := (p.1,q.1) ∈ E ∧ (p.2,q.2) ∈ E
def checkCuts (E : Picks) (m : Nat) (F : EndPrices) :=
  E.all fun e => E.all fun f => joinCheck m F (e.1,f.1) (e.2,f.2)
def Cuts (E : Picks) (T : PrefixTable m) :=
  ∀ p q, matched m p → hop m p q → fits E p q → ∀ a b : Nat, a<5 → b<5 →
    barrier m ((a+b)%5) < priceAt T a q + priceAt T b (opposite p q)
theorem cuts_ok {F : EndPrices} (T : PrefixTable m)
    (e : ∀ i p, i<5 → F i p = T.lookup (30+i) p)
    (pass : checkCuts E m F = true) : Cuts E T := by
  intro p q ma hp h a b ha hb
  have j := List.all_eq_true.mp (List.all_eq_true.mp pass _ h.1) _ h.2
  change joinCheck m F p q = true at j
  have y : joins m p q = true := by
    simp only [joins,Double.aligned,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true]
    exact ⟨⟨fun i _ => ma i,fun i _ => hp.1 i⟩,hp.2.2.2⟩
  rw [joinCheck,if_pos y] at j
  have u := List.all_eq_true.mp (List.all_eq_true.mp j a (List.mem_range.mpr ha)) b (List.mem_range.mpr hb)
  simpa only [decide_eq_true_eq,compact_eq,e a _ ha,e b _ hb,priceAt,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] using u

variable (lo : 14 ≤ m) (x : Board m n)
theorem lane_cost (P : Pack.Fine.Tariff) (b : Bool) (t : Nat) :
    D P (state lo x b t) + (P.inner:Int)*(innerAt x b t:Int) =
      cost P (fun i => line x t (rowAt m b i)) := by
  have d (i : Fin 9) : value (raw x t) (rowAt m b i.val) = ((state lo x b t).last i).val := by
    rw [← vec_value lo x b t _ i.isLt]
    simp only [value,dif_pos i.isLt]
    rfl
  unfold D cost
  simp_rw [← d]
  rfl

theorem lane_step (v : Validated P M E) (hx : Legal x) (b : Bool) (t : Nat)
    (l : 1 ≤ t) (r : t<n) :
    hold P M (state lo x b t) + penalty P E (state lo x b t) (state lo x b (t+1)) ≤
      cost P (fun i => line x t (rowAt m b i)) + hold P M (state lo x b (t+1)) := by
  obtain ⟨a,d⟩ := move lo x hx b t l r.le
  have g := advance_bound v a
  have u := mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr d) (Int.natCast_nonneg P.inner)
  rw [← lane_cost lo x P b t]
  unfold hold
  omega

theorem lane_last (v : Validated P M E) (hx : Legal x) (b : Bool) (hn : 1 ≤ n) :
    hold P M (state lo x b n) ≤ cost P (fun i => line x n (rowAt m b i)) := by
  have z (i : Fin 9) : (lane lo x b (n+1) i).val = 0 := by
    change (col (h:=0) (stretch lo x) (n+1) (idx 0 b i)).val = 0
    rw [column]
    simp [raw,List.getD_eq_getElem?_getD,blank]
  have a (i : Fin 9) := deficit lo x hx b n hn le_rfl i
  have h : noNeed (state lo x b n) := by
    intro i hi
    have q := a i
    rw [z,if_neg (by omega : i.val ≠ 8)] at q
    omega
  have u := a 8
  rw [z,if_pos (by decide : (8:Fin 9).val=8),Nat.zero_add] at u
  have g := terminal P M _ h v.last
  rw [← lane_cost lo x P b n]
  exact add_le_add_right (g.trans (mul_le_mul_of_nonneg_left (Int.ofNat_le.mpr u)
    (Int.natCast_nonneg P.inner))) _

def running (P : Pack.Fine.Tariff) (M : Layers) (t : Nat) :=
  frontCost x (t-1) + hold P M (state lo x false t) + hold P M (state lo x true t)
theorem book_step (v : Validated P M E) (sp : Split P m) (hx : Legal x)
    (t : Nat) (l : 1 ≤ t) (r : t<n) :
    running lo x P M t + penalty P E (state lo x false t) (state lo x false (t+1)) +
      penalty P E (state lo x true t) (state lo x true (t+1)) ≤ running lo x P M (t+1) := by
  have u := lane_step lo x v hx false t l r
  have w := lane_step lo x v hx true t l r
  have e := sp (line x t)
  simp only [rowAt,Bool.false_eq_true,if_false,if_true] at u w
  have f : frontCost x t = frontCost x (t-1) + charge x t := by
    obtain ⟨a,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : t≠0)
    unfold frontCost
    rw [sum_range_succ,Nat.succ_sub_one]
  unfold running
  rw [Nat.add_sub_cancel,f]
  change _ = charge x t at e
  rw [← e]
  linarith

theorem close_book (v : Validated P M E) (sp : Split P m) (hx : Legal x)
    (hn : 1 ≤ n) : running lo x P M n ≤ frontCost x n := by
  have u := lane_last lo x v hx false hn
  have w := lane_last lo x v hx true hn
  have e := sp (line x n)
  simp only [rowAt,Bool.false_eq_true,if_false,if_true] at u w
  have f : frontCost x n = frontCost x (n-1) + charge x n := by
    obtain ⟨a,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n≠0)
    unfold frontCost
    rw [sum_range_succ,Nat.succ_sub_one]
  unfold running
  change _ = charge x n at e
  rw [f,← e]
  linarith
#print axioms book_step
#print axioms close_book
end
end RectangleAudit.Fine

