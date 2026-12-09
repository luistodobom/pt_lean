import PtLaw.Basic
import Gen.Acts.S732
import Gen.Acts.S771
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1051/2008 art. 4 (decreto): 1 - Para a campanha de 2008-2009, o prazo de candidatura fixado no n.º 1 do artigo 6.º da Portaria n.º 177/2006, de 22 de Fevereiro, termina um mês após a data da ent -/
theorem DeadRef_14889 : citesRevoked a242477 "decreto" "4" a233708 { act := "Portaria 177/2006", art := "6", sub := "n1", ctx := "" } := by decide +kernel

/-- Portaria 1137-B/2008 art. 24 (anexo): 1 - As DRAP analisam os pedidos de pagamento referidos no n.º 1 do artigo 22.º e emitem o relatório de análise, no prazo máximo de 30 dias úteis a contar da d -/
theorem DeadRef_14890 : citesRevoked a242677 "anexo" "24" a242677 { act := "Portaria 1137-B/2008", art := "22", sub := "n1", ctx := "anexo" } := by decide +kernel

end PtLaw.Findings