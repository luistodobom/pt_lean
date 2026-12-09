import PtLaw.Basic
import Gen.Acts.S948
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 40/2022 art. 2 (decreto): Durante o ano de 2022, excecionalmente e com o limite de 20 viagens de pesca por ano, não é aplicável o disposto no n.º 2 do artigo 7.º da Portaria n.º 1102-G/2000, de 22 de novembro, na sua redação atual, podendo ser ca -/
theorem Spent_22654 : dateBefore 31 12 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 57/2022 art. 2 (decreto): Os artigos 4.º e 9.º da Portaria n.º 255-A/2021, de 18 de novembro, na sua redação atual, passam a ter a seguinte redação: «Artigo 4.º [...] 1 - ... 2 - ... 3 - A realização dos TRAg de uso profissional abrangidos pela p -/
theorem Spent_22655 : dateBefore 28 2 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 63/2022 art. 2 (decreto): O artigo 11.º e o anexo ii do Regulamento do Sistema de Incentivos às Empresas «Promoção da Bioeconomia Sustentável», aprovado pela Portaria n.º 262/2021, de 23 de novembro, passam a ter a seguinte redação: «Artigo 11.º  -/
theorem Spent_22656 : dateBefore 27 1 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 63-A/2022 art. 2 (decreto): É alterado o artigo 2.º-A da Portaria n.º 301-A/2018, de 23 de novembro, na sua redação atual, o qual passa a ter a seguinte redação: «Artigo 2.º-A [...] 1 - Até 30 de abril de 2022, a taxa do ISP aplicável à gasolina co -/
theorem Spent_22657 : dateBefore 30 4 2022 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 85/2022 art. 8 (decreto): A admissão ao curso ocorre com o cumprimento, cumulativo, dos seguintes requisitos por parte dos militares: a) Pertencer à categoria de sargentos do quadro técnicos de saúde, especialidade de enfermagem; b) Ter requerido -/
theorem Spent_22658 : dateBefore 31 7 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings