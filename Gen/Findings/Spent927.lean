import PtLaw.Basic
import Gen.Acts.S927
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 105/2020 art. 1 (decreto): A presente portaria procede à prorrogação, até 31 de dezembro de 2020, do prazo de vigência previsto no artigo 5.º da Portaria n.º 89/2020, de 7 de abril, que adota medidas excecionais, decorrentes da epidemia COVID-19,  -/
theorem Spent_22490 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 34/2020/M art. 1 (decreto): É fixado em 745,00(euro) (setecentos e quarenta e cinco euros), para valer no ano de 2020, o valor do metro quadrado padrão para efeitos da indústria da construção civil. -/
theorem Spent_22491 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 125-A/2020 art. 3 (decreto): 1 - O prazo estabelecido no n.º 5 do artigo 14.º da Portaria n.º 151/2016, de 25 de maio, para a conclusão do serviço de aconselhamento agrícola ou florestal é, automaticamente, prorrogado até 30 de dezembro de 2020. 2 - -/
theorem Spent_22492 : dateBefore 30 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings