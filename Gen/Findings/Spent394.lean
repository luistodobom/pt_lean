import PtLaw.Basic
import Gen.Acts.S394
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DRR 8/1981/A art. 6 (decreto): A CRR reúne ordinariamente uma vez por mês até ao termo da fase de execução de trabalhos de campo, trimestralmente até à saída dos resultados e extraordinariamente sempre que razões especiais o justifiquem. Aprovado pelo -/
theorem Spent_20566 : dateBefore 16 1 1981 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings