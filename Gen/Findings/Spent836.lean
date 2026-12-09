import PtLaw.Basic
import Gen.Acts.S836
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 226-A/2012 art. 1 (decreto): O artigo 7.º da Portaria n.º 178-A/2012, de 31 de maio, na redação conferida pela Portaria n.º 203/2012, de 4 de julho, passa a ter a seguinte redação: "Artigo 7.º [...] 1 - A concessão dos apoios previstos na presente p -/
theorem Spent_22064 : dateBefore 15 9 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 179/2012 art. 2 (decreto): O artigo 3.º do Decreto-Lei n.º 5/2011, de 10 de janeiro, passa a ter a seguinte redação: "Artigo 3.º [...] 1 - ... 2 - ... a)... b) Entrem em exploração até 31 de dezembro de 2016; ou c) Entrem em exploração até 31 de d -/
theorem Spent_22065 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings