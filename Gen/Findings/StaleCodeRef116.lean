import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S116
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 44510/1962 art. 8 (decreto): antitativo em falta, no mínimo de 200$00, sem prejuízo das sanções previstas no artigo 453.º do Código Penal, se houver abuso de confiança; c) A entrega nos cofres do Estad -/
theorem StaleCodeRef_3842 : citesMissing a86126 "decreto" "8" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings