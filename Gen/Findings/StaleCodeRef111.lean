import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S111
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 44235/1962 art. 15 (decreto): rtigo 10.º, alínea e) a esta multa acrescerá a responsabilidade estabelecida no artigo 453.º do Código Penal quando a omissão for cometida dolosamente; se o pagamento vier  -/
theorem StaleCodeRef_3818 : citesMissing a85267 "decreto" "15" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings