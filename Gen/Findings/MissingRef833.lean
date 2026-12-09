import PtLaw.Basic
import Gen.Acts.S001
import Gen.Acts.S833
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 12/2012/A art. 3 (decreto): 1 - Sem prejuízo do disposto no artigo 36.º-A do Decreto Legislativo Regional n.º 27/2004/A, de 24 de agosto, com as alteraçõ -/
theorem MissingRef_15943 : citesMissing a252339 "decreto" "3" a310 { act := "DLR 27/2004/A", art := "36-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings