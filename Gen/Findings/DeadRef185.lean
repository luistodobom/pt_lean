import PtLaw.Basic
import Gen.Acts.S107
import Gen.Acts.S153
import Gen.Acts.S185
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47952/1967 art. 28 (decreto): , em separado, pelas partes. Art. 14.º Para reembolso das despesas referidas no artigo 49.º do Decreto-Lei n.º 44063, de 28 de Novembro de 1961, e do imposto do selo corre -/
theorem DeadRef_4040 : citesRevoked a97111 "decreto" "28" a84648 { act := "DL 44063/1961", art := "49", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 47990/1967 art. 2 (decreto):  artigo 110.º do Código Comercial Português, sendo-lhes aplicável o disposto no artigo 3.º e no n.º 1 do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e o -/
theorem DeadRef_4044 : citesRevoked a97224 "decreto" "2" a91911 { act := "DL 46312/1965", art := "3", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 47990/1967 art. 2 (decreto): omercial Português, sendo-lhes aplicável o disposto no artigo 3.º e no n.º 1 do artigo 21.º do Decreto-Lei n.º 46312, de 28 de Abril de 1965, e o despacho do Conselho de M -/
theorem DeadRef_4045 : citesRevoked a97224 "decreto" "2" a91911 { act := "DL 46312/1965", art := "21", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings