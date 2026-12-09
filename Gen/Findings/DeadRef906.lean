import PtLaw.Basic
import Gen.Acts.S659
import Gen.Acts.S698
import Gen.Acts.S906
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 155/2018 art. 6 (decreto): ra efeitos de transferência por conveniência de serviço, nos termos do n.º 1 do artigo 39.º do Decreto-Lei n.º 557/99, de 17 de dezembro. -/
theorem DeadRef_16803 : citesRevoked a262679 "decreto" "6" a212471 { act := "DL 557/1999", art := "39", sub := "n1", ctx := "" } := by decide +kernel

/-- Lei 23/2018 art. 2 (decreto): e o contexto o exija; c) «Autoridade da Concorrência», a Autoridade criada pelo artigo 1.º do Decreto-Lei n.º 10/2003, de 18 de janeiro, com os Estatutos aprovados pelo D -/
theorem DeadRef_16804 : citesRevoked a262689 "decreto" "2" a222971 { act := "DL 10/2003", art := "1", sub := "", ctx := "" } := by decide +kernel

end PtLaw.Findings