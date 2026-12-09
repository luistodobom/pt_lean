import PtLaw.Basic
import Gen.Acts.S017
import Gen.Acts.S652
import Gen.Acts.S705
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- RCM 113/2003 art. 2 (anexo): stir na sujeição do licenciamento das acções urbanísticas previstas no n.º 3 do artigo 107.º do Decreto-Lei n.º 380/99, de 22 de Setembro prévio parecer vinculativo de uma  -/
theorem DeadRef_13510 : citesRevoked a224743 "anexo" "2" a1257 { act := "DL 380/1999", art := "107", sub := "n3", ctx := "" } := by decide +kernel

/-- DRR 20/2003/M art. 19 (decreto): ão exclusiva e horário de trinta e cinco horas semanais, nos termos do n.º 4 do artigo 24.º do Decreto-Lei n.º 286/99, de 27 de Julho. -/
theorem DeadRef_13511 : citesRevoked a224883 "decreto" "19" a210805 { act := "DL 286/1999", art := "24", sub := "n4", ctx := "" } := by decide +kernel

end PtLaw.Findings