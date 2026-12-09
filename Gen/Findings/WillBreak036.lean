import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S036
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 66/2018 art. 3 (corpo): umérica inteira de 0 a 20, conforme dispõem o n.º 1 do artigo 12.º e o n.º 1 do artigo 24.º do Decreto-Lei n.º 74/2006, de 24 de março, na sua redação atual; e) «Instituiç -/
theorem WillBreak_1281 : citesSoonRevoked a2407 "corpo" "3" a1650 { act := "DL 74/2006", art := "24", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings