import PtLaw.Basic
import Gen.Acts.S038
import Gen.Acts.S039
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 62/2020 art. 3 (decreto): asosos presente nos combustíveis de carbono reciclado na aceção da alínea i) do artigo 2.º do Decreto-Lei n.º 84/2022, de 9 de dezembro, na sua redação atual, o hidrogéni -/
theorem WillBreak_1865 : citesSoonRevoked a2527 "decreto" "3" a2605 { act := "DL 84/2022", art := "2", sub := "i", ctx := "" } := by decide +kernel

end PtLaw.Findings