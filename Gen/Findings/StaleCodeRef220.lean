import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S220
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 241/1970 art. 8 (decreto): te e ilhas adjacentes, aos quais continuará a aplicar-se o regime do § único do artigo 257.º do Código de Justiça Militar. -/
theorem StaleCodeRef_4221 : citesMissing a103084 "decreto" "8" a3476 { act := "Lei 100/2003", art := "257", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings