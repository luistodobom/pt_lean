import PtLaw.Basic
import Gen.Acts.S670
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 303/2000 art. 8 (decreto): A assembleia geral da PolisMatosinhos deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Minist -/
theorem Spent_21520 : dateBefore 9 11 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 305/2000 art. 8 (decreto): A assembleia geral da PolisCastelo Branco deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Mi -/
theorem Spent_21521 : dateBefore 16 11 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 1109-B/2000 art. 12 (anexo): A título excepcional, no ano 2000: a) Considera-se efectuado o convite a que se refere o artigo 4.º, através da publicação do presente Regulamento; b) As candidaturas deverão ser entregues nas respectivas DRA até 10 dias -/
theorem Spent_21522 : dateBefore 31 12 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 307/2000 art. 8 (decreto): A assembleia geral da PolisVila do Conde deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Min -/
theorem Spent_21523 : dateBefore 16 11 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 308/2000 art. 8 (decreto): A assembleia geral da LeiriaPolis deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros  -/
theorem Spent_21524 : dateBefore 16 11 2000 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings