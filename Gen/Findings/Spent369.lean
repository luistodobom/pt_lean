import PtLaw.Basic
import Gen.Acts.S369
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Lei 66/1979 art. 19 (decreto): O Governo promoverá a elaboração e apresentará à Assembleia da República até ao termo do último trimestre do ano de 1979 uma proposta de lei de bases gerais do ensino especial, mantendo-se entretanto em vigor toda a legi -/
theorem Spent_20503 : dateBefore 31 12 1979 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings