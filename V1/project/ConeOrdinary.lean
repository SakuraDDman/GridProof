import SafeEnds
namespace RectangleAudit.Cone
open EarlyScan Pruning.ReplayStep
noncomputable section
set_option maxHeartbeats 50000000
set_option maxRecDepth 20000

def layer (r : Nat) : Nat → Ends
  | 0 => safeEnds r
  | 1 => if r=2 then [⟨317442,141356,[3,3,0,1],[1,0,3,3],-52⟩,
      ⟨141356,317442,[1,0,3,3],[3,3,0,1],-52⟩] else []
  | 2 => if r=2 then [142472,142414,142604].flatMap fun i =>
      [⟨i,322626,[0,1,1],[3,1,1],-52⟩,⟨322626,i,[3,1,1],[0,1,1],-52⟩] else []
  | 3 => if r=2 then [⟨321415,129068,[1,3],[0,3],-52⟩,
      ⟨129068,321415,[0,3],[1,3],-52⟩] else []
  | _ => []

def arcEntry (i : Nat) (s : Word) := (EarlyScan.lookup i).info (left s 0)
def testEnd (n : Nat) (dest : Ends) (q : End) :=
  let l := arcEntry q.a q.top
  let r := arcEntry q.b q.bot
  decide (b9 q.a < 3 ∧ b9 q.b < 3 ∧ -43-q.price ≤ l.1 ∧ -43-q.price ≤ r.1) &&
  l.2.all fun u => r.2.all fun v =>
    let p := q.price + (u.2:Int) + v.2
    if p ≤ -43 then
      go (q.top[n]?.getD 0) (-43) (b9 q.a) (q.top.take n) p fun x c =>
      go (q.bot[n]?.getD 0) (-43) (b9 q.b) (q.bot.take n) c fun y w =>
      dest.any fun t => decide (t.a=u.1 ∧ t.b=v.1 ∧ t.top=x ∧ t.bot=y ∧ t.price ≤ w)
    else true

theorem ordinary_checked : (List.range 4).all (fun r =>
    (List.range 4).all fun j =>
      (layer r j).all (testEnd (4-j) (layer r (j+1)))) = true := by decide +kernel
#print axioms ordinary_checked
end
end RectangleAudit.Cone
