import PtLaw.Basic
import Gen.Acts.S021
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 229/2003 art. 11 (decreto): Sem prejuízo do disposto no artigo 10.º, os produtos de cacau e de chocolate que tiverem sido rotulados nos termos do Decreto-Lei n.º 227/93, de 22 de Junho, e da Portaria n.º 671/93, de 17 de Julho, com a redacção que l -/
theorem Spent_17635 : dateBefore 3 8 2003 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 205/2003 art. 49 (decreto): 1 - Até se esgotarem as existências de MFR acumuladas até 31 de dezembro de 2002 e já declaradas ao organismo oficial, é permitida a comercialização desse material independentemente da observância dos requisitos mínimos  -/
theorem Spent_17636 : dateBefore 31 12 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 293/2003 art. 7 (decreto): As aeronaves marginalmente conformes registadas em países em desenvolvimento ficam isentas do disposto no artigo anterior até 28 de Março de 2012, se: a) Tiverem obtido certificação que ateste a sua conformidade às norma -/
theorem Spent_17637 : dateBefore 28 3 2012 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings