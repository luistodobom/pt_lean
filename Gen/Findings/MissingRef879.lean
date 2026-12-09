import PtLaw.Basic
import Gen.Acts.S001
import Gen.Acts.S879
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 24/2015/A art. 3 (decreto): 1 - Sem prejuízo do disposto no artigo 36.º-A do Decreto Legislativo Regional n.º 27/2004/A, de 24 de agosto, alterado pelo D -/
theorem MissingRef_16601 : citesMissing a259105 "decreto" "3" a310 { act := "DLR 27/2004/A", art := "36-A", sub := "", ctx := "" } := by decide +kernel

/-- DRR 24/2015/A art. 6 (decreto): a de arqueologia e visitação constituem contraordenações puníveis nos termos do artigo 36.º-C, do Decreto Legislativo Regional n.º 27/2004/A, de 24 de agosto, alterado pelo  -/
theorem MissingRef_16602 : citesMissing a259105 "decreto" "6" a310 { act := "DLR 27/2004/A", art := "36-C", sub := "", ctx := "" } := by decide +kernel

/-- DRR 24/2015/A art. 7 (decreto): A fiscalização do Parque Subaquático do Canarias rege-se pelo disposto no artigo 36.º-B, do Decreto Legislativo Regional n.º 27/2004/A, de 24 de agosto, alterado pelo  -/
theorem MissingRef_16603 : citesMissing a259105 "decreto" "7" a310 { act := "DLR 27/2004/A", art := "36-B", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings