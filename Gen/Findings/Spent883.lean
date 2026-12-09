import PtLaw.Basic
import Gen.Acts.S883
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 97-A/2016 art. 2 (decreto): O concurso público destinado a selecionar a entidade que exercerá as funções de associação nacional inspetora de instalações elétricas (ANIIE), nos termos do Decreto-Lei n.º 272/92, de 3 de dezembro e da Portaria n.º 662 -/
theorem Spent_22261 : dateBefore 31 12 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 123/2016 art. 3 (decreto): As iniciativas apresentadas ao abrigo da Portaria n.º 324/2015, de 1 de outubro, até ao início do prazo de suspensão previsto no artigo 1.º, são objeto de apreciação e, sendo o caso, de registo, até 30 de junho de 2016. -/
theorem Spent_22262 : dateBefore 30 6 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings