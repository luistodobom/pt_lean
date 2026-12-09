import PtLaw.Basic
import Gen.Acts.S390
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 57/1980 art. 23 (decreto): 2 - Durante o período experimental, os serviços e organismos a que se refere o n.º 1 do artigo 20.º apresentarão ao membro do Governo competente relatório anual sobre as experiências colhidas em matéria de classificação  -/
theorem Spent_20557 : dateBefore 14 8 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 105/1980 art. 1 (decreto): É autorizado o Ministro das Finanças e do Plano a utilizar até final do ano de 1980 os saldos das verbas a que se referem os Decretos n.os 607/76, de 24 de Julho, e 60/79, de 4 de Julho, em pagamentos relacionados com op -/
theorem Spent_20558 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 63/1980 art. 1 (decreto): Os adidos que à entrada em vigor do presente diploma se encontrem integrados no quadro de supranumerários criado no Ministério da Educação e Ciência pela Portaria n.º 136/79, de 28 de Março, e ainda aqueles que, ao abrig -/
theorem Spent_20559 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 63/1980 art. 3 (decreto): 1 - O pessoal referido no artigo 1.º em serviço nas direcções de distrito escolar que se encontre provido nas categorias de chefe de secção ou de primeiro-oficial transitará, até ao limite dos lugares vagos do respectivo -/
theorem Spent_20560 : dateBefore 1 1 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 63/1980 art. 9 (decreto): Quando pela Direcção-Geral de Recrutamento e Formação venham a ser reclassificados, nos termos do artigo 2.º deste decreto, na categoria de chefe de serviços administrativos, funcionários integrados ou a integrar até 31  -/
theorem Spent_20561 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DR 63/1980 art. 10 (decreto): Para efeitos de aplicação do disposto no presente diploma, ao pessoal adido que for integrado até 31 de Dezembro de 1980 no quadro de supranumerários a que se refere a Portaria. n.º 136/79, de 28 de Março, em categorias  -/
theorem Spent_20562 : dateBefore 31 12 1980 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings