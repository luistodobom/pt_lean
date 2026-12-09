import PtLaw.Basic
import Gen.Acts.S059
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1266/2001 art. 11 (corpo): - Para as acções necessárias ao apuramento dos factos referidos na alínea g) do artigo 6.º, pode o Sistema mandatar entidade idónea, que apresentará as suas conclusões no -/
theorem DeadRef_2393 : citesRevoked a4233 "corpo" "11" a4233 { act := "Portaria 1266/2001", art := "6", sub := "g", ctx := "corpo" } := by decide +kernel

/-- Portaria 1246/2002 art. 20 (anexo): o são sujeitos a apreciação para a promoção por escolha, nos termos do n.º 9 do artigo 18.º; c) Efectuar a apreciação dos critérios de avaliação não quantificáveis pelo SA -/
theorem DeadRef_2394 : citesRevoked a4272 "anexo" "20" a4272 { act := "Portaria 1246/2002", art := "18", sub := "n9", ctx := "anexo" } := by decide +kernel

end PtLaw.Findings