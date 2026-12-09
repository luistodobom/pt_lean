import PtLaw.Basic
import Gen.Acts.S294
import Gen.Acts.S377
import Gen.Acts.S384
import Gen.Acts.S401
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 228/1981 art. 2 (decreto): a) Em 1980, por pagamento adiantado, nos termos do artigo 3.º do Decreto-Lei n.º 447/75, de 20 de Agosto - 23899020$70; b) Em 1981 -30000000$ -/
theorem DeadRef_5968 : citesRevoked a140872 "decreto" "2" a116860 { act := "DL 447/1975", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Portaria 668/1981 art. 2 (decreto): a Agricultura e Pescas, para além dos membros da Comissão referidos no n.º 1 do artigo 2.º do Decreto-Lei n.º 256/80, de 30 de Julho, com as alterações constantes do Decr -/
theorem DeadRef_5969 : citesRevoked a141080 "decreto" "2" a136456 { act := "DL 256/1980", art := "2", sub := "n1", ctx := "" } := by decide +kernel

/-- Portaria 668/1981 art. 5 (decreto): ão e actualização dos levantamentos e análises referidos nas alíneas a) e b) do artigo 4.º do Decreto-Lei n.º 256/80, de 30 de Julho, nomeadamente dados respeitantes à ca -/
theorem DeadRef_5970 : citesRevoked a141080 "decreto" "5" a136456 { act := "DL 256/1980", art := "4", sub := "a", ctx := "" } := by decide +kernel

/-- Portaria 668/1981 art. 5 (decreto): ão e actualização dos levantamentos e análises referidos nas alíneas a) e b) do artigo 4.º do Decreto-Lei n.º 256/80, de 30 de Julho, nomeadamente dados respeitantes à ca -/
theorem DeadRef_5971 : citesRevoked a141080 "decreto" "5" a136456 { act := "DL 256/1980", art := "4", sub := "b", ctx := "" } := by decide +kernel

/-- DRR 39/1981/A art. 30 (decreto):  de 1981, atento o regime ora estabelecido, salvo as já concedidas ao abrigo do artigo 9.º do Decreto Regional n.º 9/80/A, de 5 de Abril. 2 - ... -/
theorem DeadRef_5972 : citesRevoked a141104 "decreto" "30" a135132 { act := "DRg 9/1980/A", art := "9", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings