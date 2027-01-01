import SweepReduction
namespace RectangleAudit.Cone
open Sparse Diag Pruning
noncomputable section
abbrev Word := List Nat

def force (a b c : Nat) := b/3 + a%3 + b%3 + c%3
def slide : Word → Word
  | a::b::c::xs => (3*(b%3)+(2-force a b c)) :: slide (b::c::xs)
  | _ => []
def over : Word → Bool
  | a::b::c::xs => decide (2 < force a b c) || over (b::c::xs)
  | _ => false
def blocked : Nat → Word → Bool
  | 0,_ => false
  | k+1,s => over s || blocked k (slide s)

structure View where
  top : Word
  bot : Word
  dirty : Bool
  cyc : Bool
  deriving DecidableEq

def advance (j : Nat) (v : View) (d : Nat) : View :=
  ⟨if j<5 then v.top ++ [d] else v.top,
   (d::v.bot).take 11,
   v.dirty || (decide (14 ≤ j) && blocked 4 (v.bot.reverse.take 9)),
   v.cyc && (decide (j<5) || (v.top.getD (j%5) 0 == d))⟩

def back : Word → View
  | [] => ⟨[],[],false,true⟩
  | d::ds => advance ds.length (back ds) d

def view (s : Word) := back s.reverse
theorem update (s : Word) (d : Nat) :
    view (s++[d]) = advance s.length (view s) d := by
  simp only [view,List.reverse_append,List.reverse_singleton,List.singleton_append,
    back,List.length_reverse]

structure Item where
  i : Nat
  k : Nat
  v : View
  p : Int
def hash (s : Word) := s.foldl (fun a d => 9*a+d) 0
def Item.key (r : Item) :=
  let v := r.v
  (((((hash v.top * 9^11 + hash v.bot)*2 + v.dirty.toNat)*2 + v.cyc.toNat)*10077696 +
      r.k)*326 + r.i)

inductive Tree where
  | leaf (r : Item)
  | fork (key : Nat) (l r : Tree)
def Tree.all (f : Item → Bool) : Tree → Bool
  | .leaf r => f r
  | .fork _ l r => l.all f && r.all f
def Tree.get (u : Nat) : Tree → Item
  | .leaf r => r
  | .fork q l r => if u < q then l.get u else r.get u

theorem get_ok {f : Item → Bool} {t : Tree} (ok : t.all f = true) (u : Nat) :
    f (t.get u) = true := by
  induction t with
  | leaf r => exact ok
  | fork q l r il ir =>
    simp only [Tree.all,Bool.and_eq_true] at ok
    rw [Tree.get]
    split
    · exact il ok.1
    exact ir ok.2

def hit (t : Tree) (r : Item) :=
  let v := t.get r.key
  decide (v.i = r.i ∧ v.k = r.k ∧ v.v = r.v ∧ v.p ≤ r.p)

def enter (t : Tree) (r : Sparse.Row) :=
  hit t ⟨r.i,r.k,view ((List.range 40).map fun i => r.a / 9^i % 9),r.p⟩

def step (j : Nat) (t : Tree) (r : Item) :=
  let n := graph r.i
  n.edges.all fun e =>
    if r.p+e.cost+(costs e.dst).w > -43 then true else
    hit t ⟨e.dst,r.k,advance j r.v (3*n.b+e.x),r.p+e.cost⟩

structure End where
  a : Nat
  b : Nat
  top : Word
  bot : Word
  price : Int
abbrev Ends := List End
def surcharge (v : View) : Int := if v.dirty then 17 else 0
def matchesEnd (out : Ends) (v : View) (a b : Nat) (p : Int) :=
  out.any fun e => decide (e.a=a ∧ e.b=b ∧ e.top=v.top ∧ e.bot=v.bot.take 5 ∧ e.price ≤ p)
def checkPair (out : Ends) (m : Nat) (v : View) (k b : Nat) (p : Int) :=
  if p > limit m then true else
  decide ((m%5=4 → v.cyc=true ∧ v.dirty=false) ∧ k ∈ queries ∧ b ∈ queries ∧
    limit m - p ≤ slack k ∧ limit m - p ≤ slack b) &&
    (options k).all fun u => (options b).all fun l =>
      let q := p + u.2 + l.2 + surcharge v
      if q > limit m then true else matchesEnd out v u.1 l.1 q

def finish (j : Nat) (out : Ends) (r : Item) :=
  (List.range 3).all fun x =>
    let e := (costs r.i).stop x
    checkPair out (j+19) (advance j r.v (3*(graph r.i).b+x)) r.k e.1 (r.p+e.2)

def stage (j : Nat) := 40+j%5
structure Checks (ts : Nat → Tree) (out : Nat → Ends) : Prop where
  base : f40.all (enter (ts 40)) = true
  push : ∀ j, 40 ≤ j → j < 45 → (ts j).all (step j (ts (stage (j+1)))) = true
  last : ∀ j, 40 ≤ j → j < 45 → (ts j).all (finish j (out ((j+19)%5))) = true
#print axioms update
end
end RectangleAudit.Cone
