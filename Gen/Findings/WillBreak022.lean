import PtLaw.Basic
import Gen.Acts.S009
import Gen.Acts.S022
import Gen.Acts.S024
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 81/2005 art. 22 (corpo): vem remeter à DGPA cópia das respectivas decisões, para os efeitos previstos no artigo 32.º do Decreto-Lei n.º 278/87, de 7 de Julho, na redacção dada pelo Decreto-Lei n.º -/
theorem WillBreak_1109 : citesSoonRevoked a1556 "corpo" "22" a799 { act := "DL 278/1987", art := "32", sub := "", ctx := "" } := by decide +kernel

/-- DL 67/2005 art. 6 (corpo):  conjuntos com os restantes estabelecimentos parceiros, nos termos fixados pelo artigo 43.º do Decreto-Lei n.º 74/2006, de 24 de Março. -/
theorem WillBreak_1123 : citesSoonRevoked a1562 "corpo" "6" a1650 { act := "DL 74/2006", art := "43", sub := "", ctx := "" } := by decide +kernel

/-- DL 42/2005 art. 6 (corpo): tras formas de concretizar a componente a que se refere a alínea b) do n.º 1 do artigo 20.º do Decreto-Lei n.º 74/2006, de 24 de Março, bem como a outros trabalhos da mesm -/
theorem WillBreak_1124 : citesSoonRevoked a1563 "corpo" "6" a1650 { act := "DL 74/2006", art := "20", sub := "n1/b", ctx := "" } := by decide +kernel

end PtLaw.Findings