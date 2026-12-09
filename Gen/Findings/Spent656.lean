import PtLaw.Basic
import Gen.Acts.S656
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 413/1999 art. 5 (decreto): 1 - Até ao termo do período de faseamento, em 30 de Novembro de 2000, a progressão nas carreiras de auxiliar de acção médica e de costureira faz-se com observância do módulo de quatro anos actualmente em vigor. 2 - A par -/
theorem Spent_21468 : dateBefore 1 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings