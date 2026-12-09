import PtLaw.Basic
import Gen.Acts.S018
import Gen.Acts.S049
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 196/2000 art. 2 (corpo): 1 - As contra-ordenações previstas no n.º 1 do artigo 1.º da Lei n.º 12-B/2000, de 8 de Julho, são puníveis com coima de 20000000$00 a 50 -/
theorem MissingRef_538 : citesMissing a1328 "corpo" "2" a3443 { act := "Lei 12-B/2000", art := "1", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings