import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S876
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 285/2015 art. 1 (anexo): rado e dos trabalhos de projeto e relatórios previstos na alínea b) do n.º 1 do artigo 20.º do mesmo diploma legal. -/
theorem WillBreak_16581 : citesSoonRevoked a258903 "anexo" "1" a1650 { act := "DL 74/2006", art := "20", sub := "n1/b", ctx := "" } := by decide +kernel

/-- Portaria 285/2015 art. 3 (anexo): trado ou um trabalho de projeto ou relatório previstos na alínea b) do n.º 1 do artigo 20.º do mesmo diploma legal; b) «Registo Nacional de Teses e Dissertações» (RENATES) -/
theorem WillBreak_16582 : citesSoonRevoked a258903 "anexo" "3" a1650 { act := "DL 74/2006", art := "20", sub := "n1/b", ctx := "" } := by decide +kernel

end PtLaw.Findings