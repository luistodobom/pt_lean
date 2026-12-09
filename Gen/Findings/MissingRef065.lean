import PtLaw.Basic
import Gen.Acts.S059
import Gen.Acts.S065
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 195/2012 art. 35 (anexo): nísticos de ensino secundário recorrente, S tem o valor calculado nos termos do artigo 38.º-A da Portaria n.º 550-E/2004, de 21 de maio, alterada pelas Portarias n.os 781/20 -/
theorem MissingRef_3358 : citesMissing a4734 "anexo" "35" a4312 { act := "Portaria 550-E/2004", art := "38-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings