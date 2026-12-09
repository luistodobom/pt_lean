import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S103
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43862/1961 art. 33 (decreto): antitativo em falta, acrescendo a esta multa a responsabilidade estabelecida no artigo 453.º do Código Penal, quando a omissão for cometida dolosamente. -/
theorem StaleCodeRef_3803 : citesMissing a84035 "decreto" "33" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings