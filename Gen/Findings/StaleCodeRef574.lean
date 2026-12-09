import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S574
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 278/1993 art. 89-D (decreto): t 3.º O montante da indemnização resultante da denúncia efectuada nos termos do artigo 89.º-A do Regime do Arrendamento Urbano não está sujeito ao imposto sobre o rendimento -/
theorem StaleCodeRef_9851 : citesMissing a188458 "decreto" "89-D" a3525 { act := "Lei 6/2006", art := "89-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings