import PtLaw.Basic
import Gen.Acts.S108
import Gen.Acts.S128
import Gen.Acts.S145
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 45914/1964 art. 5 (decreto): scopistas, no artigo 2.º do Decreto-Lei n.º 41564, de 18 de Março de 1958, e no artigo 9.º do Decreto-Lei n.º 44117, de 26 de Dezembro de 1961. -/
theorem DeadRef_3904 : citesRevoked a90588 "decreto" "5" a84825 { act := "DL 44117/1961", art := "9", sub := "", ctx := "" } := by decide +kernel

/-- DL 45914/1964 art. 7 (decreto):  nos termos do artigo 9.º do Decreto-Lei n.º 36288, de 19 de Maio de 1947, e do artigo 5.º do Decreto-Lei n.º 45108, de 3 de Julho de 1963. -/
theorem DeadRef_3905 : citesRevoked a90588 "decreto" "7" a88061 { act := "DL 45108/1963", art := "5", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings