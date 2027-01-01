import ThirteenSeed
namespace RectangleAudit.Ribbon.Short
open Ledger Pump Finset
set_option maxHeartbeats 3500000
variable {m n s t k : Nat} {x : Plane} {u : Tile} {c : Int} {b : Bool}
theorem flat_on_block (f : Fit x m n) (a : 6 ≤ s) (b : s+5<n) (h : 13 ≤ m)
    (d : Input x s u c) (i j : Nat) (hi : i≤1) (l : s ≤ j) (r : j ≤ s+4) :
    good m n (edit x s u) i j := by
  obtain ⟨L,_,R,g0,g1,g2,g3,g4⟩ := d
  simp only [pattern,Prod.mk.injEq] at g0 g1 g2 g3 g4
  have ll := (f 1 (s-1) (by omega) (by omega)).1
  have rr := (f 1 (s+5) (by omega) (by omega)).1
  have e : 0 ≤ p u ∧ p u ≤ q u ∧ q u ≤ 1 := by cases u <;> decide
  have nn : j ≠ 0 := by omega
  have ne : j+1 ≠ n := by omega
  unfold good along transpose
  simp only [if_neg nn,if_neg ne]
  rcases (show i=0 ∨ i=1 by omega) with rfl|rfl <;>
    rcases (show j=s ∨ j=s+1 ∨ j=s+2 ∨ j=s+3 ∨ j=s+4 by omega) with q0|q0|q0|q0|q0 <;> subst j <;>
    simp [edit,show s+1+1=s+2 by omega,show s+2+1=s+3 by omega,show s+3+1=s+4 by omega,show s+4+1=s+5 by omega,show 1≠m by omega,show 2≠m by omega,
      show s-1≠s by omega,show s-1≠s+2 by omega,show s-1≠s+3 by omega] <;> omega

theorem flat_fit_edit (f : Fit x m n) (a : 6 ≤ s) (b : s+5<n) (h : 13 ≤ m)
    (d : Input x s u c) : Fit (edit x s u) m n := by
  intro i j hi hj
  by_cases inside : i≤1 ∧ s ≤ j ∧ j ≤ s+4
  · exact flat_on_block f a b h d i j inside.1 inside.2.1 inside.2.2
  have same : edit x s u i j = x i j := outside i j (by omega)
  obtain ⟨v,w,z⟩ := f i j hi hj
  refine ⟨same.symm ▸ v,same.symm ▸ w,?_⟩
  by_cases risk : i=0 ∧ j=s-1 ∧ u=.C
  · obtain ⟨rfl,rfl,rfl⟩ := risk
    have prev : s-1-1=s-2 := by omega
    rw [same,d.left]
    unfold along transpose
    simp only [if_neg (show 0+1≠m by omega),if_neg (show s-1≠0 by omega),
      prev,show s-1+1=s by omega]
    rw [outside 0 (s-2) (by omega),outside 1 (s-1) (by omega),d.guard rfl]
    have := (f 1 (s-1) (by omega) (by omega)).1
    simp [edit,p]; omega
  rw [same]
  apply z.trans
  unfold along transpose
  refine add_le_add (add_le_add le_rfl (add_le_add ?_ ?_)) (add_le_add ?_ ?_)
  · split
    · exact le_rfl
    apply no_drop d; omega
  · split
    · exact le_rfl
    apply no_drop d; omega
  · split
    · exact le_rfl
    apply no_drop d; omega
  · split
    · exact le_rfl
    apply no_drop d
    by_cases e : u=.C
    · have : ¬(i=0 ∧ j=s-1) := fun z => risk ⟨z.1,z.2,e⟩
      omega
    by_cases z : j+1=s
    · exact Or.inr (Or.inr (Or.inr ⟨z,e⟩))
    omega

theorem flat_valid {l : List Tile} (memb : l ∈ words k b) (v : Future x n s b c)
    (a : 6 ≤ s) (r : s+5*k+4<n) (h : 13 ≤ m) (f : Fit x m n) :
    Fit (run l x s) m n ∧ box (run l x s) 0 0 m n = box x 0 0 m n := by
  induction k generalizing x s b l with
  | zero =>
    simp only [words,Finset.mem_singleton] at memb
    subst l; exact ⟨f,rfl⟩
  | succ k ih =>
    obtain ⟨u,t,rfl,g,w⟩ := cases_word memb
    have d := input v (by omega) g
    have e := ih w (after v (by omega) u) (by omega) (by omega)
      (flat_fit_edit f a (by omega) h d)
    exact ⟨e.1,e.2.trans (equal_mass (by omega) (by omega) d)⟩


theorem flat_intact (p : Flat m n x s t) (a : Choice k) :
    Stripe (rot m n (run a.val x s)) n t 0 := by
  have h := p.hm
  intro j l r
  unfold rot
  rw [fixed _ _ _ _ _ (by omega),fixed _ _ _ _ _ (by omega),fixed _ _ _ _ _ (by omega)]
  exact p.bottom j l r

theorem flat_mix_ok (p : Flat m n x s t) (h : 5*k+15 ≤ n) (a b : Choice k) :
    Fit (mix m n x s t a b) m n ∧ box (mix m n x s t a b) 0 0 m n = target m n := by
  have su := p.su
  have tu := p.tu
  have f := flat_valid a.property (begin p.top p.sl (by omega)) p.sl
    (by omega) p.hm p.ok
  have g := flat_valid b.property (begin (flat_intact p a) p.tl (by omega)) p.tl
    (by omega) p.hm (rotate_fit f.1)
  exact ⟨g.1,g.2.trans ((rotate_sum _ _ _).trans (f.2.trans p.weight))⟩

theorem flat_mix_inj (p : Flat m n x s t) (h : 5*k+15 ≤ n)
    (a b u v : Choice k) (e : ∀ i j, i<m → j<n →
      mix m n x s t a b i j = mix m n x s t u v i j) : a=u ∧ b=v := by
  have hm := p.hm
  have su := p.su
  have tu := p.tu
  constructor
  · apply Subtype.ext
    apply distinguish (s:=s) (x:=x) (y:=x) a.property u.property (n:=n) (by omega)
    intro i j hi hj
    have q := e (m-1-i) (n-1-j) (by omega) (by omega)
    unfold mix at q
    rw [fixed _ _ _ _ _ (by omega),fixed _ _ _ _ _ (by omega)] at q
    unfold rot at q
    rw [show m-1-(m-1-i)=i by omega,show n-1-(n-1-j)=j by omega] at q
    exact q
  apply Subtype.ext
  apply distinguish (s:=t) (x:=rot m n (run a.val x s)) (y:=rot m n (run u.val x s))
    b.property v.property (n:=n) (by omega)
  exact fun i j hi hj => e i j (by omega) hj

theorem flat_variants (p : Flat m n x s t) (h : 5*k+15 ≤ n)
    (optimal : G m n = target m n) : (words k false).card^2 ≤ A m 0 n := by
  classical
  let F := (feasible m n).filter fun b => wt b = G m n + 0
  let build : Choice k × Choice k → Board m n :=
    fun a => fill (flat_mix_ok p h a.1 a.2).1
  have incl (a : Choice k × Choice k) : build a ∈ F := by
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _,legal _⟩,?_⟩
    rw [optimal,Nat.add_zero]
    exact Int.ofNat_inj.mp ((weight (flat_mix_ok p h a.1 a.2).1).trans (flat_mix_ok p h a.1 a.2).2)
  let embed : Choice k × Choice k → ↥F := fun a => ⟨build a,incl a⟩
  have inj : Function.Injective embed := by
    intro a b same
    have eq : build a = build b := congrArg Subtype.val same
    apply Prod.ext_iff.mpr
    apply flat_mix_inj p h
    intro i j hi hj
    have e := congrArg (fun w => (Corner.cell w (i+1) (j+1) : Int)) eq
    exact (read_fill (flat_mix_ok p h a.1 a.2).1 i j hi hj).symm.trans
      (e.trans (read_fill (flat_mix_ok p h b.1 b.2).1 i j hi hj))
  simpa only [A,F,Fintype.card_prod,Choice,Fintype.card_coe,pow_two] using
    Fintype.card_le_of_injective embed inj
#print axioms flat_variants

end RectangleAudit.Ribbon.Short

