import PtLaw.Basic
import Gen.Acts.S023
import Gen.Acts.S026
import Gen.Acts.S050
import Gen.Acts.S703
import Gen.Acts.S878
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 345/2015 art. 1 (decreto):  cumpram com as especificações técnicas aprovadas pela APA, I. P., no âmbito do artigo 13.º do Decreto-Lei n.º 153/2003, de 11 de julho, na sua atual redação, disponibiliz -/
theorem DeadRef_16593 : citesRevoked a259031 "decreto" "1" a224374 { act := "DL 153/2003", art := "13", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 345/2015 art. 1 (decreto):  a operação hierarquicamente mais nobre, no cumprimento do disposto no n.º 1 do artigo 7.º do Decreto-Lei n.º 178/2006, de 5 de setembro, alterado pelo Decreto-Lei n.º 17 -/
theorem DeadRef_16594 : citesRevoked a259031 "decreto" "1" a1629 { act := "DL 178/2006", art := "7", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 233/2015 art. 1 (decreto): ece o regulamento do Fundo de Intervenção Ambiental (FIA), criado pelo n.º 1 do artigo 69.º da Lei n.º 50/2006, de 29 de agosto, alterada pela Lei n.º 89/2009, de 31 de ag -/
theorem DeadRef_16595 : citesRevoked a259037 "decreto" "1" a3528 { act := "Lei 50/2006", art := "69", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 233/2015 art. 4 (decreto): ao mesmo objetivo, designadamente ao cumprimento da missão prevista no n.º 2 do artigo 3.º do Decreto-Lei n.º 150/2008, de 30 de julho, alterado pelo Decreto-Lei n.º 72-A -/
theorem DeadRef_16596 : citesRevoked a259037 "decreto" "4" a1807 { act := "DL 150/2008", art := "3", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings