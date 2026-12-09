import PtLaw.Basic
import Gen.Acts.S751
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Decreto 8/2007 art. 1 (decreto): O artigo 1.º do Decreto n.º 26/2002, de 21 de Agosto, passa a ter a seguinte redacção: "Artigo 1.º 1 - ... 2 - ... 3 - Caso não se venha a concretizar o uso referido no n.º 2 até ao final do ano de 2008, a área em causa  -/
theorem Spent_21793 : dateBefore 31 12 2008 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 195/2007 art. 14 (decreto): Até 31 de Dezembro de 2010, tendo em vista a possibilidade de adaptação das entidades referidas no n.º 1 do artigo 3.º ao regime de recirculação das notas de euros previsto no presente decreto-lei, não são instaurados pr -/
theorem Spent_21794 : dateBefore 31 12 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings