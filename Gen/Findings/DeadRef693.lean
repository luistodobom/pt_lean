import PtLaw.Basic
import Gen.Acts.S016
import Gen.Acts.S530
import Gen.Acts.S637
import Gen.Acts.S693
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 18-A/2002 art. 3 (decreto): ntra em vigor no dia seguinte ao da sua publicação. 2 - A nova redacção dada ao artigo 6.º da Lei n.º 43/98, de 6 de Agosto, só é aplicável aos titulares nomeados a parti -/
theorem DeadRef_13274 : citesRevoked a221382 "decreto" "3" a207133 { act := "Lei 43/1998", art := "6", sub := "", ctx := "" } := by decide +kernel

/-- DL 177/2002 art. 1 (decreto): É prorrogado o regime de instalação previsto no artigo 18.º do Decreto-Lei n.º 241/99, de 15 de Junho, até à nomeação do órgão ao qual comp -/
theorem DeadRef_13275 : citesRevoked a221493 "decreto" "1" a1211 { act := "DL 241/1999", art := "18", sub := "", ctx := "" } := by decide +kernel

/-- Decreto 27/2002 art. 1 (decreto): ra ou equipamento de apoio à zona empresarial do Padrão, nos termos do n.º 1 do artigo 4.º do Decreto-Lei n.º 93/90, de 19 de Março. 4 - Caso não se venha a concretizar o -/
theorem DeadRef_13277 : citesRevoked a221730 "decreto" "1" a175183 { act := "DL 93/1990", art := "4", sub := "n1", ctx := "" } := by decide +kernel

end PtLaw.Findings