import PtLaw.Basic
import Gen.Acts.S918
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 218-B/2019 art. 38 (decreto): 1 - O resultado final de cada candidato exprime-se através de uma das seguintes situações: a) Colocado (par instituição/curso); b) Não colocado; c) Excluído da candidatura. 2 - A decisão de não colocado e de excluído da  -/
theorem Spent_22454 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 218-B/2019 art. 53 (decreto): Pela emissão de documentos que visem comprovar os resultados de um processo de candidatura ao ensino superior no ano de 2019 ou em anos anteriores, ou a satisfação de condições para a candidatura ao ensino superior portu -/
theorem Spent_22455 : dateBefore 31 12 2019 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 15/2019/A art. 3 (decreto): 1 - A contabilização do tempo de serviço docente prestado durante os períodos referidos no artigo 1.º realiza-se através do aditamento de tempo de serviço para efeitos de progressão, nos seguintes termos: i) Em 1 de sete -/
theorem Spent_22456 : dateBefore 1 9 2024 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings