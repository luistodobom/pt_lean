import PtLaw.Basic
import Gen.Acts.S792
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 1386/2009 art. 1 (decreto): O artigo 3.º da Portaria n.º 1242/2009, de 12 de Outubro, é alterado, passando a ter a seguinte redacção: "Artigo 3.º 1 - ... 2 - ... 3 - ... 4 - ... 5 - Os pedidos de aprovação de entidades requerentes de ajudas no âmbi -/
theorem Spent_21933 : dateBefore 15 2 2010 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings