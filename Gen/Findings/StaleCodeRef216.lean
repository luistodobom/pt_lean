import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S216
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 87/1970 art. 15 (decreto):  Nas causas abrangidas pelas restantes alíneas do artigo anterior é aplicável o artigo 1510.º do Código de Processo Civil. 3. Valerá como compromisso arbitral a declaração f -/
theorem StaleCodeRef_4206 : citesMissing a102445 "decreto" "15" a3679 { act := "Lei 41/2013", art := "1510", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings