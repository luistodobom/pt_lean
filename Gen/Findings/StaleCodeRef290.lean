import PtLaw.Basic
import Gen.Acts.S050
import Gen.Acts.S290
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 272/1975 art. 4 (decreto): o presente diploma. 2. Da decisão proferida poderá haver recurso, nos termos do artigo 527.º do Código de Justiça Militar. -/
theorem StaleCodeRef_4767 : citesMissing a116155 "decreto" "4" a3476 { act := "Lei 100/2003", art := "527", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings