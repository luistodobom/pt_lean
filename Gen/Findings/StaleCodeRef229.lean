import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S229
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 22/1971 art. 2 (decreto): ulado e a sua falta de cumprimento dará lugar a procedimento para os efeitos do artigo 455.º do Código Penal. 3. O não cumprimento dos registos de venda pode dar lugar, alé -/
theorem StaleCodeRef_4276 : citesMissing a104715 "decreto" "2" a1040 { act := "DL 48/1995", art := "455", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings