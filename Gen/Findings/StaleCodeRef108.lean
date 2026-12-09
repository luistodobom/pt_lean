import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S108
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44098/1961 art. 3 (decreto): ância do disposto nos artigos 1.º e 2.º deste decreto será punida com a pena do artigo 453.º do Código Penal, sem prejuízo da nulidade dos respectivos actos ou contractos p -/
theorem StaleCodeRef_3814 : citesMissing a84777 "decreto" "3" a1040 { act := "DL 48/1995", art := "453", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings