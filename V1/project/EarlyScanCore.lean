import EarlyScanArcs
namespace RectangleAudit.EarlyScan
open Meeting Pruning Pruning.ReplayData Pruning.ReplayStep Early
set_option maxRecDepth 30000
set_option maxHeartbeats 30000000

def Complete (rel : ArcRel) : Prop := ∀ i x j w, rel i x j w →
  (w:ℤ) ≤ ((lookup i).info x).1 → (j,w) ∈ ((lookup i).info x).2

def go (d : ℕ) (cap : ℤ) :
    ℕ → Row → ℤ → (Row → ℤ → Bool) → Bool
  | _, [], p, test => test [] p
  | a, b::xs, p, test =>
    let q := cross a b xs d
    (List.range 3).all fun c =>
      let delta := (17:ℤ)*↑(q+c-2)
      if q+c ≥ 2 ∧ p+delta ≤ cap then
        go d cap (b%3) xs (p+delta) (fun ys v => test ((3*(b%3)+c)::ys) v)
      else true

def pairTest (cap : ℤ) (dest : Table Key) (s : Key) (p : ℤ)
    (l r : ℕ × ℕ) : Bool :=
  let w := p+(l.2:ℤ)+r.2
  if w ≤ cap then
    go (b9 s.2.1) cap (b9 s.1) s.2.2 w fun ys v =>
      dest.any fun t => decide (t.1 = (l.1,r.1,ys) ∧ t.2 ≤ v)
  else true

def topEntry (s : Key) := (lookup s.1).info (left s.2.2 0)
def botEntry (s : Key) := (lookup s.2.1).info ((s.2.2.getLastD 0)%3)

def testRow (cap : ℤ) (dest : Table Key) (x : Key × ℤ) : Bool :=
  decide (b9 x.1.1 < 3 ∧ b9 x.1.2.1 < 3 ∧ cap-x.2 ≤ (topEntry x.1).1 ∧
    cap-x.2 ≤ (botEntry x.1).1) &&
    (topEntry x.1).2.all fun l =>
      (botEntry x.1).2.all fun r => pairTest cap dest x.1 x.2 l r

def check (m : ℕ) : Bool :=
  (List.range 11).all fun k =>
    (layer m k).all (testRow (limit m) (layer m (k+1)))

end RectangleAudit.EarlyScan
