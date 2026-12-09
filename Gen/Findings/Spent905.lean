import PtLaw.Basic
import Gen.Acts.S905
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- Portaria 107-A/2018 art. 7 (decreto): As vagas para cada um dos concursos a ocorrer no ano de 2018 são autónomas, não se verificando recuperação de vagas entre os diferentes concursos que têm lugar neste ano. -/
theorem Spent_22401 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

/-- Portaria 107-B/2018 art. 3 (decreto): As vagas para cada um dos concursos a ocorrer no ano de 2018 são autónomas, não se verificando recuperação de vagas entre os diferentes concursos que têm lugar neste ano. -/
theorem Spent_22402 : dateBefore 31 12 2018 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings