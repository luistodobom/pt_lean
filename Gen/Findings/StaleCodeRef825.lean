import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S825
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 46/2011 art. 17 (decreto): ibunal da propriedade intelectual é efectuada por via electrónica nos termos do artigo 138.º-A do Código de Processo Civil. 2 - A tramitação dos processos da competência do t -/
theorem StaleCodeRef_15741 : citesMissing a250794 "decreto" "17" a3679 { act := "Lei 41/2013", art := "138-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings