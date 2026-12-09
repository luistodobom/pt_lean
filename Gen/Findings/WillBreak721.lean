import PtLaw.Basic
import Gen.Acts.S016
import Gen.Acts.S721
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 24/2005 art. 2 (decreto): É prorrogado, por um período de três anos, o prazo previsto no n.º 1 do artigo 6.º do Decreto-Lei n.º 568/99, de 23 de Dezembro. Visto e aprovado em Conselho de M -/
theorem WillBreak_13817 : citesSoonRevoked a229962 "decreto" "2" a1195 { act := "DL 568/1999", art := "6", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings