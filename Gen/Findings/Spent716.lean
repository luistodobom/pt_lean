import PtLaw.Basic
import Gen.Acts.S716
namespace PtLaw.Findings
open PtLaw PtLaw.Acts

/-- DL 170/2004 art. 3 (decreto): Aos requerentes cujos requerimentos tenham sido entregues até à data de entrada em vigor do presente diploma a pensão de ex-prisioneiro de guerra é devida desde 1 de Janeiro de 2004. -/
theorem Spent_21684 : dateBefore 1 1 2004 snapshot.1 snapshot.2.1 snapshot.2.2 := by decide

end PtLaw.Findings