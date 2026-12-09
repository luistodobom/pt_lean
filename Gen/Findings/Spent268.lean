import PtLaw.Basic
import Gen.Acts.S268
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 737/1973 art. 2 (decreto): Em 1973 ... 180000$00 Em 1974 ... 750000$00 2. À importância a despender no ano de 1974 acresce o saldo que se apurar no ano que lhe antecede. Marcello Caetano - Augusto Victor Coelho - João Maria Leitão de Oliveira Mart -/
theorem Spent_20071 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 738/1973 art. 2 (decreto): Em 1973 ... 1390000$00 Em 1974 ... 1390000$00 2. À importância a despender no ano de 1974 acresce o saldo que se apurar no ano que lhe antecede. Marcello Caetano - Augusto Victor Coelho - João Maria Leitão de Oliveira Ma -/
theorem Spent_20072 : dateBefore 31 12 1974 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 9/1974 art. 23 (decreto): 1. Até à publicação dos diplomas referidos no artigo 5.º, os conselhos gerais serão formados pelas entidades que constituem as juntas actuais, com excepção do que se refere às Juntas Autónomas dos Portos do Centro, dos P -/
theorem Spent_20073 : dateBefore 5 9 1944 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings