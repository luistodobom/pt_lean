import PtLaw.Basic
import Gen.Acts.S020
import Gen.Acts.S053
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 201/2003 art. 2 (corpo): bens penhoráveis, nos termos do disposto no n.º 3 do artigo 832.º e no n.º 6 do artigo 833.º-B do Código de Processo Civil. 3 - Na sequência de despacho judicial, procede-se  -/
theorem StaleCodeRef_1017 : citesMissing a1445 "corpo" "2" a3679 { act := "Lei 41/2013", art := "833-B", sub := "n6", ctx := "" } := by decide +kernel

end PtLaw.Findings