import PtLaw.Basic
import Gen.Acts.S047
import Gen.Acts.S865
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 18/2014/M art. 42 (decreto):  provenientes da União Europeia no âmbito do FEADER, nos termos da alínea i) do artigo 108.º da Lei n.º 13/91, de 5 de junho, alterada pela Lei n.º 130/99, de 21 de agosto, -/
theorem MissingRef_16472 : citesMissing a257722 "decreto" "42" a3351 { act := "Lei 13/1991", art := "108", sub := "i", ctx := "" } := by decide +kernel

/-- DLR 18/2014/M art. 42 (decreto): as elegíveis dos projetos cofinanciados pelo FEADER, nos termos da alínea g) do artigo 108.º da Lei n.º 13/91, de 5 de junho, alterada pela Lei n.º 130/99, de 21 de agosto; -/
theorem MissingRef_16473 : citesMissing a257722 "decreto" "42" a3351 { act := "Lei 13/1991", art := "108", sub := "g", ctx := "" } := by decide +kernel

end PtLaw.Findings