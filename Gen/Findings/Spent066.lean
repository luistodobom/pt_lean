import PtLaw.Basic
import Gen.Acts.S066
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 278/2013 art. 29 (decreto): Os processos de inventário instaurados até à data da entrada em vigor da Lei n.º 23/2013, de 5 de março, mantêm a sua tramitação no tribunal, aplicando-se as disposições legais em vigor a 31 de agosto de 2013. -/
theorem Spent_18300 : dateBefore 31 8 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings