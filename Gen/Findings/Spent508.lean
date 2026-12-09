import PtLaw.Basic
import Gen.Acts.S508
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 558/1988 art. 30 (decreto): São abrangidos por este regime os emigrantes portugueses ou seus familiares (tal como definido no artigo 54.º) que: a) Tenham residência permanente durante mais de dois anos no país de imigração e apresentem candidatura  -/
theorem Spent_20905 : dateBefore 19 7 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 290/1988 art. 6 (decreto): Sem prejuízo da tributação das respectivas actividades a partir da entrada em vigor do presente diploma, os jurisconsultos, advogados e solicitadores, anteriormente abrangidos pela alínea a) do n.º 1 do artigo 9.º do CIV -/
theorem Spent_20906 : dateBefore 30 9 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 37/1988/A art. 2 (decreto): Os actuais directores dos centros de emprego e o subdirector do Centro de Formação Profissional dos Açores mantêm-se em funções, de acordo com o estatuto definido pela legislação que ora se altera, até ao primeiro provim -/
theorem Spent_20907 : dateBefore 1 8 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings