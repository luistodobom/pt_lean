import PtLaw.Basic
import Gen.Acts.S557
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 341/1992 art. 3 (decreto): 1 - A época normal tem duas chamadas. 1-A - Excepcionalmente, no ano de 1992, a época normal tem três chamadas. 2 - Cada estudante pode apresentar-se a todas as chamadas, sendo considerada apenas a prova da chamada em qu -/
theorem Spent_21085 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 61/1992 art. 3 (decreto): 1 - Os funcionários promovidos após 1 de Outubro de 1989 serão integrados em escalão da nova categoria a que corresponda um índice de valor não inferior a 10 pontos relativamente àquele a que teriam direito pela progress -/
theorem Spent_21086 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 61/1992 art. 9 (decreto): 1 - Os beneficiários das pensões referidas nos n.os 14.º e 15.º da Portaria n.º 77-A/92, de 5 de Fevereiro, com excepção dos abrangidos pelo disposto no número seguinte, beneficiam, durante o ano de 1992, do regime const -/
theorem Spent_21087 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 61/1992 art. 10 (decreto): Os funcionários e agentes integrados em escalão a que corresponda o índice 100 da escala salarial do regime geral da função pública serão remunerados, durante o ano de 1992, pelo valor correspondente ao índice 105. -/
theorem Spent_21088 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 62/1992 art. 22 (decreto): No ano de 1992 mantém-se suspensa a aplicação da alínea b) do artigo 97.º do Decreto-Lei n.º 519-D1/79, de 29 de Dezembro, pelo que o subsídio poderá ir até 70% dos encargos com remunerações certas e permanentes e segura -/
theorem Spent_21089 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 62/1992 art. 24 (decreto): É prorrogado até 31 de Dezembro de 1992 o prazo previsto nos artigos 1.º e 5.º do Decreto-Lei n.º 297/87, de 31 de Julho, sendo aplicável a este último o preceituado no n.º 1 do artigo 21.º do Decreto-Lei n.º 427/89, de  -/
theorem Spent_21090 : dateBefore 31 12 1992 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 17/1992/A art. 4 (decreto): 1 - Os funcionários que tenham mudado de categoria a partir de 1 de Outubro de 1989 transitam para a nova estrutura salarial, de acordo com a categoria de que são titulares à data da entrada em vigor do presente diploma. -/
theorem Spent_21091 : dateBefore 1 10 1989 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings