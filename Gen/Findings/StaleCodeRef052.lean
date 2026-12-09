import PtLaw.Basic
import Gen.Acts.S033
import Gen.Acts.S052
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 64-B/2011 art. 41 (decreto): resso nos quadros permanentes e não contabiliza os casos especiais previstos no artigo 301.º do Estatuto dos Militares das Forças Armadas. 3 - A distribuição dos quantitat -/
theorem StaleCodeRef_2559 : citesMissing a3631 "decreto" "41" a2242 { act := "DL 90/2015", art := "301", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings