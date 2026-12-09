import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S747
import Gen.Acts.S808
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 803/2010 art. 28 (anexo): ma fase só podem ser utilizadas nos termos e para os fins previstos no n.º 4 do artigo 18.º do Decreto-Lei n.º 64/2006, de 21 de Março, e no n.º 7 do artigo 5.º da Portari -/
theorem DeadRef_15542 : citesRevoked a248611 "anexo" "28" a1641 { act := "DL 64/2006", art := "18", sub := "n4", ctx := "" } := by decide +kernel

/-- Portaria 803/2010 art. 28 (anexo):  n.º 4 do artigo 18.º do Decreto-Lei n.º 64/2006, de 21 de Março, e no n.º 7 do artigo 5.º da Portaria n.º 401/2007, de 5 de Abril. -/
theorem DeadRef_15543 : citesRevoked a248611 "anexo" "28" a237385 { act := "Portaria 401/2007", art := "5", sub := "n7", ctx := "" } := by decide +kernel

end PtLaw.Findings