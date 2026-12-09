import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S791
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 294/2009 art. 35 (decreto): - Nos casos previstos no n.º 5 do artigo 28.º, aplica-se o processo previsto no artigo 1429.º do Código de Processo Civil, o qual se reveste de carácter de urgência, não cab -/
theorem StaleCodeRef_15331 : citesMissing a246239 "decreto" "35" a3679 { act := "Lei 41/2013", art := "1429", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings