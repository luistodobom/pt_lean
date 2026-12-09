import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S761
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 114/2008 art. 1 (decreto):  Código de Processo Civil; d) Distribuição por meios electrónicos, prevista nos artigos 209.º-A, 211.º, 213.º, 214.º e 219.º do Código de Processo Civil; e) Prática de actos processuais por meios electrón -/
theorem StaleCodeRef_14602 : citesMissing a240405 "decreto" "1" a3679 { act := "Lei 41/2013", art := "209-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings