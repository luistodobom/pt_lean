import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S115
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 44450/1962 art. 3 (decreto): ns do disposto neste artigo depois de realizada a diligência se, nos termos dos artigos 1409.º e 1410.º do Código de Processo Civil, ela for considerada necessária. ... -/
theorem StaleCodeRef_3839 : citesMissing a85874 "decreto" "3" a3679 { act := "Lei 41/2013", art := "1409", sub := "", ctx := "" } := by decide +kernel

/-- DL 44450/1962 art. 3 (decreto): ns do disposto neste artigo depois de realizada a diligência se, nos termos dos artigos 1409.º e 1410.º do Código de Processo Civil, ela for considerada necessária. ... -/
theorem StaleCodeRef_3840 : citesMissing a85874 "decreto" "3" a3679 { act := "Lei 41/2013", art := "1410", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings