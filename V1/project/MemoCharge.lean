import MemoBridge
namespace RectangleAudit.Double.Rapid
open StripGeneral.Rectangle Band Pack Overlap
noncomputable section
set_option Elab.async false
set_option maxHeartbeats 3000000

def colA (s : State 9) (i : Nat) : Int := if i < 9 then value s.last i else 0
def colB (m : Nat) (s : State 9) (i : Nat) : Int := if i < 9 then 0 else value s.last (m-1-i)
def backA (s : State 9) (i : Nat) : Int := if h : i<9 then prior s ⟨i,h⟩ else 0
def backB (m : Nat) (s : State 9) (i : Nat) : Int :=
  if i < 9 then 0 else if k : m-1-i<9 then prior s ⟨m-1-i,k⟩ else 0

def creditA (m : Nat) (s : State 9) :=
  compactBook s + compactLoss m (colA s) - compactLoss m (backA s)
def creditB (m : Nat) (s : State 9) :=
  compactBook s + compactLoss m (colB m s) - compactLoss m (backB m s)
def feeA (m : Nat) (s : State 9) :=
  1500*((List.range m).map (colA s)).sum - creditA m s
def feeB (m : Nat) (s : State 9) :=
  1500*((List.range m).map (colB m s)).sum - creditB m s

theorem book_eq (s : State 9) : compactBook s = book s := by
  simp [compactBook,book,Weighted.D,Fin.sum_univ_succ,Wide.w]
  ring

theorem line_eq (m : Nat) (p : Duo) :
    readPair m p = fun i => colA p.1 i + colB m p.2 i := by
  funext i
  by_cases h : i < 9 <;> simp [readPair,colA,colB,h]

theorem credit_eq (m : Nat) (p : Duo) :
    creditA m p.1 + creditB m p.2 = balance m p := by
  have f : assumed m p.1 p.2 = fun i => backA p.1 i + backB m p.2 i := by
    funext i
    by_cases h : i<9 <;> simp [assumed,backA,backB,h]
  rw [← compact_eq]
  unfold creditA creditB compact
  rw [line_eq,f]
  simp only [compactLoss]
  ring

theorem fee_eq (m : Nat) (p : Duo) :
    feeA m p.1 + feeB m p.2 - (600*(m:Int)+600) = fare m p - balance m p := by
  have f (a : List Nat) : (a.map (readPair m p)).sum =
      (a.map (colA p.1)).sum + (a.map (colB m p.2)).sum := by
    induction a with
    | nil => simp
    | cons i xs ih =>
      simp only [List.map_cons,List.sum_cons,ih]
      rw [line_eq]
      ring
  rw [← shortFare_eq,← credit_eq]
  unfold shortFare feeA feeB
  rw [f]
  ring
#print axioms fee_eq
end
end RectangleAudit.Double.Rapid
