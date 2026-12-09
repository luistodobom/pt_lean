import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S154
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 46358/1965 art. 9 (decreto):  fique em poder do mutuário ou de terceira pessoa, com a sanção estabelecida no artigo 453.º do Código Penal. 4. Incluiu-se na alínea f) do n.º 1 o aval do Governo da proví -/
theorem StaleCodeRef_3919 : citesMissing a92072 "decreto" "9" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings