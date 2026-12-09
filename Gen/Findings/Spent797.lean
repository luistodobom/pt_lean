import PtLaw.Basic
import Gen.Acts.S797
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 6/2010/M art. 4 (decreto): O cancelamento de matrículas nas condições previstas no presente decreto legislativo regional pode suceder até ao dia 29 de Outubro de 2010. -/
theorem Spent_21961 : dateBefore 29 10 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings