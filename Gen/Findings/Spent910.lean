import PtLaw.Basic
import Gen.Acts.S910
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 83/2018 art. 17 (decreto): O primeiro relatório referido no n.º 1 do artigo 11.º deve ser apresentado até 23 de dezembro de 2021. -/
theorem Spent_22425 : dateBefore 23 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 294/2018 art. 3 (decreto): São aditados o n.º 3 ao ponto 1.º e n.º 4 ao ponto 6.º, com a seguinte redação: «1.º 1 - [...]. 2 - [...]. 3 - Os veículos utilizados na atividade de transportes em táxi devem possuir idade inferior a dez anos a contar d -/
theorem Spent_22426 : dateBefore 31 12 2023 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 294-A/2018 art. 2 (decreto): O termo do prazo para submissão de candidaturas previsto no n.º 1 do artigo 7.º da Portaria n.º 232-B/2018, de 20 de agosto, alterado pela Portaria n.º 270/2018, de 28 de setembro, é prorrogado até 30 de novembro de 2018 -/
theorem Spent_22427 : dateBefore 30 11 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 294-A/2018 art. 3 (decreto): O termo do prazo para verificação dos prejuízos referido no n.º 2 do artigo 8.º da Portaria n.º 232-B/2018, de 20 de agosto, alterado pela Portaria n.º 270/2018, de 28 de setembro, é prorrogado até 31 de dezembro de 2018 -/
theorem Spent_22428 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Resolução da Assembleia Legislativa da Região Autónoma da Madeira 30/2018/M art. 1 (decreto): O presente diploma procede à primeira alteração à Lei n.º 49/2011, de 7 de setembro, que aprovou uma sobretaxa extraordinária sobre os rendimentos sujeitos a IRS auferidos no ano de 2011, alterando o Código do Imposto so -/
theorem Spent_22429 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings