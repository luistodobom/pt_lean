import PtLaw.Basic
import Gen.Acts.S412
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 495/1982 art. 5 (decreto): 1 - Para reforço dos meios financeiros destinados ao FEPAC o GGFD transferirá para o Fundo de Turismo, na medida das suas possibilidades orçamentais e num quadro de compatibilização com outros programas ao qual esteja vi -/
theorem Spent_20647 : dateBefore 31 12 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DL 180/1982 art. 65 (decreto): 1 - No primeiro concurso para o preenchimento dos lugares do quadro de educadores de infância que vier a realizar-se nos termos do artigo 3.º do presente diploma não é aplicável o disposto no artigo 21.º 2 - Após a publi -/
theorem Spent_20648 : dateBefore 15 9 1982 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings