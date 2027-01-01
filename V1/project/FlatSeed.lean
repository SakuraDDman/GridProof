import RibbonPair
namespace RectangleAudit.Ribbon
open Ledger Pump Finset
structure Flat (m n : Nat) (x : Plane) (s t : Nat) : Prop where
  hm : 14 ≤ m
  hn : 15 ≤ n
  ok : Fit x m n
  hor : ∀ i, i<m → seam (x i)
  weight : box x 0 0 m n = target m n
  bandH : box x 0 5 m 5 = 2*(m:Int)+2
  sl : 6 ≤ s
  su : s ≤ 10
  tl : 6 ≤ t
  tu : t ≤ 10
  top : Stripe x n s 1
  bottom : Stripe (rot m n x) n t 0
variable {m n s t : Nat} {x : Plane}
def flatCheck (n s t : Nat) (x : Plane) :=
  decide (15 ≤ n ∧ 6 ≤ s ∧ s ≤ 10 ∧ 6 ≤ t ∧ t ≤ 10) &&
  ((List.range 14).all fun i => (List.range n).all fun j => decide (good 14 n x i j)) &&
  ((List.range 14).all fun i => decide (seam (x i))) &&
  decide (box x 0 0 14 n = target 14 n ∧ box x 0 5 14 5 = 30) &&
  stripeTest x n s 1 && stripeTest (rot 14 n x) n t 0
theorem flatSound (e : flatCheck n s t x = true) : Flat 14 n x s t := by
  simp only [flatCheck,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,List.mem_range] at e
  obtain ⟨⟨⟨⟨⟨⟨a,b,c,d,f⟩,g⟩,h⟩,i,j⟩,k⟩,l⟩ := e
  exact ⟨le_rfl,a,fun r z hr hz => g r hr z hz,h,i,j,b,c,d,f,test_sound k,test_sound l⟩
theorem flatGrow (p : Flat 14 n x s t) : Flat 14 (n+5) (extend x) s t := by
  have hn := p.hn
  have l := p.su
  have r := p.tu
  refine ⟨p.hm,by omega,?_,?_,?_,?_,p.sl,p.su,p.tl,p.tu,?_,?_⟩
  · intro i j hi hj
    obtain ⟨a,b,c⟩ := p.ok i (idx j) hi (shrink hn hj)
    refine ⟨a,b,?_⟩
    change 2 ≤ x i (idx j) + along (transpose x (idx j)) 14 i +
      along (fun z => x i (idx z)) (n+5) j
    rw [along_extend _ (p.hor i hi) hn j hj]
    exact c
  · intro i hi
    exact ⟨(p.hor i hi).1,rfl⟩
  · rw [extra x _ _ hn,p.weight,p.bandH]
    unfold target
    rw [show (n+5)%5=n%5 by omega]
    split <;> omega
  · rw [stable,p.bandH]
  · intro j a b
    have e := p.top (idx j) (by unfold idx; split <;> omega) (by unfold idx; split <;> omega)
    rw [show phase s (idx j)=phase s j by unfold phase idx; split <;> omega] at e
    exact e
  intro j a b
  let k := if n+5-1-j<10 then j-5 else j
  have e := p.bottom k (by unfold k; split <;> omega) (by unfold k; split <;> omega)
  rw [show phase t k=phase t j by unfold phase k; split <;> omega] at e
  unfold rot extend
  rw [show idx (n+5-1-j)=n-1-k by unfold idx k; split <;> omega]
  exact e


set_option maxRecDepth 30000
set_option maxHeartbeats 600000000
theorem flatStart (n : Nat) (hn : 15 ≤ n) : ∃ x s t, Flat 14 n x s t := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    by_cases cn : 20 ≤ n
    · obtain ⟨x,s,t,p⟩ := ih (n-5) (by omega) (by omega)
      have e : ∃ y s t, Flat 14 (n-5+5) y s t := ⟨_,_,_,flatGrow p⟩
      rwa [show n-5+5=n by omega] at e
    have ns : n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 := by omega
    rcases ns with rfl|rfl|rfl|rfl|rfl
    · exact ⟨Pump.read [6935817,237172,6917517,4862026,711517,6403644,237172,6917517,4862026,711517,6403644,237172,6917517,5394199], 9, 10, flatSound (by decide +kernel)⟩
    · exact ⟨Pump.read [19375633,2134552,19210932,711517,20752551,14586079,2134548,19210933,711517,20752551,14586079,2134548,19210933,5501074], 6, 9, flatSound (by decide +kernel)⟩
    · exact ⟨Pump.read [58126909,6403644,57632800,2134548,62257654,43758238,6403644,57632800,2134548,62257654,43758238,6403644,57632800,16503220], 7, 9, flatSound (by decide +kernel)⟩
    · exact ⟨Pump.read [174380728,19210932,172898401,6403644,186772963,131274711,19210933,172898401,6403644,186772963,131274711,19210933,172898401,49509658], 8, 9, flatSound (by decide +kernel)⟩
    · exact ⟨Pump.read [523142175,57632800,518695200,19210933,560318890,393824133,57632800,518695200,19210933,560318890,393824133,57632800,518695200,148528975], 9, 9, flatSound (by decide +kernel)⟩
#print axioms flatStart
end RectangleAudit.Ribbon
