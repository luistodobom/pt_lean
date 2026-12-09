import PtLaw.Basic
import Gen.Acts.S037
import Gen.Acts.S079
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 268/2025 art. 118-AA (anexo2): pologia de operação as entidades gestoras dos Centros Ciência Viva previstos no artigo 35.º do Decreto-Lei n.º 63/2019, de 16 de maio, na sua atual redação, e reconhecidas -/
theorem WillBreak_2822 : citesSoonRevoked a5563 "anexo2" "118-AA" a2442 { act := "DL 63/2019", art := "35", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 268/2025 art. 118-AA (anexo2): ia, bem como as entidades gestoras das Quintas Ciência Viva, previstas no mesmo artigo 35.º do Decreto-Lei n.º 63/2019, de 16 de maio. -/
theorem WillBreak_2823 : citesSoonRevoked a5563 "anexo2" "118-AA" a2442 { act := "DL 63/2019", art := "35", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings