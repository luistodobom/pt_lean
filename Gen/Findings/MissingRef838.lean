import PtLaw.Basic
import Gen.Acts.S059
import Gen.Acts.S838
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 262/2012 art. 20 (decreto): nísticos de ensino secundário recorrente, S tem o valor calculado nos termos do artigo 38.º-A da Portaria n.º 550-E/2004, de 21 de maio, alterada pelas Portarias n.os 781/20 -/
theorem MissingRef_16008 : citesMissing a253045 "decreto" "20" a4312 { act := "Portaria 550-E/2004", art := "38-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings