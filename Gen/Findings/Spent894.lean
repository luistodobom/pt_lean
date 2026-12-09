import PtLaw.Basic
import Gen.Acts.S894
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 180/2017 art. 2 (decreto): No ano de 2017, ano de implementação do novo modelo de declaração a que se refere o artigo anterior, a declaração relativa ao ano de 2016 pode ser entregue até 31 de julho. O Secretário de Estado dos Assuntos Fiscais, Fe -/
theorem Spent_22349 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings