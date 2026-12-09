import PtLaw.Basic
import Gen.Acts.S857
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 77-A/2014 art. 9 (decreto): 1 - Os valores transferidos nos termos da Portaria n.º 1418/2008, de 9 de dezembro, relativos ao ano de 2013, serão acertados em 2014 nos termos determinados no seu artigo 4.º, devendo o apuramento do acerto ocorrer até  -/
theorem Spent_22161 : dateBefore 31 12 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 52/2014 art. 2 (decreto): 1 - O regime estabelecido nos artigos 32.º, 34.º e 38.º do Decreto-Lei n.º 155/92, de 28 de julho, é aplicável às escolas do ensino não superior e serviços periféricos externos do Ministério dos Negócios Estrangeiros (MN -/
theorem Spent_22162 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 52/2014 art. 23 (decreto): Assumem as competências de serviços processadores, durante o ano de 2014, os gabinetes de gestão financeira, as secretarias-gerais e outros departamentos ou serviços que, através do sistema de informação contabilística,  -/
theorem Spent_22163 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 52/2014 art. 36 (decreto): 1 - O regime previsto no artigo 37.º do Decreto-Lei n.º 36/2013, de 11 de março, alterado pelo Decreto-Lei n.º 105/2013, de 30 de julho, é prorrogado, a título excecional, até 31 de dezembro de 2014. 2 - Sem prejuízo do  -/
theorem Spent_22164 : dateBefore 31 12 2014 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 52/2014 art. 45 (decreto): 1 - Não é permitido contrair encargos que não possam ser pagos até 7 de janeiro de 2015. 2 - A data limite para a emissão de meios de pagamento é 31 de dezembro de 2014, podendo ser efetuadas reemissões de ficheiros de p -/
theorem Spent_22165 : dateBefore 7 1 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings