import FitBoard
import RibbonMirror
namespace RectangleAudit.Ribbon
open Ledger Finset
variable {m n s t k : Nat} {x : Plane}
abbrev Choice (k : Nat) := ↥(words k false)
def mix (m n : Nat) (x : Plane) (s t : Nat) (a b : Choice k) :=
  run b.val (rot m n (run a.val x s)) t

theorem intact (p : Ready m n x s t) (a : Choice k) :
    Stripe (rot m n (run a.val x s)) n t 0 := by
  have h := p.seed.hm
  intro j l r
  unfold rot
  rw [fixed _ _ _ _ _ (by omega),fixed _ _ _ _ _ (by omega),fixed _ _ _ _ _ (by omega)]
  exact p.bottom j l r

theorem mix_ok (p : Ready m n x s t) (h : 5*k+15 ≤ n) (a b : Choice k) :
    Fit (mix m n x s t a b) m n ∧ box (mix m n x s t a b) 0 0 m n = target m n := by
  have su := p.su
  have tu := p.tu
  have f := valid a.property (begin p.top p.sl (by omega)) p.sl
    (by omega) p.seed.hm p.seed.ok
  have g := valid b.property (begin (intact p a) p.tl (by omega)) p.tl
    (by omega) p.seed.hm (rotate_fit f.1)
  exact ⟨g.1,g.2.trans ((rotate_sum _ _ _).trans (f.2.trans p.seed.weight))⟩

theorem mix_inj (p : Ready m n x s t) (h : 5*k+15 ≤ n)
    (a b u v : Choice k) (e : ∀ i j, i<m → j<n →
      mix m n x s t a b i j = mix m n x s t u v i j) : a=u ∧ b=v := by
  have hm := p.seed.hm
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

theorem variants (p : Ready m n x s t) (h : 5*k+15 ≤ n)
    (optimal : G m n = target m n) : (words k false).card^2 ≤ A m 0 n := by
  classical
  let F := (feasible m n).filter fun b => wt b = G m n + 0
  let build : Choice k × Choice k → Board m n :=
    fun a => fill (mix_ok p h a.1 a.2).1
  have incl (a : Choice k × Choice k) : build a ∈ F := by
    refine mem_filter.mpr ⟨mem_filter.mpr ⟨mem_univ _,legal _⟩,?_⟩
    rw [optimal,Nat.add_zero]
    exact Int.ofNat_inj.mp ((weight (mix_ok p h a.1 a.2).1).trans (mix_ok p h a.1 a.2).2)
  let embed : Choice k × Choice k → ↥F := fun a => ⟨build a,incl a⟩
  have inj : Function.Injective embed := by
    intro a b same
    have eq : build a = build b := congrArg Subtype.val same
    apply Prod.ext_iff.mpr
    apply mix_inj p h
    intro i j hi hj
    have e := congrArg (fun w => (Corner.cell w (i+1) (j+1) : Int)) eq
    exact (read_fill (mix_ok p h a.1 a.2).1 i j hi hj).symm.trans
      (e.trans (read_fill (mix_ok p h b.1 b.2).1 i j hi hj))
  simpa only [A,F,Fintype.card_prod,Choice,Fintype.card_coe,pow_two] using
    Fintype.card_le_of_injective embed inj
#print axioms variants
end RectangleAudit.Ribbon

