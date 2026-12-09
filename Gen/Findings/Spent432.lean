import PtLaw.Basic
import Gen.Acts.S432
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 314/1983 art. 2 (decreto): 2 - O reembolso do empréstimo referido no número anterior efectuar-se-á em 5 anuidades iguais de capital e juros, vencendo-se a 1.ª em 30 de Junho de 1987. 3 - Os juros do empréstimo referido no n.º 1, vencidos até 30 de -/
theorem Spent_20693 : dateBefore 30 6 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 314/1983 art. 3 (decreto): 1 - É prorrogado para 30 de Junho de 1987 o vencimento da 1.ª amortização do empréstimo no montante de 7526393$70 concedido pelo Estado Português ao Estado da Guiné-Bissau, aprovado pelo Decreto-Lei n.º 113/78, de 30 de  -/
theorem Spent_20694 : dateBefore 30 6 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 314/1983 art. 4 (decreto): É prorrogado até 31 de Dezembro de 1983 o prazo de utilização do empréstimo de 140 milhões de escudos concedido pelo Estado Português ao Estado da Guiné-Bissau, pela Lei n.º 18/77, de 1 de Março, sendo a verba remanescen -/
theorem Spent_20695 : dateBefore 31 12 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings