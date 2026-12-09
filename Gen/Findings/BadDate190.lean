import PtLaw.Basic
import Gen.Acts.S190
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48232/1968 art. 1 (decreto): isórias como definitivas, e sobre o suplemento de pensão de que trata o § único do artigo 70.º do Decreto n.º 40709, de 31 de Junho de 1956, relativamente às pensões fixadas com base na legislação anterior à data da ent -/
theorem BadDate_17422 : impossibleDate 31 6 1956 := by decide

end PtLaw.Findings