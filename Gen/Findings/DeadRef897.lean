import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S050
import Gen.Acts.S897
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 90/2017 art. 9 (decreto): guinte ao da sua publicação. 2 - Sem prejuízo do disposto no número anterior, o artigo 21.º da Lei n.º 13/2003, de 21 de maio, alterada e republicada pelo Decreto-Lei n.º  -/
theorem DeadRef_16753 : citesRevoked a261418 "decreto" "9" a3477 { act := "Lei 13/2003", art := "21", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 245/2017 art. 2 (decreto): ação. 2 - À presente portaria aplicam-se, ainda, as definições estabelecidas no artigo 3.º do Decreto-Lei n.º 178/2006, de 5 de setembro, na sua atual redação, bem como a -/
theorem DeadRef_16754 : citesRevoked a261454 "decreto" "2" a1629 { act := "DL 178/2006", art := "3", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings