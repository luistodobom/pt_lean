import PtLaw.Basic
import Gen.Acts.S008
import Gen.Acts.S361
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 7/1979/M art. 14 (decreto):  Governo Regional, requerer, nos termos deste artigo, é aplicável o disposto no artigo 277.º do Código do Registo Predial. -/
theorem StaleCodeRef_5421 : citesMissing a131250 "decreto" "14" a714 { act := "DL 224/1984", art := "277", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings