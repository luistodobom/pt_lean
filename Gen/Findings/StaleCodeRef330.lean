import PtLaw.Basic
import Gen.Acts.S014
import Gen.Acts.S330
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 249/1977 art. 1 (decreto):  de justificação judicial, não são aplicáveis os n.os 1, alínea b), 2, 3 e 4 do artigo 318.º do Código do Registo Civil. 4. No processo de inscrição tardia de nascimento, a -/
theorem StaleCodeRef_5082 : citesMissing a124081 "decreto" "1" a1045 { act := "DL 131/1995", art := "318", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings