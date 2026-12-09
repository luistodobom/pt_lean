import PtLaw.Basic
import Gen.Acts.S323
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 1/1977/A art. 2 (decreto): Os impostos, directos e indirectos, e os mais rendimentos, recursos e outras receitas da Região ou a ela atribuídas no ano de 1977 são avaliadas em 1665466000$00, sendo 619393000$00 de receitas correntes, 714273000$00 de -/
theorem Spent_20333 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 49-A/1977 art. 7 (decreto): Os instrumentos de regulamentação colectiva de trabalho a publicar até 31 de Dezembro de 1977 deverão atribuir prioridade à uniformização progressiva dos estatutos dos trabalhadores situados nos diversos níveis de qualif -/
theorem Spent_20334 : dateBefore 31 12 1977 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings