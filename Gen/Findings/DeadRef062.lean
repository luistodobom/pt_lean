import PtLaw.Basic
import Gen.Acts.S029
import Gen.Acts.S062
import Gen.Acts.S073
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1018/2009 art. 5 (corpo): O procedimento concursal é publicitado nos termos do artigo 11.º da Portaria n.º 125-A/2019, de 30 de abril, com exceção da alínea b) do seu n.º -/
theorem DeadRef_2425 : citesRevoked a4515 "corpo" "5" a5186 { act := "Portaria 125-A/2019", art := "11", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 985/2009 art. 11-A (corpo): onsideram-se microentidades as empresas que preencham os critérios previstos no artigo 2.º do Decreto-Lei n.º 36-A/2011, de 9 de março. 4 - Para efeitos do n.º 2 do prese -/
theorem DeadRef_2426 : citesRevoked a4526 "corpo" "11-A" a2001 { act := "DL 36-A/2011", art := "2", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 261/2009 art. 3 (decreto): evisto no número anterior, desde que se mostre paga a taxa devida nos termos do artigo 4.º, considera-se tacitamente deferida a pretensão do requerente, sem prejuízo da o -/
theorem DeadRef_2427 : citesRevoked a4539 "decreto" "3" a4539 { act := "Portaria 261/2009", art := "4", sub := "", ctx := "decreto" } := by decide +kernel

end PtLaw.Findings