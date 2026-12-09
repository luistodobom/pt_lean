import PtLaw.Basic
import Gen.Acts.S833
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 114/2012 art. 3 (decreto): O disposto na presente portaria vigora até que as condições de segurança na utilização da praia sejam restabelecidas, designadamente pela conclusão da obra de reparação do muro de proteção da agitação marítima e de supor -/
theorem Spent_22057 : dateBefore 19 4 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings