import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S865
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 3/2015 art. 2 (decreto): ulo de especialista pelos que satisfaçam os critérios fixados pela alínea g) do artigo 3.º do Decreto-Lei n.º 74/2006, de 24 de março, alterado pelos Decretos-Leis n.os 1 -/
theorem WillBreak_16480 : citesSoonRevoked a257763 "decreto" "2" a1650 { act := "DL 74/2006", art := "3", sub := "g", ctx := "" } := by decide +kernel

end PtLaw.Findings