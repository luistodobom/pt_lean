import PtLaw.Basic
import Gen.Acts.S296
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 536/1975 art. 7 (decreto): Será fixado em despacho do Secretário de Estado da Saúde a data dos concursos a realizar em execução do artigo 1.º deste diploma, bem como as adaptações da Portaria n.º 455/73, de 3 de Julho, que se mostrarem indispensáv -/
theorem Spent_20222 : dateBefore 15 9 1975 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings