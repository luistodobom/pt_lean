import PtLaw.Basic
import Gen.Acts.S704
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 168/2003 art. 11 (decreto): 1 - O empregador que converta um contrato de trabalho a termo em contrato de trabalho sem termo tem direito a uma redução da taxa contributiva para a segurança social no montante de 40% durante o 1.º ano e de 20% no ano  -/
theorem Spent_21648 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 67/2003 art. 81 (decreto): A presente Convenção está aberta à assinatura de todos os Estados membros da Organização das Nações Unidas ou membros de uma instituição especializada ou da Agência Internacional de Energia Atómica, bem como de qualquer  -/
theorem Spent_21649 : dateBefore 30 4 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings