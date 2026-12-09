import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S585
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 16/1994 art. 14 (decreto): os contratos de locação financeira, bem como a relocação financeira prevista no artigo 24.º-A do Código do IRC não determinam qualquer alteração no regime de reintegrações q -/
theorem StaleCodeRef_10256 : citesMissing a192206 "decreto" "14" a3707 { act := "Lei 2/2014", art := "24-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings