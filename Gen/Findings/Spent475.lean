import PtLaw.Basic
import Gen.Acts.S475
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 90/1986 art. 35 (decreto): 2 - A título de medida transitória, os produtos têxteis lançados no mercado antes da data de entrada em vigor deste decreto-lei e os produtos têxteis importados não conformes com as disposições de etiquetagem e marcação  -/
theorem Spent_20835 : dateBefore 21 4 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Lei 13/1986 art. 7 (decreto): Até à entrada em vigor do diploma referido no artigo 2.º mantêm-se os actuais esquemas de intervenção dos serviços do Estado na Reserva Natural das Ilhas Selvagens. Aprovada em 13 de Março de 1986. O Presidente da Assemb -/
theorem Spent_20836 : dateBefore 7 5 1986 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings