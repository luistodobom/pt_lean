import PtLaw.Basic
import Gen.Acts.S000
import Gen.Acts.S024
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 6/2021 art. 10 (decreto):  devidamente comprovada, sem necessidade de observação dos limites definidos no artigo 45.º do Decreto-Lei n.º 74/2006, de 24 de março, na sua redação atual. 5 - As contra -/
theorem WillBreak_31 : citesSoonRevoked a238 "decreto" "10" a1650 { act := "DL 74/2006", art := "45", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 7/2021 art. 10 (decreto):  devidamente comprovada, sem necessidade de observação dos limites definidos no artigo 45.º do Decreto-Lei n.º 74/2006, de 24 de março, na sua redação atual. 5 - As contra -/
theorem WillBreak_40 : citesSoonRevoked a239 "decreto" "10" a1650 { act := "DL 74/2006", art := "45", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings