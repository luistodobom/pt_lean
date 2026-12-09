import PtLaw.Basic
import Gen.Acts.S092
import Gen.Acts.S171
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 47240/1966 art. 6 (decreto): plos executados pelo Estado, sem prejuízo da aplicação da regra estabelecida no artigo 98.º do Decreto-Lei n.º 43335, de 19 de Novembro de 1960, nos casos correspondentes  -/
theorem DeadRef_3966 : citesRevoked a94957 "decreto" "6" a82223 { act := "DL 43335/1960", art := "98", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings