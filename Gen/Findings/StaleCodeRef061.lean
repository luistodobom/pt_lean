import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S061
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 220-A/2008 art. 7 (corpo): do número anterior, é efectuada nos termos definidos pela portaria referida nos artigos 138.º-A e 150.º do Código de Processo Civil.3 - Quando a oposição seja entregue por uma das fo -/
theorem StaleCodeRef_2404 : citesMissing a4438 "corpo" "7" a3679 { act := "Lei 41/2013", art := "138-A", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 10/2008 art. 13 (decreto):  no artigo 150.º do Código de Processo Civil e na portaria prevista no n.º 1 do artigo 138.º-A do mesmo Código. -/
theorem StaleCodeRef_2407 : citesMissing a4471 "decreto" "13" a3679 { act := "Lei 41/2013", art := "138-A", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings