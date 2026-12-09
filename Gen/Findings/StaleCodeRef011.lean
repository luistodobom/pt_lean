import PtLaw.Basic
import Gen.Acts.S011
import Gen.Acts.S026
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 20/1990 art. 6 (corpo):  montantes. 2 - À dedução referida no número anterior é aplicável o disposto no artigo 87.º-A do Código do IVA. 3 - Decorridos mais de 90 dias sobre a restituição indevida o -/
theorem StaleCodeRef_349 : citesMissing a887 "corpo" "6" a1800 { act := "DL 102/2008", art := "87-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings