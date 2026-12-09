import PtLaw.Basic
import Gen.Acts.S002
import Gen.Acts.S017
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 37/2006/M art. 1-B (corpo):  c) do n.º 2 e na alínea c) do n.º 4 do artigo 4.º, no n.º 5 do artigo 7.º e no artigo 12.º-A ao Decreto-Lei n.º 380/99, de 22 de Setembro, consideram-se reportadas ao Decre -/
theorem MissingRef_110 : citesMissing a336 "corpo" "1-B" a1257 { act := "DL 380/1999", art := "12-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings