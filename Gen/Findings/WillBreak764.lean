import PtLaw.Basic
import Gen.Acts.S016
import Gen.Acts.S764
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 77/2008 art. 2 (decreto): É prorrogado, por um novo período de três anos, o prazo previsto no n.º 1 do artigo 6.º do Decreto-Lei n.º 568/99, de 23 de Dezembro, e alterado pelo Decreto-Lei n.º 2 -/
theorem WillBreak_14717 : citesSoonRevoked a240982 "decreto" "2" a1195 { act := "DL 568/1999", art := "6", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings