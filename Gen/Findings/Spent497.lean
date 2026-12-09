import PtLaw.Basic
import Gen.Acts.S497
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 32/1987/A art. 17 (decreto): 1 - É revogado o Decreto Regulamentar Regional n.º 9/84/A, de 6 de Fevereiro. 2 - Até à aprovação do novo regulamento do CRB, mantém-se em vigor o Despacho Normativo n.º 296/84, de 31 de Dezembro, em tudo o que não contr -/
theorem Spent_20885 : dateBefore 3 11 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 383/1987 art. 7 (decreto): Durante o ano de 1987, os encargos financeiros resultantes da entrada em vigor do presente diploma são liquidados por conta das dotações do Orçamento do Estado atribuídas à Direcção-Geral dos Serviços Prisionais, provide -/
theorem Spent_20886 : dateBefore 31 12 1987 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings