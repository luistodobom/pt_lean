import PtLaw.Basic
import Gen.Acts.S101
import Gen.Acts.S107
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 18824/1961 art. 1 (decreto):  Santa Casa da Misericórdia de Lisboa, com a constituição que lhe foi dada pelo artigo 16.º do Decreto-Lei n.º 43777, de 3 de Julho de 1961. 2.º A comissão executiva. 3.º  -/
theorem DeadRef_3808 : citesRevoked a84586 "decreto" "1" a83754 { act := "DL 43777/1961", art := "16", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 18824/1961 art. 2 (decreto): s desportivas a incluir nos mesmos concursos. 12.º Fixar, dentro dos limites do artigo 13.º do Decreto-Lei n.º 43777, de 3 de Julho de 1961, a percentagem do capital resul -/
theorem DeadRef_3809 : citesRevoked a84586 "decreto" "2" a83754 { act := "DL 43777/1961", art := "13", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings