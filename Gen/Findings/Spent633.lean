import PtLaw.Basic
import Gen.Acts.S633
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 89/1998 art. 3 (decreto): 1 - No ano de 1998 os impostos serão liquidados e pagos durante os meses de Setembro e Outubro. 2 - Relativamente aos casos previstos no n.º 2 do artigo 8.º do Regulamento dos Impostos de Circulação e Camionagem consider -/
theorem Spent_21396 : dateBefore 31 12 1998 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings