import PtLaw.Basic
import Gen.Acts.S843
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 429/2012 art. 1 (decreto): O fator de sustentabilidade aplicável às pensões de velhice do regime geral de segurança social e às pensões de aposentação iniciadas em 2013 e às pensões de invalidez do regime geral de segurança social convoladas em pe -/
theorem Spent_22083 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 42/2012/M art. 6 (decreto): 1 - Para fazer face às necessidades de financiamento, incluindo as decorrentes das iniciativas de apoio e reconstrução na Região Autónoma da Madeira na sequência da intempérie de 20 de fevereiro de 2010, fica o Governo R -/
theorem Spent_22084 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 42/2012/M art. 58 (decreto): As receitas depositadas nos cofres da Região até 31 de março de 2014 que digam respeito a cobranças efetuadas em 2013 poderão excecionalmente ser consideradas com referência a 31 de dezembro de 2013. -/
theorem Spent_22085 : dateBefore 31 3 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 1/2013 art. 1 (decreto): O artigo 3.º da Lei n.º 55/2010, de 24 de dezembro, passa a ter a seguinte redação: "Artigo 3.º [...] 1 - A subvenção destinada ao financiamento dos partidos políticos, prevista na Lei n.º 19/2003, de 20 de junho, com a  -/
theorem Spent_22086 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 17/2013 art. 1 (decreto): 1 - O número de estagiários admitidos à frequência da edição do PEPAC com início no ano de 2013 é mil novecentos e cinco (1.905). 2 - O número de estagiários, destinado às entidades promotoras de acordo com as áreas de e -/
theorem Spent_22087 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings