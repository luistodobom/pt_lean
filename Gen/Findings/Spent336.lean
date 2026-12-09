import PtLaw.Basic
import Gen.Acts.S336
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRg 13/1977/M art. 13 (decreto): 1 - As remições previstas no presente diploma só poderão ser requeridas até 31 de Dezembro de 1981. 2 - Se até à data referida no número anterior o titular do direito de remição não o exercer, esse direito poderá ser exe -/
theorem Spent_20372 : dateBefore 31 12 1983 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 438/1977 art. 11 (decreto): As nomeações e colocações ao abrigo dos artigos 13.º e 14.º deste diploma consideram-se efectuadas por urgente conveniência de serviço, aplicando-se-lhes o disposto no § 1.º do artigo 24.º do Decreto-Lei n.º 22227, de 25 -/
theorem Spent_20373 : dateBefore 24 5 1958 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 79/1977 art. 113 (decreto): 1. O presente diploma será revisto até 31 de Dezembro de 1978. 2. Será objecto de legislação própria, a publicar até à data referida no número anterior, toda a restante matéria, que continua transitoriamente a ser regula -/
theorem Spent_20375 : dateBefore 31 12 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings