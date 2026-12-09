import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S101
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 43764/1961 art. 14 (decreto): tigo 10.º, alínea e); a esta multa acrescerá a responsabilidade estabelecida no artigo 453.º do Código Penal quando a omissão for cometida dolosamente. -/
theorem StaleCodeRef_3789 : citesMissing a83741 "decreto" "14" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings