import PtLaw.Basic
import Gen.Acts.S064
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 29/2011 art. 1 (corpo): As regras sobre a determinação do vencimento de exercício dos conservadores, notários e oficiais dos registos e do notariado fixadas transitoriamente pela Portaria n.º 1448/2001, de 22 de Dezembro, e aplicadas nos anos s -/
theorem Spent_18291 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 275-B/2011 art. 6 (corpo): O desconto a aplicar aos pedidos de atribuição do ASECE que se efectuem até 31 de Dezembro de 2011 produz efeitos a partir de 1 de Outubro de 2011, ou na data em que o cliente se tornou elegível para aplicação do ASECE,  -/
theorem Spent_18292 : dateBefore 31 12 2011 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 318/2011 art. 31 (anexo): De acordo com o estipulado no artigo 9.º do Decreto-Lei n.º 20/96, de 19 de março, o mecanismo de compensação de sinistralidade destina-se a compensar as empresas de seguros pelo excesso de sinistralidade que ocorra dura -/
theorem Spent_18293 : dateBefore 22 10 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 318/2011 art. 33 (anexo): 1 - A adesão ao mecanismo de compensação de sinistralidade é facultativa, não podendo a empresa de seguros celebrar contrato de resseguro na parte de responsabilidade que corresponde ao Estado. 2 - As empresas de seguros -/
theorem Spent_18294 : dateBefore 30 3 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 209/2011 art. 26 (decreto): Aos desempenhos ocorridos nos anos de 2004 a 2010, ambos inclusive, é aplicável o disposto no artigo 113.º da Lei n.º 12-A/2008, de 27 de Fevereiro. -/
theorem Spent_18295 : dateBefore 31 12 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 423/2012 art. 2 (decreto): As equipas de projeto constituídas mantêm-se apenas até à execução dos respetivos mandatos, nos seguintes termos:a) Equipa de Projeto Cooperação Estatística até 31 de Março de 2013; b) Equipa de Projeto Estatísticas So -/
theorem Spent_18296 : dateBefore 30 6 2013 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 104/2012 art. 1-A (corpo): A título excecional, no ano de 2012, os períodos dos compromissos previstos nas alíneas a) e b) do n.º 3 do artigo 16.º da Portaria n.º 229-B/2008, de 6 de março, com a redação dada pela Portaria n.º 814/2010, de 27 de a -/
theorem Spent_18297 : dateBefore 31 12 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings