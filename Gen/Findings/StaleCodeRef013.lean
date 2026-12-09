import PtLaw.Basic
import Gen.Acts.S013
import Gen.Acts.S027
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 207/1995 art. 206 (anexo): errados a que se referem o § 2.º do artigo 255.º, o § único do artigo 259.º e o artigo 268.º do Regulamento Consular, bem como a nota de registo dos instrumentos de aprovaç -/
theorem StaleCodeRef_655 : citesMissing a1041 "anexo" "206" a1847 { act := "DL 71/2009", art := "268", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings