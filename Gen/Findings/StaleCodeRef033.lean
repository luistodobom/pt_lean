import PtLaw.Basic
import Gen.Acts.S033
import Gen.Acts.S039
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 101/2015 art. 5-A (corpo):  acordo do órgão ou serviço de origem. 3 - Sem prejuízo do disposto no n.º 5 do artigo 22.º-A do Estatuto do Serviço Nacional de Saúde, nas situações de mobilidade a tempo p -/
theorem StaleCodeRef_1158 : citesMissing a2231 "corpo" "5-A" a2598 { act := "DL 52/2022", art := "22-A", sub := "n5", ctx := "" } := by decide +kernel

end PtLaw.Findings