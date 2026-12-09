import PtLaw.Basic
import Gen.Acts.S702
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DLR 20/2003/A art. 5 (decreto): O artigo 4.º do Decreto Legislativo Regional n.º 10/2000/A, de 12 de Maio, aditado pelo Decreto Legislativo Regional n.º 23/2001/A, de 13 de Novembro, passa a ter a seguinte redacção: "Artigo 4.º [...] O regime previsto  -/
theorem Spent_21644 : dateBefore 30 6 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 106/2003 art. 7 (decreto): 1 - As organizações de operadores oleícolas podem solicitar um adiantamento ao INGA, no valor máximo de 90% do financiamento comunitário previsto no programa de actividades aprovado, devendo, neste caso, apresentar prova -/
theorem Spent_21645 : dateBefore 31 5 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings