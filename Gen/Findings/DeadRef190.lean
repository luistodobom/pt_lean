import PtLaw.Basic
import Gen.Acts.S153
import Gen.Acts.S190
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 48200/1968 art. 2 (decreto): s se conformarão com a legislação portuguesa, sendo-lhe aplicável o disposto no artigo 3.º e no n.º 1 do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e o -/
theorem DeadRef_4050 : citesRevoked a97877 "decreto" "2" a91911 { act := "DL 46312/1965", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 48200/1968 art. 2 (decreto): gislação portuguesa, sendo-lhe aplicável o disposto no artigo 3.º e no n.º 1 do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e o respectivo despacho do Co -/
theorem DeadRef_4051 : citesRevoked a97877 "decreto" "2" a91911 { act := "DL 46312/1965", art := "21", sub := "n1", ctx := "" } := by decide +kernel

/-- Decreto 48200/1968 art. 2 (decreto): constantes das alíneas seguintes: a) A renda de exploração referida no § 1.º do artigo 4.º do citado regulamento, quando esta seja feita por arrendatário e não pela conce -/
theorem DeadRef_4052 : citesRevoked a97877 "decreto" "2" a91911 { act := "DL 46312/1965", art := "4", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings