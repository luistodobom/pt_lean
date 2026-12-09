import PtLaw.Basic
import Gen.Acts.S919
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 255-A/2019 art. 8 (decreto): A presente requisição civil produz efeitos até ao dia 21 de agosto de 2019. -/
theorem Spent_22457 : dateBefore 21 8 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 255-B/2019 art. 3 (decreto): A intervenção das Forças Armadas na presente requisição civil tem um caráter de progressividade e pode ser mobilizada até ao dia 21 de agosto de 2019. -/
theorem Spent_22458 : dateBefore 21 8 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 62/2019 art. único (decreto): A presente lei procede à prorrogação, até 31 de dezembro de 2019, da vigência do observatório técnico independente para análise, acompanhamento e avaliação dos incêndios florestais e rurais que ocorram no território naci -/
theorem Spent_22459 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 6/2019/M art. 1 (decreto): É fixado em 745,00 (euro), para valer no ano de 2019, o valor do metro quadrado padrão para efeitos da indústria da construção civil. -/
theorem Spent_22460 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings