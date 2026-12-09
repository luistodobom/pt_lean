import PtLaw.Basic
import Gen.Acts.S153
import Gen.Acts.S173
import Gen.Acts.S292
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 329/1975 art. 3 (decreto): esentante permanente, será confiada a uma das entidades mencionadas no § 1.º do artigo 19.º do Decreto-Lei n.º 47331, de 23 de Novembro de 1966. -/
theorem DeadRef_4776 : citesRevoked a116388 "decreto" "3" a95290 { act := "DL 47331/1966", art := "19", sub := "", ctx := "" } := by decide +kernel

/-- DL 346/1975 art. 1 (decreto): dades que não reúnam os requisitos de nacionalidade portuguesa estabelecidos no artigo 22.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965. -/
theorem DeadRef_4777 : citesRevoked a116444 "decreto" "1" a91911 { act := "DL 46312/1965", art := "22", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings