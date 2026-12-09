import PtLaw.Basic
import Gen.Acts.S266
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 617/1973 art. 4 (decreto): 1. As folhas, requisições de fundos e títulos necessários à liquidação do suplemento eventual deverão dar entrada nas respectivas delegações da Direcção-Geral da Contabilidade Pública até ao dia 7 de Dezembro de 1973. 2. -/
theorem Spent_20050 : dateBefore 7 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 636/1973 art. 2 (decreto): Em 1973 ... 196000$00 Em 1974 ... 1144000$00 2. À importância a despender no ano de 1974 acresce o saldo que se apurar no ano que lhe antecede. Marcello Caetano - Augusto Victor Coelho - João Maria Leitão de Oliveira Mar -/
theorem Spent_20051 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 640/1973 art. 2 (decreto): Em 1973 ... 2900000$00 Em 1974 ... 3200000$00 2. À importância a despender no ano de 1974 acresce o saldo apurado no ano anterior. Marcello Caetano - Augusto Victor Coelho - João Maria Leitão de Oliveira Martins. Promulg -/
theorem Spent_20052 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 642/1973 art. 16 (decreto): As províncias de Cabo Verde, Guiné, S. Tomé e Príncipe e Timor ficam dispensadas de concorrer, no ano de 1974, para a cobertura das despesas que nos termos legais, devam constituir encargos comuns do ultramar na metrópol -/
theorem Spent_20053 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 656/1973 art. 2 (decreto): Em 1973 - 363500$00. Em 1974 - 363500$00. 2. À importância a despender no ano de 1974 acresce o saldo que se apurar no ano que lhe antecede. Marcello Caetano - Augusto Victor Coelho - João Maria Leitão de Oliveira Martin -/
theorem Spent_20054 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 662/1973 art. único (decreto): A importância das obrigações de fomento ultramarino, 6%, 1969, III Plano de Fomento, 1968-1973, a emitir no ano de 1973 pelo Governador-Geral de Moçambique, fixada pelo Decreto n.º 78/73, de 2 de Março, em 300000 contos, -/
theorem Spent_20055 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings