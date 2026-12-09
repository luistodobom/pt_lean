import PtLaw.Basic
import Gen.Acts.S004
import Gen.Acts.S039
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 13/2019/M art. 35 (anexo): lica, pretendam prestar serviço no SESARAM, E. P. E., é aplicável o disposto no artigo 22.º-A do Estatuto do Serviço Nacional de Saúde. 2 - O regime de mobilidade interna te -/
theorem StaleCodeRef_166 : citesMissing a488 "anexo" "35" a2598 { act := "DL 52/2022", art := "22-A", sub := "", ctx := "" } := by decide +kernel

/-- DLR 13/2019/M art. 37 (anexo): ontratados para prestar serviço no SESARAM, E. P. E., nos termos do disposto no artigo 22.º-A do Estatuto do Serviço Nacional de Saúde é aplicável, automaticamente, o regime -/
theorem StaleCodeRef_167 : citesMissing a488 "anexo" "37" a2598 { act := "DL 52/2022", art := "22-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings