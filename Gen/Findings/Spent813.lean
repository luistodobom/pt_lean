import PtLaw.Basic
import Gen.Acts.S813
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1033-A/2010 art. 5 (decreto): 1 - Até 30 de Junho de 2012 aplica-se o regime de discriminação positiva previsto na presente portaria. 2 - A partir de 1 de Julho de 2012 passa a ser considerada a evolução positiva previsível na oferta de alternativas, -/
theorem Spent_21986 : dateBefore 1 7 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1049/2010 art. 15 (anexo2): 1 - Os relatórios de execução referidos na alínea f) do artigo 10.º são apresentados pelo beneficiário à DGV, até 28 de Fevereiro de cada ano, em relação às acções realizadas no ano anterior, que os valida e remete à AG  -/
theorem Spent_21987 : dateBefore 31 3 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1049/2010 art. 22 (anexo2): 1 - Consideram-se elegíveis para efeitos de contratação e pagamento as acções constantes do anexo i e validadas pela DGV e que tenham sido realizadas após 1 de Janeiro de 2007. 2 - No caso de alteração do beneficiário, s -/
theorem Spent_21988 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings