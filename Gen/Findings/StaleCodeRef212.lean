import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S212
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 49346/1969 art. 11 (decreto):  fique em poder do mutuário ou de terceira pessoa, com a sanção estabelecida no artigo 453.º do Código Penal. 4. Inclui-se na alínea f) do n.º 1 aval do Governo da provínci -/
theorem StaleCodeRef_4143 : citesMissing a101733 "decreto" "11" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings