import PtLaw.Basic
import Gen.Acts.S248
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 327/1972 art. 28 (decreto):   se aplicam a um ou mais dos territórios relativamente aos quais fez uma declaração em conformidade o o disposto no n.º 1) do presente artigo. 4) Todo o membro pode  -/
theorem RepeatedWord_19953 : repeatedWord "  se aplicam a um ou mais dos territórios relativamente aos quais fez uma declaração em conformidade o o disposto no n.º 1) do presente artigo. 4) Todo o membro pode " "o" := by decide +kernel

end PtLaw.Findings