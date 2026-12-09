import PtLaw.Basic
import Gen.Acts.S264
import Gen.Acts.S290
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 285-A/1975 art. 1 (decreto):  funcionários dos serviços do Ministério das Finanças não incluídos no n.º 2 do artigo 46.º do Decreto-Lei n.º 506/73, de 9 de Outubro, com excepção dos vinculados a servi -/
theorem DeadRef_4768 : citesRevoked a116201 "decreto" "1" a111234 { act := "DL 506/1973", art := "46", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings