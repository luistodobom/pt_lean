import PtLaw.Basic
import Gen.Acts.S073
import Gen.Acts.S075
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 245/2021 art. 1 (decreto): to do Selo e respetivas instruções de preenchimento, a que se refere o n.º 2 do artigo 52.º-A do Código do Imposto do Selo, aprovado pela Portaria n.º 339/2019, de 1 de outu -/
theorem MissingRef_3667 : citesMissing a5310 "decreto" "1" a5205 { act := "Portaria 339/2019", art := "52-A", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings