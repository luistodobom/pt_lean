import PtLaw.Basic
import Gen.Acts.S052
import Gen.Acts.S730
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 215/2005 art. 46 (decreto): 1 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se às infracções decorrentes da violação do presen -/
theorem StaleCodeRef_14008 : citesMissing a232716 "decreto" "46" a3602 { act := "Lei 7/2009", art := "614", sub := "", ctx := "" } := by decide +kernel

/-- DL 215/2005 art. 46 (decreto): 1 - O regime geral previsto nos artigos 614.º a 640.º do Código do Trabalho aplica-se às infracções decorrentes da violação do presen -/
theorem StaleCodeRef_14009 : citesMissing a232716 "decreto" "46" a3602 { act := "Lei 7/2009", art := "640", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings