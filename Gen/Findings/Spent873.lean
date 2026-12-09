import PtLaw.Basic
import Gen.Acts.S873
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 75/2015 art. 15 (decreto): Os técnicos auditores e empresas de auditoria cujo reconhecimento foi efetuado até à data de entrada em vigor da presente lei podem manter-se no exercício das atividades pelo prazo de três anos, a contar da data de entra -/
theorem Spent_22219 : dateBefore 20 7 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 77/2015 art. 15 (decreto): As entidades intermunicipais aprovam ou adaptam o regulamento interno referido no n.º 2 do artigo 106.º da Lei n.º 75/2013, de 12 de setembro, na sua redação atual, em conformidade com o disposto na presente lei, até 31  -/
theorem Spent_22220 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 143/2015 art. 1 (decreto): O presente decreto-lei procede à terceira alteração ao Decreto-Lei n.º 108/2010, de 13 de outubro, alterado pelos Decretos-Leis n.os 201/2012, de 27 de agosto, e 136/2013, de 7 de outubro, que estabelece o regime jurídic -/
theorem Spent_22221 : dateBefore 17 6 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 85/2015 art. 3 (decreto): No ano de 2015 não se aplica a regra prevista no n.º 3 do artigo 17.º da Lei n.º 56/2012, de 8 de novembro, nos termos da qual as prestações a transferir para as juntas de freguesia devem ser de igual valor. -/
theorem Spent_22222 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings