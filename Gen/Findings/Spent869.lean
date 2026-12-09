import PtLaw.Basic
import Gen.Acts.S869
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 117/2015 art. 7 (decreto): 1 - A falta de cumprimento das obrigações previstas na presente portaria implica a suspensão de novos fornecimentos até à regularização da situação, sem prejuízo de outras sanções previstas na lei. 2 - A partir de 1 de j -/
theorem Spent_22206 : dateBefore 1 1 2016 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 77/2015 art. 17 (decreto): 1 - Até à entrada em vigor do presente diploma, fora do período legal de colheita da pinha não é permitido no ano de 2015 o transporte e o armazenamento de pinhas da espécie Pinus pinea L. (pinheiro-manso) a partir de 1  -/
theorem Spent_22207 : dateBefore 31 12 2015 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings