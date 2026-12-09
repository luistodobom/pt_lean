import PtLaw.Basic
import Gen.Acts.S720
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 230/2004 art. 35 (decreto): 1 - Em derrogação da regra estabelecida no artigo 24.º, até 13 de Fevereiro de 2011 é permitido aos produtores, aquando da venda de EEE novos, indicarem nas tabelas de preços e nas facturas os custos da gestão de REEE. 2 -/
theorem Spent_21693 : dateBefore 13 2 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 233/2004 art. 32 (decreto): 1 - O Instituto do Ambiente envia, anualmente, à Comissão Europeia um relatório sobre a aplicação do presente diploma, incluindo, em particular, informação sobre: a) Atribuição de licenças de emissão; b) Funcionamento do -/
theorem Spent_21694 : dateBefore 30 6 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 240-A/2004 art. 2 (decreto): 1 - Como compensação pela transferência das responsabilidades referidas no artigo anterior, o Fundo de Pensões do Pessoal da CGD transferirá para a CGA, em numerário ou em títulos da dívida pública portuguesa, o valor gl -/
theorem Spent_21695 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 241-A/2004 art. 2 (decreto): 1 - Como compensação pela transferência das responsabilidades referidas no artigo anterior, o Fundo de Pensões do Pessoal da CGD transferirá para a CGA, em numerário ou em títulos da dívida pública portuguesa, o valor gl -/
theorem Spent_21696 : dateBefore 31 12 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings