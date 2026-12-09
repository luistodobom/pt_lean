import PtLaw.Basic
import Gen.Acts.S053
import Gen.Acts.S773
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 226/2008 art. 12 (decreto): centro de arbitragem referida no n.º 4. 3 - Aplica-se ao cônjuge do executado o artigo 864.º-A do Código de Processo Civil, devendo, nos casos em que intentar acção de separa -/
theorem StaleCodeRef_14957 : citesMissing a243103 "decreto" "12" a3679 { act := "Lei 41/2013", art := "864-A", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings