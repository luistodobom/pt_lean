import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S497
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 357/1987 art. 17 (decreto): ntidades representadas no conselho geral. 2 - O conceito de funcionários é o do artigo 437.º do Código Penal. 3 - Os autos de notícia, participações e denúncias serão envia -/
theorem StaleCodeRef_8100 : citesMissing a166362 "decreto" "17" a1040 { act := "DL 48/1995", art := "437", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings