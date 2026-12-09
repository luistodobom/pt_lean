import PtLaw.Basic
import Gen.Acts.S024
import Gen.Acts.S901
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 152/2017 art. 5 (decreto): e entrada em vigor do presente decreto-lei, as obrigações previstas no n.º 1 do artigo 16.º do Decreto-Lei n.º 306/2007, de 27 de agosto, impendem sobre o delegante ou con -/
theorem DeadRef_16767 : citesRevoked a261983 "decreto" "5" a1671 { act := "DL 306/2007", art := "16", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 152/2017 art. 5 (decreto): gor à data de entrada em vigor do presente decreto-lei, concedidas ao abrigo do artigo 13.º do Decreto-Lei n.º 306/2007, de 27 de agosto, mantêm-se válidas até ao seu term -/
theorem DeadRef_16768 : citesRevoked a261983 "decreto" "5" a1671 { act := "DL 306/2007", art := "13", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings