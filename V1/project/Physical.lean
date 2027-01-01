import ReplayData
import WindowLedger
namespace RectangleAudit.Physical
open Ledger Pruning Pruning.ReplayData
def index (w : ℕ) (rev : Bool) (k : ℕ) :=
  if rev then 8+w-k else 9+k
def prior (w : ℕ) (rev : Bool) (k : ℕ) :=
  if rev then 9+w-k else 8+k

def word (x : Plane) (h a b : ℕ) := (List.range h).map (pack x a b)
theorem take_word (x : Plane) (h a b : ℕ) (hh : 6 ≤ h) :
    (word x h a b).take 6 = six x a b := by
  rw [word, ← List.map_take,List.take_range,min_eq_left hh]
  rfl

structure Track (x : Plane) (h w : ℕ) (rev : Bool) where
  top : ℕ → ℕ
  bottom : ℕ → ℕ
  pot : ℕ → ℤ

variable {x : Plane} {h w : ℕ} {rev : Bool}
namespace Track
def key (t : Track x h w rev) (k : ℕ) : Key :=
  (t.top k,t.bottom k,word x h (prior w rev k) (index w rev k))

def cost (t : Track x h w rev) (k : ℕ) :=
  if rev then rightCost x h w (w-1-k) k (t.pot k) else leftCost x h k (t.pot k)

def delta (t : Track x h w rev) (k : ℕ) :=
  let j := index w rev k
  17*(d x h (index w rev (k+1)) + tenth x h j + center x h j) +
    t.pot (k+1) - t.pot k

theorem advance (t : Track x h w rev) (k : ℕ) (hk : k+1 < w) :
    t.cost (k+1) = t.cost k + t.delta k := by
  cases rev
  · simp only [cost,delta,index,Bool.false_eq_true,if_false,leftCost]
    rw [Ledger.split _ 9 k 1,single,price]
    ring
  · simp only [cost,delta,index,if_true,rightCost]
    rw [show 9+(w-1-(k+1))+1=8+w-k by omega,
        show 9+(w-1-(k+1))=8+w-(k+1) by omega,
        show 9+(w-1-k)+1=8+w-k+1 by omega,
        show 9+(w-1-k)=8+w-k by omega, Nat.add_comm k 1,
        Ledger.split _ _ 1 k,single,price]
    ring

structure Local (t : Track x h w rev) (sys : System Key) : Prop where
  start : t.cost 0 ≤ limit (9+h+9) → Has sys.init (t.key 0) (t.cost 0)
  mono : ∀ k, k+1<w → 0 ≤ t.delta k
  moves : ∀ k, k+1<w → t.cost (k+1) ≤ limit (9+h+9) →
    ∃ a ∈ sys.edges (t.key k), Safe a ∧ a.dst = t.key (k+1) ∧ a.delta = t.delta k

theorem run {t : Track x h w rev} {sys : System Key} (c : Local t sys)
    (k : ℕ) (hk : k<w) (low : t.cost k ≤ limit (9+h+9)) :
    Run sys k (t.key k) (t.cost k) := by
  induction k with
  | zero => exact .start (c.start low)
  | succ k ih =>
    obtain ⟨a,hm,hs,hd,he⟩ := c.moves k hk low
    rw [advance t k hk] at low ⊢
    have priorCost := c.mono k hk
    rw [← hd, ← he]
    exact .move (ih (by omega) (by omega)) hm hs

def side {t : Track x h w rev} {sys : System Key} (c : Local t sys)
    (k : ℕ) (hk : k<w) (lo : 6 ≤ k) : Side sys (9+h+9) where
  k := k-6
  state := t.key k
  cost := t.cost k
  low a := by
    rw [show 6+(k-6)=k by omega]
    exact run c k hk a

end Track
variable {sys : System Key}
def join (b : Board (9+h+9) (9+w+9)) (hb : Legal b) (mh : 3 ≤ h)
    (view : sys.project = project)
    (l : Track (cells b) h w false) (r : Track (cells b) h w true)
    (cl : l.Local sys) (cr : r.Local sys)
    (i j : ℕ) (hi : 6 ≤ i) (hj : 6 ≤ j) (len : w=i+1+j)
    (zero : center (cells b) h (9+i) = 0)
    (hp : l.pot i + r.pot j + 17*(d (cells b) h (9+i) - tenth (cells b) h (9+i)) ≤ 0) :
    Cut sys (9+h+9) (9+w+9) (wt b) where
  l := Track.side cl i (by omega) hi
  r := Track.side cr j (by omega) hj
  width := by simp only [Track.side]; omega
  budget := by
    simp only [Track.side,Track.cost,if_true,Bool.false_eq_true,if_false]
    rw [show w-1-j=i by omega]
    exact Ledger.budget b hb i j len _ _ hp
  meet hm _ _ := by
    have hh : 6 ≤ h := by omega
    simp only [Track.side,view,project,Track.key,index,prior,if_true,
      Bool.false_eq_true,if_false,take_word _ h _ _ hh]
    rw [show 9+w-j=10+i by omega,show 8+w-j=9+i by omega]
    exact match_board b hb hh (by omega) zero

#print axioms Track.advance
#print axioms Track.run
#print axioms join
end RectangleAudit.Physical
