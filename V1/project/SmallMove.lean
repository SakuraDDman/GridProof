import SmallLines
import SmallSwap
open Pack RectangleAudit.Matrix
namespace RectangleAudit.Half
def position (top : Bool) (l r : Line) : Nat :=
  if top && l.isEmpty then rank r.reverse
  else if !top && r.isEmpty then rank l.reverse
  else rank l * count r.length 0 2 + rank r

def push (p x : Nat) (l : Line) (d : Cell) : Line :=
  ⟨x,2-p-x-d.b⟩::trim x l

def clean (w left right x : Nat) := compare w (fill w 65535) left 0 right (320*x)
theorem clean_ok {w left right x i : Nat} (h : clean w left right x) (hx : x≤2)
    (hi : i<w) : small left i ≤ small right i + 320*x := by
  simpa using read_le (a:=0) (b:=320*x) (x:=left) (y:=right)
    (by decide) (by omega) hi (field_fill w 65535 i (by decide) hi) h

def classStart (n : Nat) (d : Cell) := before n 0 d (opts 0 2)
def adjusted (d : Cell) (x : Nat) : Cell := ⟨d.b,d.d-x⟩
def crossTest (n x : Nat) (d : Cell) (left right : Nat) :=
  clean (count n d.b (cap 0 d))
    (left >>> (16*classStart n d)) (right >>> (16*classStart n (adjusted d x))) x

theorem cross_ok {n x left right : Nat} {d : Cell} {ds : Line}
    (hd : Good 0 2 (d::ds)) (len : ds.length=n)
    (h : crossTest n x d left right) (hx : x≤2) :
    small left (rank (d::ds)) ≤ small right (rank (trim x (d::ds))) + 320*x := by
  rw [Good] at hd
  subst n
  have e := clean_ok h hx (bounded (limit (p:=0) d) hd.2)
  simp only [small,field_down] at e
  exact e

def probe (top : Bool) (k : Nat) (A B : Rows) (l : Line) (d : Cell) (r : Line) (x : Nat) :=
  let left := A (position top l (d::r))
  if d.d ≤ x then
    if !top && l.isEmpty then
      cells.all fun c => crossTest (k-1) x c left
        (B (position top (push c.b x l d) r))
    else clean (if top then 6538 else count k 0 2) left
      (B (position top (push (first l).b x l d) r)) x
  else true

def passes (top : Bool) (k : Nat) (A B : Rows) (l : Line) : Line → Bool
  | [] => true
  | d::r => [0,1,2].all (probe top k A B l d r)

def Verified (top : Bool) (k a t : Nat) (A B : Rows) : Prop :=
  ∀ l r, l.length = a → r.length = t → Good 0 2 l → Good 0 2 r → passes top k A B l r

def scan (top : Bool) (k : Nat) (A B : Rows) (l r : List Line) :=
  l.all fun x => r.all fun y => passes top k A B x y

theorem scan_ok {top : Bool} {k a t : Nat} {A B : Rows}
    (h : scan top k A B (all a 0 2) (all t 0 2)) : Verified top k a t A B := by
  intro l r u v p q
  subst a;subst t
  exact List.all_eq_true.mp (List.all_eq_true.mp h l (listed (by decide) p)) r (listed (by decide) q)

theorem test_at {top : Bool} {k x : Nat} {A B : Rows} {l r : Line} {d : Cell}
    (h : passes top k A B l (d::r)) (hx : x ≤ 2) : probe top k A B l d r x := by
  exact List.all_eq_true.mp h x (by simp; omega)

theorem plain {top : Bool} {k x i : Nat} {A B : Rows} {l r : Line} {d : Cell}
    (h : passes top k A B l (d::r)) (hx : x≤2) (hd : d.d ≤ x)
    (ordinary : (!top && l.isEmpty) = false)
    (hi : i < if top then 6538 else count k 0 2) :
    small (A (position top l (d::r))) i ≤
      small (B (position top (push (first l).b x l d) r)) i + 320*x := by
  have v := test_at h hx
  simp only [probe,if_pos hd,ordinary,Bool.false_eq_true,if_false] at v
  exact clean_ok v hx hi

theorem crossing {k x : Nat} {A B : Rows} {r : Line} {d c : Cell} {cs : Line}
    (h : passes false k A B [] (d::r)) (hx : x≤2) (hd : d.d ≤ x)
    (g : Good 0 2 (c::cs)) (len : (c::cs).length=k) :
    small (A (position false [] (d::r))) (rank (c::cs)) ≤
      small (B (position false (push c.b x [] d) r)) (rank (trim x (c::cs))) + 320*x := by
  have v := test_at h hx
  simp only [probe,if_pos hd,Bool.not_false,List.isEmpty_nil,Bool.and_self] at v
  have u : c ∈ cells := (List.mem_filter.mp (available (by decide : 2≤2) g.1)).1
  exact cross_ok g (by simp [← len]) (List.all_eq_true.mp v c u) hx
#print axioms plain
#print axioms crossing
end RectangleAudit.Half
