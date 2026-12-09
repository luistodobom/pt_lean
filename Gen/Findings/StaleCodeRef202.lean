import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S202
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48851/1969 art. 11 (decreto):  fique em poder do mutuário ou de terceira pessoa, com a sanção estabelecida no artigo 453.º do Código Penal. 4. Inclui-se na alínea f) do n.º 1 o aval do Governo da provín -/
theorem StaleCodeRef_4110 : citesMissing a100119 "decreto" "11" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings