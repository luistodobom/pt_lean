import PtLaw.Basic
import Gen.Acts.S701
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 72-H/2003 art. 14 (decreto): e Junho de 2004, no caso de produtos fitofarmacêuticos que contenham apenas flumioxazina como substância activa; b) Até 31 de Junho de 2004, no caso de produtos fitofarmacêuticos que contenham flumioxazina e outra subst -/
theorem BadDate_17426 : impossibleDate 31 6 2004 := by decide

end PtLaw.Findings