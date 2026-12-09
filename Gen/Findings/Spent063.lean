import PtLaw.Basic
import Gen.Acts.S063
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1319/2010 art. 4 (corpo): 1 - A forma de comprovação da condição de beneficiário do RECM em função das patologias ou de grupos especiais de utentes é regulada por despacho do membro do Governo responsável pela área da saúde.2 - Até 28 de Feverei -/
theorem Spent_18290 : dateBefore 28 2 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings