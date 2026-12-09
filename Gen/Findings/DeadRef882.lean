import PtLaw.Basic
import Gen.Acts.S044
import Gen.Acts.S882
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 11/2016/M art. 1 (decreto): sidência do Governo é o departamento do Governo, a que se refere a alínea a) do artigo 1.º do Decreto Regulamentar Regional n.º 2/2015/M, de 12 maio, que tem por missão a -/
theorem DeadRef_16612 : citesRevoked a259500 "decreto" "1" a2947 { act := "DRR 2/2015/M", art := "1", sub := "a", ctx := "" } := by decide +kernel

/-- DRR 11/2016/M art. 5 (decreto): endência. 2 - As atribuições das Unidades de Gestão a que se referem o n.º 3 do artigo 12.º do Decreto Regulamentar Regional n.º 2/2015/M de 12 de maio, são asseguradas po -/
theorem DeadRef_16613 : citesRevoked a259500 "decreto" "5" a2947 { act := "DRR 2/2015/M", art := "12", sub := "n3", ctx := "" } := by decide +kernel

end PtLaw.Findings