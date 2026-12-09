import PtLaw.Basic
import Gen.Acts.S052
import Gen.Acts.S732
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 46/2006 art. 15 (decreto): rtigo 8.º e do disposto nos artigos 10.º a 13.º 3 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se à violação de infracções previstas no presente  -/
theorem StaleCodeRef_14082 : citesMissing a233744 "decreto" "15" a3602 { act := "Lei 7/2009", art := "614", sub := "", ctx := "" } := by decide +kernel

/-- DL 46/2006 art. 15 (decreto): rtigo 8.º e do disposto nos artigos 10.º a 13.º 3 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se à violação de infracções previstas no presente  -/
theorem StaleCodeRef_14083 : citesMissing a233744 "decreto" "15" a3602 { act := "Lei 7/2009", art := "640", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings