import PtLaw.Basic
import Gen.Acts.S008
import Gen.Acts.S093
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 43355/1960 art. 26 (decreto): eressados requererem nos termos deste artigo é aplicável o disposto no n.º 1 do artigo 274.º do Código do Registo Predial. -/
theorem StaleCodeRef_3782 : citesMissing a82265 "decreto" "26" a714 { act := "DL 224/1984", art := "274", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings