import PtLaw.Basic
import Gen.Acts.S059
import Gen.Acts.S723
import Gen.Acts.S894
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 162/2017 art. único (decreto): A percentagem a que se refere o n.º 3 do artigo 22.º do Decreto-Lei n.º 47/2005, de 24 de fevereiro, é fixada em 5 % do montante con -/
theorem DeadRef_16745 : citesRevoked a261015 "decreto" "único" a230221 { act := "DL 47/2005", art := "22", sub := "n3", ctx := "" } := by decide +kernel

/-- Portaria 172/2017 art. 4 (decreto): 1 - Para efeitos de aplicação do disposto no artigo 7.º da Portaria n.º 1102-F/2000, de 22 de novembro, alterado pela Portaria n.º 244/ -/
theorem DeadRef_16746 : citesRevoked a261056 "decreto" "4" a4191 { act := "Portaria 1102-F/2000", art := "7", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings