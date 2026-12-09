import PtLaw.Basic
import Gen.Acts.S937
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 25-A/2021 art. 2 (decreto): É prorrogada, até 31 de dezembro de 2021, a vigência do Decreto-Lei n.º 79-A/2020, de 1 de outubro, sem prejuízo da possibilidade de prorrogação após consulta dos parceiros sociais. -/
theorem Spent_22585 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 26-A/2021 art. 4 (decreto): O artigo 5.º-A do Decreto-Lei n.º 10-I/2020, de 26 de março, na sua redação atual, passa a ter a seguinte epígrafe: «Festivais e espetáculos de natureza análoga no ano de 2020». -/
theorem Spent_22586 : dateBefore 31 12 2020 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 18/2021 art. 3 (decreto): As alterações introduzidas pela presente lei aplicam-se, igualmente, aos concursos públicos ou outros meios de seleção, no setor público e privado, em curso durante o ano de 2021, incluindo aqueles cujo ato de adjudicaçã -/
theorem Spent_22587 : dateBefore 31 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 26-C/2021 art. 4 (decreto): 1 - Para efeitos de acesso e cálculo do apoio previsto no artigo 156.º da Lei n.º 75-B/2020, de 31 de dezembro, na sua redação atual, é relevante a última declaração trimestral disponível à data do requerimento, sem prej -/
theorem Spent_22588 : dateBefore 31 3 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 6-A/2021 art. 2 (decreto): A vigência do Decreto n.º 6/2021, de 3 de abril, é prorrogada até às 23:59 h do dia 18 de abril de 2021. -/
theorem Spent_22589 : dateBefore 18 4 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 5/2021/M art. 14 (decreto): 1 - Os fundos de maneio podem ser constituídos por um valor a definir pelos órgãos dirigentes dos serviços e organismos que tenham autorização para aprovar a respetiva despesa, até ao limite máximo de um duodécimo da res -/
theorem Spent_22590 : dateBefore 29 12 2021 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings