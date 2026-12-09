import PtLaw.Basic
import Gen.Acts.S769
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 156/2008 art. 3 (decreto): 1 - A comercialização dos géneros alimentícios que contenham tremoço e produtos à base de tremoço e moluscos e produtos à base de moluscos é permitida até 23 de Dezembro de 2008, salvo o disposto no número seguinte. 2 -  -/
theorem Spent_21840 : dateBefore 31 5 2009 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 828/2008 art. 26 (anexo): 1 - As despesas efectuadas após 1 de Janeiro de 2007 são consideradas elegíveis quando sejam satisfeitas cumulativamente as seguintes condições: a) Os candidatos apresentem os pedidos de apoio até ao primeiro concurso em -/
theorem Spent_21841 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 38/2008/A art. 4 (anexo): O POTRAA vigorará até ao final do ano 2015, devendo ser revisto pelo Governo Regional até ao termo da sua vigência. CAPÍTULO II Normas de dimensionamento e de aplicação comum -/
theorem Spent_21842 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 846/2008 art. 27 (anexo): 1 - As despesas efectuadas após 1 de Janeiro de 2007 são consideradas elegíveis, quando sejam satisfeitas cumulativamente as seguintes condições: a) Os candidatos apresentem os pedidos de apoio até ao primeiro concurso e -/
theorem Spent_21843 : dateBefore 1 1 2007 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings