import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S191
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48272/1968 art. 51 (decreto): ntitativo em dívida, no mínimo de 200$00, sem prejuízo das sanções previstas no artigo 453.º do Código Penal, se houver abuso de confiança. -/
theorem StaleCodeRef_4056 : citesMissing a98195 "decreto" "51" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings