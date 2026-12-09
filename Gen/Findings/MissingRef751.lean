import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S751
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 194/2007 art. 4 (decreto): da na alínea c) do n.º 2 do artigo 2.º devem estar conformes com o disposto nos artigos 4.º, 12.º e 13.º do Decreto-Lei n.º 175/2007, de 8 de Maio. -/
theorem MissingRef_14419 : citesMissing a237999 "decreto" "4" a1699 { act := "DL 175/2007", art := "12", sub := "", ctx := "" } := by decide +kernel

/-- DL 194/2007 art. 4 (decreto): da na alínea c) do n.º 2 do artigo 2.º devem estar conformes com o disposto nos artigos 4.º, 12.º e 13.º do Decreto-Lei n.º 175/2007, de 8 de Maio. -/
theorem MissingRef_14420 : citesMissing a237999 "decreto" "4" a1699 { act := "DL 175/2007", art := "13", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings