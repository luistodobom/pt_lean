import PtLaw.Basic
import Gen.Acts.S732
import Gen.Acts.S805
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 608/2010 art. 2 (decreto): Para a campanha de 2010-2011, os prazos fixados nos n.os 1 e 4 do artigo 6.º da Portaria n.º 177/2006, de 22 de Fevereiro, terminam, respectivamente, em 25  -/
theorem DeadRef_15537 : citesRevoked a248294 "decreto" "2" a233708 { act := "Portaria 177/2006", art := "6", sub := "n1", ctx := "" } := by decide +kernel

/-- Portaria 608/2010 art. 2 (decreto): Para a campanha de 2010-2011, os prazos fixados nos n.os 1 e 4 do artigo 6.º da Portaria n.º 177/2006, de 22 de Fevereiro, terminam, respectivamente, em 25  -/
theorem DeadRef_15538 : citesRevoked a248294 "decreto" "2" a233708 { act := "Portaria 177/2006", art := "6", sub := "n4", ctx := "" } := by decide +kernel

end PtLaw.Findings