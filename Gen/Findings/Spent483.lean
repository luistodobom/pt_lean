import PtLaw.Basic
import Gen.Acts.S483
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 17/1986/M art. 2 (decreto): As quotizações referidas no n.º 2 do artigo 3.º do Decreto-Lei n.º 140-D/86, a cujo pagamento se refere o n.º 4 do mesmo artigo, serão arrecadadas pelas repartições de finanças e transferidas até 31 de Dezembro de 1986 p -/
theorem Spent_20856 : dateBefore 31 12 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings