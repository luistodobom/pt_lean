import PtLaw.Basic
import Gen.Acts.S642
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 394/1998 art. 12 (decreto): Os produtos não conformes com o presente diploma, mas que tenham sido colocados no mercado ou rotulados em conformidade com a Portaria n.º 420/95, de 9 de Maio, poderão, até 31 de Dezembro de 1998, ser comercializados at -/
theorem Spent_21425 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 83/1998 art. 6 (decreto): No novo município, até deliberação em contrário dos órgãos competentes a eleger, mantêm-se em vigor, na área de cada freguesia, os regulamentos do município de origem. Aprovada em 19 de Novembro de 1998. O Presidente da  -/
theorem Spent_21426 : dateBefore 4 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 84/1998 art. 6 (decreto): No novo município, até deliberação em contrário dos órgãos competentes a eleger, mantêm-se em vigor, na área de cada freguesia, os regulamentos do município de origem. Aprovada em 19 de Novembro de 1998. O Presidente da  -/
theorem Spent_21427 : dateBefore 4 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings