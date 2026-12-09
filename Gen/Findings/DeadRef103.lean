import PtLaw.Basic
import Gen.Acts.S102
import Gen.Acts.S103
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 43854/1961 art. 108 (decreto): N.º 7) "Subsídios do Estado»: Alínea a) "Nos termos da alínea b) do artigo 9.º do Decreto-Lei n.º 43825, de 27 de Julho de 1961» ... 5244947$40 Alínea b) "Nos -/
theorem DeadRef_3801 : citesRevoked a84005 "decreto" "108" a83916 { act := "DL 43825/1961", art := "9", sub := "b", ctx := "" } := by decide +kernel

/-- Decreto 43854/1961 art. 108 (decreto): 5, de 27 de Julho de 1961» ... 5244947$40 Alínea b) "Nos termos da alínea c) do artigo 9.º do Decreto-Lei n.º 43825, de 27 de Julho de 1961» ... 4382710$00 N.º 8) "Para p -/
theorem DeadRef_3802 : citesRevoked a84005 "decreto" "108" a83916 { act := "DL 43825/1961", art := "9", sub := "c", ctx := "" } := by decide +kernel

end PtLaw.Findings