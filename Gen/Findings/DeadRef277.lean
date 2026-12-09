import PtLaw.Basic
import Gen.Acts.S246
import Gen.Acts.S273
import Gen.Acts.S277
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 458/1974 art. 2 (decreto): o Secretário de Estado das Pescas, publicado nos termos do disposto no n.º 4 do artigo 4.º do Decreto-Lei n.º 240/74, de 5 de Junho, fica integrado na Secretaria de Estad -/
theorem DeadRef_4672 : citesRevoked a113703 "decreto" "2" a112919 { act := "DL 240/1974", art := "4", sub := "n4", ctx := "" } := by decide +kernel

/-- DL 479/1974 art. 1 (decreto): a da Moeda antes de decorrido o período de três anos a que se refere o n.º 1 do artigo 14.º do Decreto-Lei n.º 225/72. -/
theorem DeadRef_4673 : citesRevoked a113785 "decreto" "1" a107831 { act := "DL 225/1972", art := "14", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings