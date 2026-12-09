import PtLaw.Basic
import Gen.Acts.S008
import Gen.Acts.S013
import Gen.Acts.S107
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 44064/1961 art. 94 (decreto): tas passadas pelos serviços de registo o disposto no artigo 213.º e no n.º 1 do artigo 215.º do Código do Notariado. -/
theorem StaleCodeRef_3810 : citesMissing a84651 "decreto" "94" a1041 { act := "DL 207/1995", art := "215", sub := "n1", ctx := "" } := by decide +kernel

/-- Decreto 44064/1961 art. 101 (decreto): razo de 48 horas, depois de observar, se for caso disso, o disposto no n.º 2 do artigo 251.º do Código do Registo Predial, deve o funcionário reclamado enviar à Direcção-Ge -/
theorem StaleCodeRef_3811 : citesMissing a84651 "decreto" "101" a714 { act := "DL 224/1984", art := "251", sub := "n2", ctx := "" } := by decide +kernel

/-- Decreto 44064/1961 art. 102 (decreto): uicas, com as necessárias adaptações, o disposto no n.º 2 do artigo 252.º e nos artigos 255.º e 257.º do Código do Registo Predial. -/
theorem StaleCodeRef_3812 : citesMissing a84651 "decreto" "102" a714 { act := "DL 224/1984", art := "255", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 44064/1961 art. 102 (decreto): uicas, com as necessárias adaptações, o disposto no n.º 2 do artigo 252.º e nos artigos 255.º e 257.º do Código do Registo Predial. -/
theorem StaleCodeRef_3813 : citesMissing a84651 "decreto" "102" a714 { act := "DL 224/1984", art := "257", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings