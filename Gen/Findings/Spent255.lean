import PtLaw.Basic
import Gen.Acts.S255
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 28/1973 art. único (decreto): A redução do imposto de camionagem devido pelos transportes de mercadorias licenciados nos termos do disposto nos artigos 42.º e 43.º do Decreto n.º 46066, de 7 de Dezembro de 1964, será nos anos de 1973 e 1974 de 40 por -/
theorem Spent_19999 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 30/1973 art. 2 (decreto): Ficam validadas as entregas a companhias de navegação das receitas a que se refere o artigo anterior, que até esta data foram efectuadas nos termos do disposto no despacho n.º 84, de 21 de Outubro de 1967, do Ministro da -/
theorem Spent_20000 : dateBefore 1 2 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Decreto 49/1973 art. único (decreto): Nos termos do n.º 2 do artigo 1.º do Decreto-Lei n.º 49414, de 24 de Novembro de 1969, é fixada em 300000 contos a importância das obrigações a emitir, no ano de 1973, pelo Governador-Geral de Angola, ao abrigo do n.º 1  -/
theorem Spent_20001 : dateBefore 31 12 1973 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings