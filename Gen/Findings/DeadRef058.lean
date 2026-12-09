import PtLaw.Basic
import Gen.Acts.S011
import Gen.Acts.S048
import Gen.Acts.S058
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 592/1995 art. 43 (corpo): iva, sem prejuízo da unidade orçamental do Hospital. 4 - Nos termos do n.º 2 do artigo 32.º do Decreto-Lei n.º 73/90, de 6 de Março, e sempre que os departamentos e serviç -/
theorem DeadRef_2390 : citesRevoked a4088 "corpo" "43" a868 { act := "DL 73/1990", art := "32", sub := "n2", ctx := "" } := by decide +kernel

/-- Portaria 261/1995 art. 33 (corpo): juízo da unidade orçamental do Hospital. 4 - Nos termos do disposto no n.º 2 do artigo 32.º do Decreto-Lei n.º 73/90, de 6 de Outubro, e sempre que os serviços que integre -/
theorem DeadRef_2391 : citesRevoked a4100 "corpo" "33" a868 { act := "DL 73/1990", art := "32", sub := "n2", ctx := "" } := by decide +kernel

/-- Portaria 478/1999 art. 4 (anexo): isto Nacional das ONGA. 2 - As ONGA que preencham as condições estabelecidas no artigo 4.º da Lei n.º 35/98 têm o direito de obter declaração de utilidade pública, nos te -/
theorem DeadRef_2392 : citesRevoked a4160 "anexo" "4" a3410 { act := "Lei 35/1998", art := "4", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings