import PtLaw.Basic
import Gen.Acts.S026
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 34/2008 art. 27 (decreto): sos pendentes, a partir da data da entrada em vigor do presente decreto-lei, os artigos 446.º, 446.º-A, 447.º-B, 451.º e 455.º do Código de Processo Civil. 4 - Aplica-se aos processos pendentes, a partir da -/
theorem StaleCodeRef_1303 : citesMissing a1788 "decreto" "27" a3679 { act := "Lei 41/2013", art := "446-A", sub := "", ctx := "" } := by decide +kernel

/-- DL 34/2008 art. 27 (decreto): sos pendentes, a partir da data da entrada em vigor do presente decreto-lei, os artigos 446.º, 446.º-A, 447.º-B, 451.º e 455.º do Código de Processo Civil. 4 - Aplica-se aos processos pendentes, a partir da -/
theorem StaleCodeRef_1304 : citesMissing a1788 "decreto" "27" a3679 { act := "Lei 41/2013", art := "447-B", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings