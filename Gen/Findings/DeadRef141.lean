import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S141
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 45712/1964 art. 3 (decreto): ho do Porto. § único. O rompimento dos selos será punido nos termos do § 2.º do artigo 310.º do Código Penal, sem prejuízo da aplicação aos infractores das competentes sanç -/
theorem DeadRef_3890 : citesRevoked a89953 "decreto" "3" a1040 { act := "DL 48/1995", art := "310", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings