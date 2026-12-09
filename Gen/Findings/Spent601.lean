import PtLaw.Basic
import Gen.Acts.S601
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 18/1995/M art. 16 (decreto): O regime previsto no presente diploma vigorará até ao fim do ano de 1998. Aprovado em sessão plenária da Assembleia Legislativa Regional, em 6 de Julho de 1995. O Presidente da Assembleia Legislativa Regional, José Migue -/
theorem Spent_21282 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings