import PtLaw.Basic
import Gen.Acts.S039
import Gen.Acts.S064
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 207/2011 art. 26-A (corpo): ira especial médica que se realizem a nível nacional ou regional, nos termos do artigo 22.º-C do Estatuto do Serviço Nacional de Saúde, aplica-se o disposto na presente port -/
theorem StaleCodeRef_2436 : citesMissing a4633 "corpo" "26-A" a2598 { act := "DL 52/2022", art := "22-C", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings