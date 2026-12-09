import PtLaw.Basic
import Gen.Acts.S811
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 100/2010 art. 7 (decreto): São assegurados pelo IFAP, I. P., os encargos resultantes das transferências previstas no presente decreto-lei até à publicação do despacho referido no n.º 2 do artigo 4.º Visto e aprovado em Conselho de Ministros de 16  -/
theorem Spent_21981 : dateBefore 9 9 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 17/2010/A art. 5 (decreto): 1 - Até à aprovação e entrada em vigor do Orçamento da Região para o ano de 2011, mantém-se a expressão orçamental da estrutura orgânica anterior, com as adaptações decorrentes do estabelecido no número seguinte. 2 - O G -/
theorem Spent_21982 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings