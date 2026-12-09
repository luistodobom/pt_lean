import PtLaw.Basic
import Gen.Acts.S678
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 185/2001 art. 8 (decreto): A assembleia geral da PolisCovilhã deverá reunir, na sua sede social, até ao 30.º dia útil após a publicação do presente diploma, para a eleição dos titulares dos cargos sociais. Visto e aprovado em Conselho de Ministros -/
theorem Spent_21565 : dateBefore 8 6 2001 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DLR 16/2001/M art. 1 (decreto): "Artigo 4.º 1 - Os professores que optaram pela realização do completamento de habilitações previsto no artigo 3.º do Decreto Legislativo Regional n.º 17/90/M, de 8 de Junho, e no artigo 34.º do Decreto-Lei n.º 344/89, d -/
theorem Spent_21566 : dateBefore 1 9 1999 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- DRR 8/2001/A art. 9 (decreto): 1 - Em casos de reconhecida necessidade, sob proposta do secretário regional da tutela e mediante despacho do Secretário Regional da Presidência para as Finanças e Planeamento, poderão ser constituídos fundos de maneio p -/
theorem Spent_21567 : dateBefore 31 1 2002 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings