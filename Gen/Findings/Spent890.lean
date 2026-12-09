import PtLaw.Basic
import Gen.Acts.S890
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 9/2017 art. 3 (decreto): As escolas básicas a quem foi concedida autorização excecional de funcionamento para o 1.º ciclo do ensino básico até ao final do presente ano escolar, num total de 64 (sessenta e quatro), são as constantes do anexo iii  -/
theorem Spent_22328 : dateBefore 2 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 22/2017 art. 7 (decreto): No que se refere à consignação da quota equivalente a 0,5 % do IRS liquidado relativamente ao ano de 2016: a) O prazo previsto no artigo 2.º, relativo à formalização da faculdade a que se refere o artigo 1.º, decorre até -/
theorem Spent_22329 : dateBefore 28 2 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 41-A/2017 art. 1 (decreto): A presente portaria procede ao encerramento da pesca do biqueirão (Engraulis encrasicholus) na subzona IX do Conselho Internacional de Exploração do Mar até dia 1 de fevereiro de 2017, às 00h00. -/
theorem Spent_22330 : dateBefore 1 2 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 41-A/2017 art. 2 (decreto): É encerrada a pesca e interdita a captura, manutenção a bordo e descarga de biqueirão (Engraulis encrasicholus) na subzona IX do Conselho Internacional de Exploração do Mar, por qualquer embarcação, até às 00:00 horas de -/
theorem Spent_22331 : dateBefore 1 2 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 25/2017 art. 1 (anexo): O presente anexo estabelece os princípios técnicos, a metodologia e as regras de operacionalização aplicáveis à primeira edição do Orçamento Participativo Portugal (OPP), no ano de 2017. -/
theorem Spent_22332 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- RCM 25/2017 art. 4 (anexo): 1 - Os projetos admitidos ao OPP abrangem, em Portugal Continental e no ano de 2017, as áreas das políticas públicas relacionadas com a Cultura, a Agricultura, a Ciência e a Educação e Formação de Adultos. 2 - Os projeto -/
theorem Spent_22333 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings