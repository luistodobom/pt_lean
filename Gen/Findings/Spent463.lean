import PtLaw.Basic
import Gen.Acts.S463
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 295/1985 art. 9 (decreto): 2 - O recrutamento de pessoal para o Museu não poderá ser feito através da abertura de concursos externos até final do ano de 1988. 3 - Até final do prazo fixado no número anterior, o Museu funcionará com pessoal pertenc -/
theorem Spent_20799 : dateBefore 31 12 1988 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings