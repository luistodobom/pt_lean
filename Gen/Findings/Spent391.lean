import PtLaw.Basic
import Gen.Acts.S391
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 526/1980 art. 27 (decreto): 1 - O programa de actividades para 1981 e o orçamento privativo para o mesmo ano serão apresentados, pela comissão instaladora, até ao dia 1 de Janeiro de 1981. 2 - Paralelamente com o programa de actividades para 1981 s -/
theorem Spent_20563 : dateBefore 1 1 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings