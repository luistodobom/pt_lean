import PtLaw.Basic
import Gen.Acts.S030
import Gen.Acts.S031
import Gen.Acts.S866
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 29/2015 art. 1 (decreto):  decreto-lei institui o Conselho Florestal Nacional (CFN), previsto no n.º 3 do artigo 3.º do Decreto-Lei n.º 135/2012, de 29 de junho, e regula a sua natureza, as suas c -/
theorem DeadRef_16491 : citesRevoked a257889 "decreto" "1" a2093 { act := "DL 135/2012", art := "3", sub := "n3", ctx := "" } := by decide +kernel

/-- DRR 1/2015/M art. 2 (anexo): ou estrangeiras que elaboram viagens organizadas tal como definidas no n.º 2 do artigo 15.º do Decreto-Lei n.º 61/2011 de 6 de maio, as que as vendem ou propõem para venda -/
theorem DeadRef_16492 : citesRevoked a257952 "anexo" "2" a2021 { act := "DL 61/2011", art := "15", sub := "n2", ctx := "" } := by decide +kernel

end PtLaw.Findings