import PtLaw.Basic
import Gen.Acts.S153
import Gen.Acts.S219
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 194/1970 art. 5 (decreto): ontrato, de acordo com a legislação em vigor, sendo-lhe aplicável o disposto no artigo 3.º e no n.º 1.º do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e -/
theorem DeadRef_4213 : citesRevoked a102956 "decreto" "5" a91911 { act := "DL 46312/1965", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 194/1970 art. 5 (decreto): gislação em vigor, sendo-lhe aplicável o disposto no artigo 3.º e no n.º 1.º do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e o despacho do Conselho de M -/
theorem DeadRef_4214 : citesRevoked a102956 "decreto" "5" a91911 { act := "DL 46312/1965", art := "21", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings