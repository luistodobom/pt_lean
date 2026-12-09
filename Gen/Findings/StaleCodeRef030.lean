import PtLaw.Basic
import Gen.Acts.S030
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 198/2012 art. 16 (anexo): ero anterior estarem sujeitos a fácil deterioração, observa-se o preceituado no artigo 886.º-C do Código de Processo Civil, bem como as disposições do Código de Procedimento  -/
theorem StaleCodeRef_1053 : citesMissing a2029 "anexo" "16" a3679 { act := "Lei 41/2013", art := "886-C", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings