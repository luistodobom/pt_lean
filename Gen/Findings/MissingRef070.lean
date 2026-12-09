import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S032
import Gen.Acts.S070
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 302-B/2016 art. 4 (corpo): ue se refere o artigo 7.º-A, bem como a regra de conversão de moeda prevista no artigo 4.º-I do Decreto-Lei n.º 61/2013, de 10 de maio. -/
theorem MissingRef_2625 : citesMissing a4988 "corpo" "4" a2135 { act := "DL 61/2013", art := "4-I", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 298/2016 art. 1 (decreto): n.º 4 do artigo 53.º do Decreto-Lei n.º 63/2007, de 6 de novembro e no n.º 2 do artigo 65.º do Decreto-Lei n.º 53/2007, de 31 de agosto. 3 - São aprovadas as tabelas e mod -/
theorem MissingRef_2643 : citesMissing a5033 "decreto" "1" a1704 { act := "DL 53/2007", art := "65", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings