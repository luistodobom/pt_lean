import PtLaw.Basic
import Gen.Acts.S052
import Gen.Acts.S739
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1100/2006 art. 1 (decreto): l arbitral, consoante se trate de arbitragem determinada nos termos do n.º 1 do artigo 568.º do Código do Trabalho ou arbitragem de serviços mínimos. 5 - Excepcionalmente,  -/
theorem StaleCodeRef_14205 : citesMissing a235740 "decreto" "1" a3602 { act := "Lei 7/2009", art := "568", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings