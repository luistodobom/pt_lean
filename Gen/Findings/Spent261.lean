import PtLaw.Basic
import Gen.Acts.S261
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 362/1973 art. 1 (decreto): Continua válida até 31 de Dezembro de 1973 a lista de classificação do concurso para a categoria de reverificador-chefe do quadro técnico-aduaneiro comum do ultramar, publicada no Diário do Governo, 2.ª série, de 9 de Ab -/
theorem Spent_20031 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 373/1973 art. 1 (decreto): Fica o Ministro das Finanças autorizado a conceder, no ano de 1973, ao Gabinete do Plano do Zambeze um adiantamento reembolsável, no montante de 209000 contos, destinado a custear despesas a seu cargo decorrentes da exec -/
theorem Spent_20032 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 375/1973 art. 2 (decreto): Em 1973 ... 10000000$00 Em 1974 ... 650000$00 2. À importância a despender no ano de 1974 acresce o saldo apurado no ano anterior. Marcello Caetano - Augusto Victor Coelho - João Maria Leitão de Oliveira Martins. Promulg -/
theorem Spent_20033 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 380/1973 art. 3 (decreto): 2. Os assessores serão contratados mediante autorização do reitor ou seu substituto legal, até ao limite de cinco para cada Universidade. 3. Os assessores referidos nos números anteriores auferirão remuneração mensal equ -/
theorem Spent_20034 : dateBefore 24 11 1969 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings