import PtLaw.Basic
import Gen.Acts.S250
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 395/1972 art. 2 (decreto): Em 1972 ... 2940000$00 Em 1973 ... 6060000$00 2. À importância a despender no ano de 1973 acresce o saldo do ano anterior. Marcello Caetano - Augusto Victor Coelho - João Maria Leitão de Oliveira Martins. Promulgado em 3 -/
theorem Spent_19957 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 406/1972 art. único (decreto): Continua suspensa, até 31 de Dezembro de 1975, a cobrança das anuidades do reembolso do empréstimo de 337450000$00 concedido à província de Cabo Verde nos termos do Decreto-Lei n.º 42479, de 31 de Agosto de 1959. Visto e -/
theorem Spent_19958 : dateBefore 31 12 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 410/1972 art. 1 (decreto): É autorizado o Ministro das Finanças a prorrogar, por uma ou mais vezes, e até ao máximo de dez anos, o prazo de amortização do capital de quaisquer empréstimos anuais concedidos e a conceder à província ultramarina de S -/
theorem Spent_19959 : dateBefore 26 3 1968 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 423/1972 art. 2 (decreto): O produto do empréstimo será utilizado até 31 de Dezembro de 1972 e aplicado integralmente no financiamento de obras rodoviárias a cargo da Junta Autónoma de Estradas de Moçambique, que se enquadram nos objectivos do III -/
theorem Spent_19960 : dateBefore 31 12 1972 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 432/1972 art. 1 (decreto): dos trabalhos de conservação de fundos das bacias do terminal para petroleiros no porto de Leixões, até ao montante máximo de 14000000$00, no qual está incluído o de 1350000$00 destinado a imprevistos e a ocorrer ao prov -/
theorem Spent_19961 : dateBefore 16 9 1967 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings