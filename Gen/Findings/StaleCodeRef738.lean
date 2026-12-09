import PtLaw.Basic
import Gen.Acts.S052
import Gen.Acts.S738
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 182/2006 art. 16 (decreto): rtigo 9.º e do disposto nos artigos 11.º a 14.º 3 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se às infracções da violação do presente decreto-l -/
theorem StaleCodeRef_14195 : citesMissing a235431 "decreto" "16" a3602 { act := "Lei 7/2009", art := "614", sub := "", ctx := "" } := by decide +kernel

/-- DL 182/2006 art. 16 (decreto): rtigo 9.º e do disposto nos artigos 11.º a 14.º 3 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se às infracções da violação do presente decreto-l -/
theorem StaleCodeRef_14196 : citesMissing a235431 "decreto" "16" a3602 { act := "Lei 7/2009", art := "640", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings