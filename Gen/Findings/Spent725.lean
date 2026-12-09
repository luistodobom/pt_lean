import PtLaw.Basic
import Gen.Acts.S725
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RAR 21/2005 art. 2 (decreto): O pessoal em funções na Alta Autoridade para a Comunicação Social à data da aprovação da presente resolução mantém o actual regime retributivo até à cessação da respectiva requisição. Aprovada em 21 de Abril de 2005. O P -/
theorem Spent_21712 : dateBefore 21 4 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 14/2005/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Vice-Presidente do Governo Regional, poderão ser constituídos fundos de maneio, por conta das dotações inscrit -/
theorem Spent_21713 : dateBefore 31 1 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings