import AngleRun
import DiagReal
import AnglePass0
import AnglePass1
import AnglePass2
import AnglePass3
import AnglePass4
import AnglePass5
import AnglePass6
import AnglePass7
import AnglePass8
import AnglePass9
import AnglePass10
import AnglePass11
import AnglePass12
import AnglePass13
import AnglePass14
import AnglePass15
import AnglePass16
import AnglePass17
import AnglePass18
import AnglePass19
import AnglePass20
import AnglePass21
import AnglePass22
import AnglePass23
import AnglePass24
import AnglePass25
import AnglePass26
import AnglePass27
import AnglePass28
import AnglePass29
import AnglePass30
import AnglePass31
import AnglePass32
import AnglePass33
import AnglePass34
import AnglePass35
import AnglePass36
import AnglePass37
import AnglePass38
import AnglePass39
import AnglePass40
import AnglePass41
import AnglePass42
import AnglePass43
import AnglePass44
import AnglePass45
import AnglePass46
import AnglePass47
import AnglePass48
import AnglePass49
import AnglePass50
import AnglePass51
import AnglePass52
import AnglePass53
import AnglePass54
import AnglePass55
import AnglePass56
import AnglePass57
import AnglePass58
import AnglePass59
import AnglePass60
import AnglePass61
import AnglePass62
import AnglePass63
import AnglePass64
import AnglePass65
import AnglePass66
import AnglePass67
import AnglePass68
import AnglePass69
import AnglePass70
import AnglePass71
import AnglePass72
import AnglePass73
import AnglePass74
import AnglePass75
import AnglePass76
import AnglePass77
import AnglePass78
import AnglePass79
import AnglePass80
import AnglePass81
import AnglePass82
import AnglePass83
import AnglePass84
import AnglePass85
import AnglePass86
import AnglePass87
import AnglePass88
import AnglePass89
import AnglePass90
import AnglePass91
import AnglePass92
import AnglePass93
import AnglePass94
import AnglePass95
import AnglePass96
import AnglePass97
import AnglePass98
import AnglePass99
import AnglePass100
import AnglePass101
import AnglePass102
import AnglePass103
import AnglePass104
import AnglePass105
import AnglePass106
import AnglePass107
namespace RectangleAudit.Diag
open Pack
noncomputable section
set_option maxHeartbeats 12000000
set_option maxRecDepth 35000
def witness : Witness where
  M := tables
  start := rfl
  middle := rfl
  finish := rfl
  plan := {
  first := by
    intro i hi
    rcases Pack.nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact Pack.Angle.Stage0.valid
    · exact Pack.Angle.Stage1.valid
    · exact Pack.Angle.Stage2.valid
    · exact Pack.Angle.Stage3.valid
    · exact Pack.Angle.Stage4.valid
    · exact Pack.Angle.Stage5.valid
    · exact Pack.Angle.Stage6.valid
    · exact Pack.Angle.Stage7.valid
    · exact Pack.Angle.Stage8.valid
  up := by
    intro i hi j hj
    rcases Pack.nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · have cases : j=0 := by omega
      rcases cases with rfl
      · exact Pack.Angle.Stage9.valid
    · have cases : j=0 ∨ j=1 := by omega
      rcases cases with rfl|rfl
      · exact Pack.Angle.Stage11.valid
      · exact Pack.Angle.Stage10.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases cases with rfl|rfl|rfl
      · exact Pack.Angle.Stage14.valid
      · exact Pack.Angle.Stage13.valid
      · exact Pack.Angle.Stage12.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
      rcases cases with rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage18.valid
      · exact Pack.Angle.Stage17.valid
      · exact Pack.Angle.Stage16.valid
      · exact Pack.Angle.Stage15.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage23.valid
      · exact Pack.Angle.Stage22.valid
      · exact Pack.Angle.Stage21.valid
      · exact Pack.Angle.Stage20.valid
      · exact Pack.Angle.Stage19.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage29.valid
      · exact Pack.Angle.Stage28.valid
      · exact Pack.Angle.Stage27.valid
      · exact Pack.Angle.Stage26.valid
      · exact Pack.Angle.Stage25.valid
      · exact Pack.Angle.Stage24.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage36.valid
      · exact Pack.Angle.Stage35.valid
      · exact Pack.Angle.Stage34.valid
      · exact Pack.Angle.Stage33.valid
      · exact Pack.Angle.Stage32.valid
      · exact Pack.Angle.Stage31.valid
      · exact Pack.Angle.Stage30.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage44.valid
      · exact Pack.Angle.Stage43.valid
      · exact Pack.Angle.Stage42.valid
      · exact Pack.Angle.Stage41.valid
      · exact Pack.Angle.Stage40.valid
      · exact Pack.Angle.Stage39.valid
      · exact Pack.Angle.Stage38.valid
      · exact Pack.Angle.Stage37.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage53.valid
      · exact Pack.Angle.Stage52.valid
      · exact Pack.Angle.Stage51.valid
      · exact Pack.Angle.Stage50.valid
      · exact Pack.Angle.Stage49.valid
      · exact Pack.Angle.Stage48.valid
      · exact Pack.Angle.Stage47.valid
      · exact Pack.Angle.Stage46.valid
      · exact Pack.Angle.Stage45.valid
  down := by
    intro i hi j hj
    rcases Pack.nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · have cases : j=0 := by omega
      rcases cases with rfl
      · exact Pack.Angle.Stage98.valid
    · have cases : j=0 ∨ j=1 := by omega
      rcases cases with rfl|rfl
      · exact Pack.Angle.Stage96.valid
      · exact Pack.Angle.Stage97.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 := by omega
      rcases cases with rfl|rfl|rfl
      · exact Pack.Angle.Stage93.valid
      · exact Pack.Angle.Stage94.valid
      · exact Pack.Angle.Stage95.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
      rcases cases with rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage89.valid
      · exact Pack.Angle.Stage90.valid
      · exact Pack.Angle.Stage91.valid
      · exact Pack.Angle.Stage92.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage84.valid
      · exact Pack.Angle.Stage85.valid
      · exact Pack.Angle.Stage86.valid
      · exact Pack.Angle.Stage87.valid
      · exact Pack.Angle.Stage88.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage78.valid
      · exact Pack.Angle.Stage79.valid
      · exact Pack.Angle.Stage80.valid
      · exact Pack.Angle.Stage81.valid
      · exact Pack.Angle.Stage82.valid
      · exact Pack.Angle.Stage83.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage71.valid
      · exact Pack.Angle.Stage72.valid
      · exact Pack.Angle.Stage73.valid
      · exact Pack.Angle.Stage74.valid
      · exact Pack.Angle.Stage75.valid
      · exact Pack.Angle.Stage76.valid
      · exact Pack.Angle.Stage77.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage63.valid
      · exact Pack.Angle.Stage64.valid
      · exact Pack.Angle.Stage65.valid
      · exact Pack.Angle.Stage66.valid
      · exact Pack.Angle.Stage67.valid
      · exact Pack.Angle.Stage68.valid
      · exact Pack.Angle.Stage69.valid
      · exact Pack.Angle.Stage70.valid
    · have cases : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 ∨ j=8 := by omega
      rcases cases with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
      · exact Pack.Angle.Stage54.valid
      · exact Pack.Angle.Stage55.valid
      · exact Pack.Angle.Stage56.valid
      · exact Pack.Angle.Stage57.valid
      · exact Pack.Angle.Stage58.valid
      · exact Pack.Angle.Stage59.valid
      · exact Pack.Angle.Stage60.valid
      · exact Pack.Angle.Stage61.valid
      · exact Pack.Angle.Stage62.valid
  last := by
    intro i hi
    rcases Pack.nine hi with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl
    · exact Pack.Angle.Stage99.valid
    · exact Pack.Angle.Stage100.valid
    · exact Pack.Angle.Stage101.valid
    · exact Pack.Angle.Stage102.valid
    · exact Pack.Angle.Stage103.valid
    · exact Pack.Angle.Stage104.valid
    · exact Pack.Angle.Stage105.valid
    · exact Pack.Angle.Stage106.valid
    · exact Pack.Angle.Stage107.valid
  }
open Cut
theorem real_vertical {h : Nat} (f : Front h) (hf : viable f) (hh : 1≤h)
    (hc : seedCost (Label.adjusted Transfer.H) f ≤ Pruning.limit (9+h+9)) :
    (hi (Transfer.enc (VS f 0)),lo (Transfer.enc (VS f 0))) ∈ Angle.heads ∧
    ∀ j < h, partialPrice f j + W (VS f j) ≤ Pruning.limit (9+h+9) :=
  vertical witness f hf hh hc
#print axioms witness
#print axioms real_vertical
end
end RectangleAudit.Diag
