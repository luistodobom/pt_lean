import PtLaw.Basic
import Gen.Acts.S018
import Gen.Acts.S879
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 393/2015 art. 1 (decreto): e trânsito e crachá para identificação dos funcionários mencionados no n.º 1 do artigo 59.º do Decreto-Lei n.º 252/2000, de 16 de outubro, alterado pelo Decreto-Lei n.º 24 -/
theorem DeadRef_16604 : citesRevoked a259118 "decreto" "1" a1336 { act := "DL 252/2000", art := "59", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings