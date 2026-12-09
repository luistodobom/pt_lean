import PtLaw.Basic
import Gen.Acts.S542
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 81/1991 art. 7 (decreto): 1 - O valor das ajudas a atribuir nos termos desta subsecção é de 35% do valor do investimento em capital fundiário e de 20% do valor do investimento em capital de exploração fixo, sendo, no entanto, de 45% e 30%, respec -/
theorem Spent_20998 : dateBefore 31 12 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 81/1991 art. 62 (decreto): 1 - É mantida em vigor toda a legislação complementar do Decreto-Lei n.º 79-A/87, de 18 de Fevereiro, até à publicação de novas medidas ao abrigo do presente decreto-lei. 2 - Os artigos 8.º, 9.º, 20.º e 21.º, relativos à -/
theorem Spent_20999 : dateBefore 1 1 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 89/1991 art. 2 (decreto): As empresas devem apresentar ao Instituto de Gestão e Alienação do Património Habitacional do Estado, até ao dia 30 de Junho de 1991, requerimento convenientemente instruído, a fim de ser remetido à Inspecção-Geral de Ob -/
theorem Spent_21000 : dateBefore 30 6 1991 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RAR 9/1991 art. 58 (decreto): 1 - O presente Acordo está sujeito a ratificação, aceitação ou aprovação pelos governos signatários, em conformidade com os respectivos procedimentos constitucionais ou institucionais. 2 - Os instrumentos de ratificação, -/
theorem Spent_21001 : dateBefore 1 1 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings