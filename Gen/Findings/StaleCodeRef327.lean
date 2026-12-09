import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S327
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 141/1977 art. 2 (decreto):  aos quais se refere o n.º 1 deste artigo, seguir-se-ão os termos prescritos no artigo 370.º do Código de Justiça Militar. -/
theorem StaleCodeRef_5061 : citesMissing a123385 "decreto" "2" a3476 { act := "Lei 100/2003", art := "370", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings