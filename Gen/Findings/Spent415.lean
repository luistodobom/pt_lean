import PtLaw.Basic
import Gen.Acts.S415
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 20/1982 art. 4 (decreto): Para dar direito aos créditos definidos no artigo 1.º, os contratos privados com os fornecedores franceses deverão ser celebrados no máximo até 31 de Dezembro de 1980. Deverão atingir um montante mínimo de 3 milhões de f -/
theorem Spent_20653 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 296/1982 art. 2 (decreto): As acções que à data da entrada em vigor deste decreto-lei estiverem pendentes em tribunais cíveis continuarão a ser processadas e julgadas por estes, até trânsito das respectivas sentenças, salvo se os réus tiverem argu -/
theorem Spent_20654 : dateBefore 19 11 1960 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings