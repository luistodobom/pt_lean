import PtLaw.Basic
import Gen.Acts.S001
import Gen.Acts.S860
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 15/2014/A art. 3 (decreto): 1- Sem prejuízo do disposto no artigo 36.º-A do Decreto Legislativo Regional n.º 27/2004/A, de 24 de agosto, com as alteraçõ -/
theorem MissingRef_16434 : citesMissing a256980 "decreto" "3" a310 { act := "DLR 27/2004/A", art := "36-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings