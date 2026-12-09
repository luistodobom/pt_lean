import PtLaw.Basic
import Gen.Acts.S010
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 376-A/1989 art. 3 (corpo): 1 - Sem prejuízo do disposto no número seguinte, são revogados o livro I do Contencioso Aduaneiro, aprovado pelo Decreto-Lei n.º 31664, de 22 de Novembro de 1941, e os Decretos-Leis n.os 187/83, de 13 de Maio, e 424/86,  -/
theorem Spent_17570 : dateBefore 22 11 1941 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 215/1989 art. 4 (decreto): As obrigações de qualquer tipo, que não sejam de dívida pública, e os títulos de participação e certificados de consignação que venham a ser emitidos durante o ano de 1989 beneficiam da redução de 20% do respectivo rendi -/
theorem Spent_17571 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 215/1989 art. 7 (decreto): 1 - Poderão ser deduzidos, nos termos previstos nos Decretos-Leis n.os 197-C/86, de 18 de Julho, e 161/87, de 6 de Abril, nas colectas do IRS ou do IRC relativas ao período da entrada em funcionamento dos bens, 4% do val -/
theorem Spent_17572 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 215/1989 art. 8 (decreto): 1 - Poderão ainda ser deduzidos, nos termos previstos nos Decretos-Leis n.os 197-C/86, de 18 de Julho, e 161/87, de 6 de Abril, nas colectas do IRS ou do IRC relativas ao período da entrada em funcionamento dos bens, 4%  -/
theorem Spent_17573 : dateBefore 31 12 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings