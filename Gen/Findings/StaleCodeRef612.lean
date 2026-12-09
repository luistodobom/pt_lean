import PtLaw.Basic
import Gen.Acts.S049
import Gen.Acts.S612
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 49/1996 art. 6 (decreto): o. 2 - Entram imediatamente em vigor as alíneas a), d) e e) do artigo 106.º e o artigo 111.º do Estatuto dos Tribunais Administrativos e Fiscais. 3 - A partir da publicação -/
theorem StaleCodeRef_11182 : citesMissing a200201 "decreto" "6" a3461 { act := "Lei 13/2002", art := "111", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings