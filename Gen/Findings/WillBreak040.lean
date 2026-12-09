import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S040
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 80-A/2023 art. 2 (decreto): a requisito de acesso ao 2.º ciclo de estudos, nos termos previstos no n.º 1 do artigo 17.º do Decreto-Lei n.º 74/2006, de 24 de março, na sua redação atual, desde que o c -/
theorem WillBreak_1400 : citesSoonRevoked a2661 "decreto" "2" a1650 { act := "DL 74/2006", art := "17", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings