import PtLaw.Basic
import Gen.Acts.S487
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 28/1987 art. 6 (decreto): 1) Ser comercializados até 30 de Junho de 1988, desde que tenham sido produzidos antes de 1 de Janeiro de 1987; 2) Ser utilizados, desde que tenham sido produzidos ou comercializados antes de 1 de Janeiro de 1987; 3) Ser -/
theorem Spent_20866 : dateBefore 30 6 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 5/1987 art. 2 (decreto): A dívida vencida e vincenda, de capital, juros contratuais e juros de mora, até 30 de Junho de 1986, resultante de operações efectuadas por intermédio de instituições de crédito portuguesas e de créditos directamente con -/
theorem Spent_20867 : dateBefore 30 6 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 5/1987 art. 5 (decreto): Sobre o montante consolidado previsto no artigo 1.º incidirão juros, contados a partir de 30 de Junho de 1986 até 30 de Junho de 1996 ou até à data do seu completo reembolso, calculados na base de seis meses, renovável,  -/
theorem Spent_20868 : dateBefore 30 6 1996 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings