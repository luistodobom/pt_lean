import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S350
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 266/1978 art. 3 (decreto):  1.º do presente diploma serão punidos com as penas correspondentes ao crime do artigo 476.º do Código Penal, sem prejuízo da responsabilidade civil que ao caso couber. 2 - -/
theorem StaleCodeRef_5300 : citesMissing a128519 "decreto" "3" a1040 { act := "DL 48/1995", art := "476", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings