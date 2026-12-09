import PtLaw.Basic
import Gen.Acts.S982
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 9/2026 art. 2 (decreto): O artigo 6.º do Decreto-Lei n.º 12/2024, de 10 de janeiro, passa a ter a seguinte redação: «Artigo 6.º [...] 1 - [...] 2 - [...] 3 - [...] 4 - [...] 5 - [...] 6 - Mantêm-se em vigor os sistemas de avaliação adaptados até -/
theorem Spent_22869 : dateBefore 30 6 2026 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings