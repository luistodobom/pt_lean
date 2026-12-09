import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S395
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 32-A/1981 art. 3 (decreto): Por infracções ao disposto nos artigos 133.º e 133.º-A do Código da Contribuição Industrial, na redacção que lhes foi dada pelo Decret -/
theorem MissingRef_5911 : citesMissing a139408 "decreto" "3" a567 { act := "DL 45103/1963", art := "133-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings