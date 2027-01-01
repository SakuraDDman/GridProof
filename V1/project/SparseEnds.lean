import ClosedDone
import ChoiceSound
import Sparse
namespace RectangleAudit.Sparse
open StripGeneral.Rectangle Pack Cut Diag
noncomputable section

def equal9 (r : Digits) (k : Nat) :=
  decide (k < 6^9) && (List.range 9).all fun i => r i == query k i

theorem eq_query {r : Digits} {k : Nat} (c : equal9 r k = true)
    (z : ∀ i, 9 ≤ i → r i = 0) : r = query k := by
  simp only [equal9,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range,
    beq_iff_eq] at c
  funext i
  by_cases hi : i < 9
  · exact c.2 i hi
  have le := Nat.pow_le_pow_right (by decide : 0 < 6) (show 9 ≤ i by omega)
  rw [z i (by omega),query,Nat.div_eq_of_lt (c.1.trans_le le)]


structure Info where
  w : Int
  stop : Nat → Nat × Int
abbrev Costs := Nat → Info

def priceCheck (g : Graph) (v : Costs) (i : Nat) :=
  let n := g i
  decide ((v i).w = W n.s) &&
    (List.range 3).all fun x =>
      let e := (v i).stop x
      equal9 (Angle.drop (Transfer.enc n.s) x) e.1 &&
        decide (e.2 = rate e.1 - 4407 + 17*(x:Int))

def Prices (g : Graph) (v : Costs) := ∀ i<326, priceCheck g v i = true

theorem exact_w {g : Graph} {v : Costs} (ok : Prices g v) {i : Nat} (hi : i<326) :
    (v i).w = W (g i).s := by
  have u := ok i hi
  simp only [priceCheck,Bool.and_eq_true,decide_eq_true_eq] at u
  exact u.1

theorem exact_stop {g : Graph} {v : Costs} (ok : Prices g v) {i x : Nat}
    (hi : i<326) (hx : x<3) :
    Angle.drop (Transfer.enc (g i).s) x = query ((v i).stop x).1 ∧
      ((v i).stop x).2 = rate ((v i).stop x).1 - 4407 + 17*(x:Int) := by
  have u := ok i hi
  simp only [priceCheck,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range] at u
  refine ⟨eq_query (u.2 x hx).1 ?_,(u.2 x hx).2⟩
  intro j hj
  simp [Angle.drop,show j ≠ 8 by omega,Transfer.enc,value,Transfer.req,
      show ¬ j<9 by omega,base]

def rootCheck (g : Graph) (r : Nat × Nat) :=
  let n := g r.1
  equal9 (dual n.s) r.2 &&
    decide (r.1 < 326 ∧ n.floor ≤ rate r.2 - 4407 + 17*Band.D n.s)

def address (s : State 9) := (hi (Transfer.enc s),lo (Transfer.enc s))
def rootsCheck (g : Graph) (rs : List (Nat × Nat)) :=
  rs.all (rootCheck g) &&
    Angle.heads.all fun a => rs.any fun r => address (g r.1).s == a

variable {h : Nat}
theorem start {g : Graph} {rs : List (Nat × Nat)} (ok : rootsCheck g rs = true)
    (f : Front h) (mem : address (VS f 0) ∈ Angle.heads) :
    ∃ r ∈ rs, r.1 < 326 ∧ (g r.1).s = VS f 0 ∧
      Interface (oriented f false) (query r.2) ∧
      (g r.1).floor ≤ rate r.2 - 4407 + 17*Band.D (VS f 0) := by
  simp only [rootsCheck,rootCheck,Bool.and_eq_true,List.all_eq_true,decide_eq_true_eq,
    List.any_eq_true,beq_iff_eq] at ok
  obtain ⟨r,m,e⟩ := ok.2 _ mem
  have eq : (g r.1).s = VS f 0 := Transfer.addr_unique e
  obtain ⟨u,l,c⟩ := ok.1 r m
  rw [eq] at u c
  refine ⟨r,m,l,eq,?_,c⟩
  rw [← eq_query u (by intro i hi; simp [dual,show ¬ i<9 by omega])]
  exact upper f
#print axioms start
#print axioms exact_stop
end
end RectangleAudit.Sparse



