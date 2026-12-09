import PtLaw.Basic
import Gen.Acts.S308
import Gen.Acts.S367
import Gen.Acts.S400
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 186/1981 art. 1 (decreto): Os funcionários mencionados no n.º 1 do artigo 6.º do Decreto-Lei n.º 365/79, de 4 de Setembro, que venham a ser integrados nos qu -/
theorem DeadRef_5964 : citesRevoked a140659 "decreto" "1" a132424 { act := "DL 365/1979", art := "6", sub := "n1", ctx := "" } := by decide +kernel

/-- DL 207/1981 art. 1 (decreto):  o Fundo de Fomento de Exportação comparticipar nos encargos a que se referem o artigo 7.º, n.º 1, alínea d), e o artigo 11.º do Decreto-Lei n.º 288/76, de 22 de Abril, anteriores à data d -/
theorem DeadRef_5965 : citesRevoked a140782 "decreto" "1" a119529 { act := "DL 288/1976", art := "7", sub := "n1/d", ctx := "" } := by decide +kernel

/-- DL 207/1981 art. 1 (decreto): comparticipar nos encargos a que se referem o artigo 7.º, n.º 1, alínea d), e o artigo 11.º do Decreto-Lei n.º 288/76, de 22 de Abril, anteriores à data de celebração do c -/
theorem DeadRef_5966 : citesRevoked a140782 "decreto" "1" a119529 { act := "DL 288/1976", art := "11", sub := "", ctx := "" } := by decide +kernel

/-- DL 207/1981 art. 1 (decreto): m metas anuais ou plurianuais estejam previstas na informação a que se refere o artigo 24.º, n.º 9, do Decreto-Lei n.º 288/76, e esta tenha sido homologada pelo Ministro do Comér -/
theorem DeadRef_5967 : citesRevoked a140782 "decreto" "1" a119529 { act := "DL 288/1976", art := "24", sub := "n9", ctx := "" } := by decide +kernel

end PtLaw.Findings