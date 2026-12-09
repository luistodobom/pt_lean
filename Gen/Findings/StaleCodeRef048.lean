import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S048
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 7/1992 art. 18 (corpo): as declarações previstas na alínea a) do n.º 4 é punível nos termos do n.º 1 do artigo 402.º do Código Penal. -/
theorem StaleCodeRef_2067 : citesMissing a3355 "corpo" "18" a1040 { act := "DL 48/1995", art := "402", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings