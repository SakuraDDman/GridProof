import ClosedChain
import GuardChecks
import Marks
import CutData
namespace RectangleAudit.Transfer
open StripGeneral.Rectangle Pack Band
def address (s : State 9) := (hi (enc s),lo (enc s))
def sources : List (Nat × Nat) := [
  (667,4158),
  (667,4158),
  (63,5832),
  (63,5832),
  (225,3354),
  (69,6714),
  (10,3564),
  (22,4788),
  (22,4788),
  (28,6048),
  (136,5400),
  (270,5299),
  (738,3907),
  (738,3907),
  (666,4159),
  (702,3943),
  (900,1429),
  (864,1465),
  (55,5509),
  (67,6697),
  (235,5515),
  (685,1639),
  (649,1675),
  (703,4123),
  (20,5725),
  (381,3889),
  (21,4789),
  (57,4573),
  (63,5833),
  (219,2095),
  (4,2305),
  (738,3908),
  (330,2709),
  (648,1677),
  (798,1317),
  (798,1317),
  (762,1353),
  (972,63),
  (972,63),
  (864,1467),
  (1116,69),
  (115,2919),
  (133,5403),
  (121,3249),
  (3,2307),
  (405,1299),
  (117,1983),
  (9,3567),
  (123,3243),
  (327,693),
  (327,693),
  (219,2097),
  (333,1953),
  (225,3357),
  (687,705),
  (657,2001),
  (11,2415),
  (324,694),
  (378,3898),
  (540,1420),
  (684,1642),
  (684,1642),
  (798,1318),
  (1008,28),
  (972,64),
  (900,1432),
  (325,1630),
  (402,1307)]
set_option maxHeartbeats 120000000
set_option maxRecDepth 24000
theorem exact_sources : sources = CutData.selected.map (fun p => address p.1) := by decide +kernel
theorem exceptions : withExceptions (Closed.layers 0) (Closed.layers 9) sources = true := by decide +kernel

def authorized (s : State 9) (r : Digits) : Bool :=
  CutData.selected.any fun p =>
    CutData.tag p.1 == CutData.tag s && CutData.tag p.2 == tagOf r

noncomputable def exits (s : State 9) : Bool :=
  search 15 Closed.layers 3 (price (Closed.layers 9) (enc s) + 285)
    (authorized s) 9 (enc s) 0

theorem covered_exits : CutData.selected.all (fun p => exits p.1) = true := by decide +kernel
#print axioms exact_sources
#print axioms exceptions
#print axioms covered_exits
end RectangleAudit.Transfer
