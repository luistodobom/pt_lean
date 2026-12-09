import PtLaw.Basic
import Gen.Acts.S727
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 43/2005 art. 2 (decreto): São mantidos no montante vigente à data de entrada em vigor da presente lei e até 31 de Dezembro de 2006 todos os suplementos remuneratórios que não tenham a natureza de remuneração base, independentemente da respectiva  -/
theorem Spent_21717 : dateBefore 31 12 2006 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 150/2005 art. 3 (decreto): Os produtos que tiverem sido colocados no mercado ou rotulados antes da entrada em vigor do presente diploma e que não estejam em conformidade com as normas do mesmo podem ser comercializados até ao esgotamento das exist -/
theorem Spent_21718 : dateBefore 18 8 2005 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings