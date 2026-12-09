import PtLaw.Basic
import Gen.Acts.S176
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 47468/1966 art. 2 (decreto): 25000000$00 no ano de 1966; 106415253$50 no ano de 1967. § único. À importância fixada para 1967 acresce o saldo do ano anterior. Publique-se e cumpra-se como nele se contém. Paços do Governo da República, 31 de Dezembro -/
theorem Spent_19519 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47472/1966 art. 16 (decreto): a) Durante o ano de 1967 as horas extraordinárias serão retribuídas com o acréscimo de 10 por cento sobre a retribuição horária normal e o trabalho prestado em dias de descanso com o acréscimo de 20 por cento sobre a ret -/
theorem Spent_19520 : dateBefore 1 1 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47483/1967 art. 87 (decreto): O alistamento na companhia de alunos far-se-á no dia 1 de Outubro. O alistamento implica para o aluno a obrigação de servir na Armada durante oito anos, a contar da promoção a guarda-marinha e de prestar serviço nos subm -/
theorem Spent_19521 : dateBefore 21 5 1935 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47504/1967 art. único (decreto): É a Direcção-Geral dos Serviços Hidráulicos autorizada a despender no ano de 1967 a importância de 4800000$00, ou a que se apurar como saldo do contrato, para execução da empreitada das obras de melhoramento do porto da  -/
theorem Spent_19523 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 47505/1967 art. único (decreto): É a Direcção-Geral dos Serviços Hidráulicos autorizada a despender no ano de 1967 a importância de 10000000$00, ou a que se apurar como saldo do contrato no ano anterior, para a execução da empreitada das obras de melhor -/
theorem Spent_19524 : dateBefore 31 12 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings