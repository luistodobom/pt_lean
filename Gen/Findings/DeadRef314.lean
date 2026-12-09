import PtLaw.Basic
import Gen.Acts.S006
import Gen.Acts.S223
import Gen.Acts.S314
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 561/1976 art. 2 (decreto): Além dos casos contemplados no n.º 4 do artigo 1605.º do Código Civil, cessa ainda o impedimento do prazo internupcial se houver sepa -/
theorem DeadRef_4949 : citesRevoked a120586 "decreto" "2" a569 { act := "DL 47344/1966", art := "1605", sub := "n4", ctx := "" } := by decide +kernel

/-- DL 563/1976 art. 4 (decreto): o Decreto-Lei n.º 576/74, de 5 de Novembro, com base na equiparação prevista no artigo 10.º do Decreto-Lei n.º 414/70, de 27 de Agosto. -/
theorem DeadRef_4950 : citesRevoked a120588 "decreto" "4" a103655 { act := "DL 414/1970", art := "10", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings