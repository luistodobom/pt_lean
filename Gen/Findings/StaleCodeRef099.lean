import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S099
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43639/1961 art. 4 (decreto):  produto será punido com as penas correspondentes ao crime previsto e punido no artigo 421.º do Código Penal. Para este fim, considerar-se-á como um só crime o total dos pr -/
theorem StaleCodeRef_3786 : citesMissing a83380 "decreto" "4" a1040 { act := "DL 48/1995", art := "421", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings