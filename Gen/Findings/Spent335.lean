import PtLaw.Basic
import Gen.Acts.S335
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 384-C/1977 art. 4 (decreto): a) A nomeação dos conselhos das armas e serviços que funcionarão a partir de 1 de Janeiro de 1978 será feita de harmonia com as disposições do presente decreto-lei e da respectiva portaria regulamentadora; b) Os actuais  -/
theorem Spent_20370 : dateBefore 1 1 1978 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 613/1977 art. 19 (decreto): Conforme o estatuído no artigo 40.º do Decreto-Lei n.º 920/76, de 31 de Dezembro, até ao ano lectivo de 1983-1984, inclusive, podem ser admitidos ao concurso os sargentos-ajudantes e primeiros-sargentos com menos de 46 a -/
theorem Spent_20371 : dateBefore 23 8 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings