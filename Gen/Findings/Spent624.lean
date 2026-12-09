import PtLaw.Basic
import Gen.Acts.S624
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 201/1997 art. 10 (decreto): O disposto no presente diploma aplica-se, com as necessárias adaptações, ao reconhecimento de efeitos retroactivos a autorizações de funcionamento de cursos e reconhecimento de graus ou diplomas concedidos até ao ano lec -/
theorem Spent_21369 : dateBefore 28 7 1997 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings