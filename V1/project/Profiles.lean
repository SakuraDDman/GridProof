import SparseWord
import ScanLink
namespace RectangleAudit.Sparse
open StripGeneral.Rectangle Cut Diag Pruning
noncomputable section
structure Row where
  i : Nat
  k : Nat
  a : Nat
  p : Int

inductive Rows where
  | leaf (r : Row)
  | fork (key : Nat) (l r : Rows)

def Row.key (r : Row) := (r.a*10077696+r.k)*326+r.i

def Rows.all (f : Row → Bool) : Rows → Bool
  | .leaf r => f r
  | .fork _ l r => l.all f && r.all f

def Rows.get (u : Nat) : Rows → Row
  | .leaf r => r
  | .fork q l r => if u < q then l.get u else r.get u

theorem get_ok {f : Row → Bool} {t : Rows} (ok : t.all f = true) (u : Nat) :
    f (t.get u) = true := by
  induction t with
  | leaf r => exact ok
  | fork q l r il ir =>
    simp only [Rows.all,Bool.and_eq_true] at ok
    rw [Rows.get]
    split
    · exact il ok.1
    exact ir ok.2

def hit (t : Rows) (r : Row) :=
  let v := t.get r.key
  decide (v.i = r.i ∧ v.k = r.k ∧ v.a = r.a ∧ v.p ≤ r.p)

def rootHit (g : Graph) (t : Rows) (r : Nat × Nat) :=
  hit t ⟨r.1,r.2,0,rate r.2-4407+17*Band.D (g r.1).s⟩

def push (g : Graph) (v : Costs) (j : Nat) (t : Rows) (r : Row) :=
  let n := g r.i
  n.edges.all fun e =>
    if r.p + e.cost + (v e.dst).w > -43 then true else
    hit t ⟨e.dst,r.k,r.a+9^j*(3*n.b+e.x),r.p+e.cost⟩

def join (m a u l : Nat) (p : Int) :=
  (Early.data m 0).any fun q =>
    let k := q/100
    decide (k%450410 = u ∧ k/450410%450410 = l ∧ k/450410/450410 = a ∧
      -((q%100 : Nat) : Int) ≤ p)

def pairTest (m a k b : Nat) (p : Int) :=
  if p > limit m then true else
  decide (k ∈ queries ∧ b ∈ queries ∧ limit m - p ≤ slack k ∧ limit m - p ≤ slack b) &&
    (options k).all fun u => (options b).all fun l =>
      if p + u.2 + l.2 > limit m then true else join m a u.1 l.1 (p + u.2 + l.2)

def finish (g : Graph) (v : Costs) (j : Nat) (r : Row) :=
  (List.range 3).all fun x =>
    let e := (v r.i).stop x
    pairTest (9+(j+1)+9) (r.a+9^j*(3*(g r.i).b+x)) r.k e.1 (r.p+e.2)

structure Book (g : Graph) (v : Costs) (rs : List (Nat × Nat)) (t : Nat → Rows) : Prop where
  base : rs.all (rootHit g (t 0)) = true
  step : ∀ j < 44, (t j).all (push g v j (t (j+1))) = true
  last : ∀ j, 2 ≤ j → j < 45 → (t j).all (finish g v j) = true
end
end RectangleAudit.Sparse
