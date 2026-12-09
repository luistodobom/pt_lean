import PtLaw.Basic
import Gen.Acts.S038
import Gen.Acts.S947
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 1/2022 art. 4 (decreto): 1. 5 - As JMAI a que se refere o presente artigo obedecem ao regime previsto no artigo 5.º do Decreto-Lei n.º 10-A/2020, de 13 de março, na sua redação atual. -/
theorem DeadRef_17212 : citesRevoked a267830 "decreto" "4" a2492 { act := "DL 10-A/2020", art := "5", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings