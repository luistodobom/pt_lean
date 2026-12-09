import PtLaw.Basic
import Gen.Acts.S048
import Gen.Acts.S943
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 210/2021 art. 1 (decreto): nto de doentes em regime de ambulatório compulsivo, de acordo com o disposto no artigo 33.º da Lei n.º 36/98, de 24 de julho, na sua redação atual, beneficiam de um regime -/
theorem DeadRef_17180 : citesRevoked a267334 "decreto" "1" a3411 { act := "Lei 36/1998", art := "33", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings