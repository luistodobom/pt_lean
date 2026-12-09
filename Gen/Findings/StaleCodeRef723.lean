import PtLaw.Basic
import Gen.Acts.S052
import Gen.Acts.S723
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 50/2005 art. 43 (decreto): do disposto nos artigos 4.º a 7.º e 10.º a 42.º 3 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se às infracções decorrentes da violação do dispos -/
theorem StaleCodeRef_13842 : citesMissing a230253 "decreto" "43" a3602 { act := "Lei 7/2009", art := "614", sub := "", ctx := "" } := by decide +kernel

/-- DL 50/2005 art. 43 (decreto): do disposto nos artigos 4.º a 7.º e 10.º a 42.º 3 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se às infracções decorrentes da violação do dispos -/
theorem StaleCodeRef_13843 : citesMissing a230253 "decreto" "43" a3602 { act := "Lei 7/2009", art := "640", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings