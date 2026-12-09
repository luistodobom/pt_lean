import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S070
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 298/2016 art. 1 (decreto): n.º 4 do artigo 53.º do Decreto-Lei n.º 63/2007, de 6 de novembro e no n.º 2 do artigo 65.º do Decreto-Lei n.º 53/2007, de 31 de agosto. 3 - São aprovadas as tabelas e mod -/
theorem MissingRef_3554 : citesMissing a5033 "decreto" "1" a1704 { act := "DL 53/2007", art := "65", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings