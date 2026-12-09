import PtLaw.Basic
import Gen.Acts.S225
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 487/1970 art. 6 (decreto): Os encargos a que der lugar a execução deste decreto-lei serão reembolsados ao Estado pelo Cofre dos Conservadores, Notários e Funcionários de Justiça, mediante guia de receita processada pela 4.ª Repartição da Direcção- -/
theorem Spent_19841 : dateBefore 30 9 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 489/1970 art. 3 (decreto): Os encargos resultantes da execução do presente diploma são satisfeitos, até ao fim do ano económico de 1970, pelas disponibilidades das dotações inscritas no Orçamento Geral do Estado destinadas ao Ministério da Marinha -/
theorem Spent_19842 : dateBefore 14 10 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 491/1970 art. 2 (decreto): 1. São isentos de contribuição predial durante seis anos os rendimentos dos prédios rústicos cujos proprietários ou rendeiros, dispondo isoladamente de explorações agrícolas com áreas que não excedam o disposto no § únic -/
theorem Spent_19843 : dateBefore 24 11 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 514/1970 art. 6 (decreto): Os encargos resultantes da execução do presente diploma serão suportados no ano económico corrente por conta das correspondentes dotações orçamentais até que se proceda às correcções no orçamento que se mostrarem necessá -/
theorem Spent_19844 : dateBefore 29 10 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 522/1970 art. 8 (decreto): Todos os encargos relativos à execução do presente diploma serão satisfeitos no ano de 1970 pelas disponibilidades da verba consignada a "Remunerações certas ao pessoal em exercício - Pessoal dos quadros aprovados por le -/
theorem Spent_19845 : dateBefore 31 12 1970 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings