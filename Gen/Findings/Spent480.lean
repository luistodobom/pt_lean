import PtLaw.Basic
import Gen.Acts.S480
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 265/1986 art. 148 (decreto): 1 - Até 31 de Dezembro de 1986, os candidatos que comprovarem ter iniciado e cessado a prática de serviço antes de 29 de Janeiro de 1979 são admitidos aos movimentos para provimento de lugares de ingresso no quadro de of -/
theorem Spent_20846 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings