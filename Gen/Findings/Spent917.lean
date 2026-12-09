import PtLaw.Basic
import Gen.Acts.S917
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 173/2019 art. 5 (decreto): No ano de 2019 o prémio de desempenho tem por referência os resultados alcançados no ano de 2018, bem como a taxa de justiça cobrada no mesmo ano. -/
theorem Spent_22453 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings