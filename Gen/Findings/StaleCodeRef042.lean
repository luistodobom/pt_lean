import PtLaw.Basic
import Gen.Acts.S008
import Gen.Acts.S042
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 55/1980 art. 138 (corpo): azo de quarenta e oito horas, depois de observar, se for caso disso, o n.º 2 do artigo 253.º do Código do Registo Predial, deve o funcionário reclamado enviar à Direcção-Ge -/
theorem StaleCodeRef_1937 : citesMissing a2797 "corpo" "138" a714 { act := "DL 224/1984", art := "253", sub := "n2", ctx := "" } := by decide +kernel

/-- DR 55/1980 art. 140 (corpo): uicas, com as necessárias adaptações, o disposto no n.º 2 do artigo 254.º e nos artigos 257.º e 259.º do Código do Registo Predial. -/
theorem StaleCodeRef_1938 : citesMissing a2797 "corpo" "140" a714 { act := "DL 224/1984", art := "257", sub := "", ctx := "" } := by decide +kernel

/-- DR 55/1980 art. 140 (corpo): uicas, com as necessárias adaptações, o disposto no n.º 2 do artigo 254.º e nos artigos 257.º e 259.º do Código do Registo Predial. -/
theorem StaleCodeRef_1939 : citesMissing a2797 "corpo" "140" a714 { act := "DL 224/1984", art := "259", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings