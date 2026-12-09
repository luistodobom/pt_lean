import PtLaw.Basic
import Gen.Acts.S059
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 83/2001 art. 21 (anexo): 1 - Podem ser consideradas as despesas efectuadas a partir de 19 de Novembro de 1999, desde que as respectivas candidaturas sejam apresentadas até 30 de Abril do corrente ano. 2 - No caso referido no número anterior não  -/
theorem Spent_18277 : dateBefore 19 11 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings