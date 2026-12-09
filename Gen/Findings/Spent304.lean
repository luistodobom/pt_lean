import PtLaw.Basic
import Gen.Acts.S304
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 1/1976 art. 76 (decreto): 1 - Proceder-se-á a eleições para a Assembleia Legislativa e Conselho Consultivo no prazo de noventa dias, a partir da data da entrada em vigor deste Estatuto. 2 - Até ao efectivo funcionamento da Assembleia Legislativa  -/
theorem Spent_20267 : dateBefore 10 2 1976 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings