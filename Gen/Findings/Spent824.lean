import PtLaw.Basic
import Gen.Acts.S824
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Resolução da Assembleia Legislativa da Região Autónoma dos Açores 8/2011/A art. único (decreto): O relatório final da Comissão Eventual para o Estudo e Elaboração das Propostas Legislativas Necessárias ao Desenvolvimento e Operacionalização da Terceira Revisão do Estatuto Político-Administrativo da Região Autónoma d -/
theorem Spent_22021 : dateBefore 30 11 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/2011/M art. 13 (decreto): 1 - No ano de 2011, a aquisição, a permuta e a locação financeira, bem como o aluguer de veículos com motor destinados ao transporte de pessoas e bens ou outros fins, incluindo ambulâncias, pelos serviços da administraçã -/
theorem Spent_22022 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 3/2011/M art. 21 (decreto): 1 - Os serviços, institutos e fundos autónomos deverão diligenciar no sentido da adopção do POCP durante o ano de 2011. 2 - A aplicação do POCP pelos serviços integrados do Governo Regional fica dependente da efectivação -/
theorem Spent_22023 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 14/2011/A art. 4 (decreto): 1 - Até à aprovação e entrada em vigor do Orçamento da Região para o ano de 2012, mantém-se a expressão orçamental da estrutura orgânica anterior, com as adaptações decorrentes do estabelecido no número seguinte. 2 - O G -/
theorem Spent_22024 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings