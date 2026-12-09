import PtLaw.Basic
import Gen.Acts.S907
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DR 5/2018 art. 2 (decreto): São abrangidos pelo presente decreto regulamentar os pensionistas de invalidez, velhice e sobrevivência do sistema de segurança social e os pensionistas por aposentação, reforma e sobrevivência do regime de proteção soci -/
theorem Spent_22405 : dateBefore 31 12 2017 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 53/2018 art. 7 (decreto): No ano de 2018, para efeitos de atribuição de subsídio por cessação de atividade aos trabalhadores independentes, nos termos do Decreto-Lei n.º 65/2012, de 15 de março, o critério de dependência económica à data da cessa -/
theorem Spent_22406 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2018/M art. 14 (decreto): 1 - Os fundos de maneio podem ser constituídos por um valor a definir pelos órgãos dirigentes dos serviços e organismos que tenham autorização para aprovar a respetiva despesa, até ao limite máximo de um duodécimo da res -/
theorem Spent_22407 : dateBefore 27 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 9/2018/M art. 19 (decreto): 1 - No ano de 2018, a aquisição, a permuta, a locação financeira, bem como o aluguer de duração superior a 30 dias de veículos a motor, destinados ao transporte de pessoas e bens ou para outros fins, incluindo ambulância -/
theorem Spent_22408 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 211/2018 art. 38 (decreto): 1 - O resultado final de cada candidato exprime-se através de uma das seguintes situações: a) Colocado (par instituição/curso); b) Não colocado; c) Excluído da candidatura. 2 - A decisão de não colocado e de excluído da  -/
theorem Spent_22409 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 211/2018 art. 53 (decreto): Pela emissão de documentos que visem comprovar os resultados de um processo de candidatura ao ensino superior no ano de 2018 ou em anos anteriores, ou a satisfação de condições para a candidatura ao ensino superior portu -/
theorem Spent_22410 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 216/2018 art. 9 (decreto): Até à emissão e distribuição dos novos cartões, os respetivos titulares continuam a utilizar os modelos atualmente em uso, aprovados respetivamente pela Portaria n.º 14 975, de 5 de agosto de 1954, e pela Portaria n.º 73 -/
theorem Spent_22411 : dateBefore 5 8 1954 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings