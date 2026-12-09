import PtLaw.Basic
import Gen.Acts.S771
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1137-B/2008 art. 29 (anexo): 1 - As despesas efectuadas após 1 de Janeiro de 2007 são consideradas elegíveis quando sejam satisfeitas cumulativamente as seguintes condições: a) Os candidatos apresentem os pedidos de apoio até ao primeiro concurso em -/
theorem Spent_21846 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1137-C/2008 art. 25 (anexo): 1 - As despesas efectuadas após 1 de Janeiro de 2007 são consideradas elegíveis quando sejam satisfeitas cumulativamente as seguintes condições: a) Os candidatos apresentem os pedidos de apoio até ao primeiro concurso em -/
theorem Spent_21847 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1137-D/2008 art. 26 (anexo): 1 - As despesas efectuadas após 1 de Janeiro de 2007 são consideradas elegíveis quando sejam satisfeitas cumulativamente as seguintes condições: a) Os candidatos apresentem os pedidos de apoio até ao primeiro concurso em -/
theorem Spent_21848 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1144/2008 art. 12 (decreto): As candidaturas apresentadas para a campanha de 2008-2009 são decididas até 30 de Janeiro de 2009 e para as campanhas seguintes o prazo de decisão será definido por despacho do Ministro da Agricultura, do Desenvolvimento -/
theorem Spent_21849 : dateBefore 30 1 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 203/2008 art. 7 (decreto): Os regulamentos internos do Hospital Professor Doutor Fernando Fonseca, E. P. E., são elaborados e submetidos a homologação do membro do Governo responsável pela área da saúde até 30 de Junho de 2009. -/
theorem Spent_21850 : dateBefore 30 6 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings