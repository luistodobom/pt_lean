import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S276
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 418/1974 art. 4 (decreto): A inobservância do preceituado no artigo 1.º será punida nos termos do artigo 453.º do Código Penal, sem prejuízo da nulidade dos respectivos actos ou contratos pr -/
theorem StaleCodeRef_4670 : citesMissing a113621 "decreto" "4" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings